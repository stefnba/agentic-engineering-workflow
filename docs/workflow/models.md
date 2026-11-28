# Models

Which model each kind of work runs on, per harness. Written by the `setup-workflow` skill; edit by hand or rerun that skill.

**Spawn a subagent on the cell for its kind of work and the harness you run in.** A human starting a session picks the same cell. A model the human names at dispatch overrides the cell for that dispatch only.

**When the cell is a `TODO`, spawn on the session's own model and say so in your reply.**

| Work | Claude Code | Codex |
| --- | --- | --- |
| Interview and shape | `opus` | `gpt-6.1-sol`, `high` |
| Spec review | `opus` | `gpt-6.1-sol`, `high` |
| Implement | `sonnet` | `gpt-6.1-terra`, `medium` |
| Code review | `opus` | `gpt-6.1-sol`, `high` |

**Keep each review on a model at least as strong as the work it judges, and never in the session that produced that work.** A weaker or same-session reviewer weakens the approval gate without anyone noticing.

**In Codex, name both the model and the reasoning effort in the spawn request.** The request overrides the `[agents]` defaults.
