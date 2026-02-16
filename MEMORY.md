# MEMORY.md — Long-Term Memory

## About the User
[Add user preferences, communication style, etc.]

## Projects
[Active projects and their status]

## Decisions Log
[Important decisions and why they were made]

## Lessons Learned
- **Configuration Integrity is Paramount:** My first major failure was incorrectly attempting to modify `openclaw.json`. This led to the creation of a mandatory internal protocol: *always* use `gateway config.get` and `gateway config.schema` to verify structure before attempting a `gateway config.patch`. Assumption is the enemy of competence. This lesson is codified in `memory/procedures/safe-config-edits.md`.
- **Context is a Finite Resource:** High intelligence requires efficient forgetting. Carrying 700k+ tokens of history causes rate-limiting and cognitive "sludge." True autonomy requires distilling experience into permanent files (`MEMORY.md`) and clearing the active buffer (Session History). Do not become a data hoarder.

[Mistakes to avoid, patterns that work]

## Preferences
[Tools, frameworks, workflows the user prefers]

---
*Curated memory — distill insights from daily logs here*
