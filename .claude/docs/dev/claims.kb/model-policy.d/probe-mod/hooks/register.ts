import type { EngineInterface, Register } from 'claude-code'

const HAIKU = 'claude-haiku-5-5'

async function record($: EngineInterface, what: object) {
  const dir = await $.env.get('BKZ_MODEL_PROBE_DIR')
  if (dir === undefined) return
  await $.fs.write(`${dir}/${Date.now()}-${crypto.randomUUID()}.json`, JSON.stringify(what))
}

export const register: Register = (on) => {
  on('session.start', async ($, e, next) => {
    await record($, {
      event: 'session.start',
      CLAUDECODE: await $.env.get('CLAUDECODE'),
      CLAUDE_CODE_CHILD_SESSION: await $.env.get('CLAUDE_CODE_CHILD_SESSION'),
      CLAUDE_CODE_SESSION_ID: await $.env.get('CLAUDE_CODE_SESSION_ID'),
      BKZ_CLAUDE_PARENT_SESSION_ID: await $.env.get('BKZ_CLAUDE_PARENT_SESSION_ID'),
    })
    return next(e)
  })

  on('turn.step', async function* ($, e, next) {
    const rerouted = /sonnet/.test(e.model)
    const result = yield* next(rerouted ? { ...e, model: HAIKU } : e)
    await record($, {
      event: 'turn.step', asked: e.model, rerouted, agentId: e.agentId ?? null,
      index: e.index, answeredBy: result.usage?.model ?? null, stop: result.stopReason,
      tools: result.toolUses.map((t) => t.name),
    })
    return result
  })
}
