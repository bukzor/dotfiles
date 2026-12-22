---
species: veto
raised: 2026-12-22
default: "configuration specialization (the component); configuration management (the whole, once an applier joins it)"
---

# Name of the facts-to-artifacts layer

The user, 2026-12-22, on "specialization": it "needs another word I think,
to match its actual scope"; "configuration specialization? I'd almost call
it configuration management, but it's not quite that"; "we do actually
want *some* configuration management from this."

Agent's pick: **configuration specialization** for the layer (facting,
programming, templating, screening). This is Puppet's catalog compilation:
facts plus manifests give a catalog. **Configuration management** names
the whole once an applier converges the host to the result. intent.d's
appliers are already that half, applying a catalog. So the whole is CM,
and this layer is one of its two parts.

Alternatives: "configuration management" for the layer itself (overclaims:
the layer neither applies nor detects drift); "situated configuration"
(plainer, less precise).

Affected: the working title in drafts, and the names of any repo or tool
that gets built.
