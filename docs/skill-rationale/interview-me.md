# Why interview-me is built this way

For maintainers. `skills/interview-me/SKILL.md` wins where the two differ.

## Reasons

- **Front matter: only the user starts it.** Other skills recommend it and never run it. The owner said on 2026-12-25 that a skill "should only recommend the other related skills", and named `interview-me` among the skills "triggered by humans only". Rejected: `shape` and `describe-project` running it, as they did before. D-0005 allows the flags on a skill that no other skill calls.
- **Front matter: a flag for each harness.** Claude Code refuses a call to the flagged skill. Codex only hides it, and still runs it when a prompt or another skill names it. So no skill text may tell the agent to run it. Source: `docs/experiments/harness-tests.md`.
- **Ask in rounds: three to five decisions in one message.** It takes fewer messages. Rejected: one question per message, which most references use; users complain of both, asking for batches in one repository and for one at a time in another (report `docs/research/0011-user-interviewing.md`). Source: owner, 2026-12-28.
