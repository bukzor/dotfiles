import type { EngineInterface, Register } from 'claude-code'

async function record($: EngineInterface, what: object) {
  const dir = await $.env.get('BKZ_MODEL_PROBE_DIR')
  if (dir === undefined) return
  await $.fs.write(`${dir}/${Date.now()}-${crypto.randomUUID()}.json`, JSON.stringify(what))
}

export const register: Register = (on) => {
  let chosen: string | undefined

  on('turn.step', async function* ($, e, next) {
    if (chosen === undefined && /sonnet/.test(e.model)) {
      try {
        chosen = await $.ui.ask(`${e.model} is starved (probe). Run this session on:`, ['claude-haiku-5-5', e.model])
      } catch (err) {
        chosen = 'claude-haiku-5-5'
        await record($, { event: 'ask.rejected', error: String(err) })
      }
      await record($, { event: 'ask.answered', chosen })
    }
    const model = chosen ?? e.model
    const result = yield* next({ ...e, model })
    await record($, { event: 'turn.step', asked: e.model, sent: model, answeredBy: result.usage?.model ?? null })
    return result
  })
}
