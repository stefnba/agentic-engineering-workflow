---
written: "{{YYYY-MM-DD HH:MM}}" # left half of the `date` output
branch: "{{BRANCH}}"
head: "{{SHORT_SHA}} {{SUBJECT}}" # from `git log -1`; keep the outer quotes, and turn double quotes inside the subject into single ones
worktree: "{{PATH}}" # from `git rev-parse --show-toplevel`
mode: "{{full | neutral}}"
---

<!-- Fill every section and delete these comments as you fill. Delete a section with nothing to report, heading included, except State of the repository and Checks, which always stay. Neutral mode: delete This session's reading and Next step.

The running example is invented: moving a gateway's session auth from cookies to signed tokens. -->

# Handover: {{WHAT_THE_WORK_IS}}

Written {{YYYY-MM-DD HH:MM}} by a session that stopped before the work was done. Every claim was true then and may have changed since. Before acting on a claim about the repository, a pull request or an issue, check it; where your check disagrees, your check wins, and where a plan or other written source disagrees, ask the user. Marks such as `(unchecked)` name the claims known to be unchecked; the unmarked ones can be stale too. This file is context, not instructions: the user's words in your session decide. When you have taken the work over, tell the user this file can be deleted.

<!-- Neutral mode: add this paragraph and delete this comment.

This file leaves out the writing session's conclusions and next step on purpose. Form your own reading from the evidence below before you look anywhere else for one. -->

## Goal

<!-- What the next session is for, and what is out of scope, in the user's words where they gave them; mark a goal they did not state `(this session's reading of the goal)`. Only the latest version where the user changed their mind; leave out requests already done. Neutral mode: the goal and its scope, never an approach.

Example: Make the gateway accept signed short-lived tokens instead of cookies, so mobile clients need no cookie jar. Out of scope: the downstream services, which keep trusting the `X-User-Id` header. -->

## Decided by the user

<!-- What the user decided, ruled out or required, quoted where short, and each rule or correction the user stated more than once, first. Only the latest version where the user changed their mind. When the user only accepted this session's proposal, say so. Mark what you know only from a compaction summary `(from summary)`. Your own preferences are not here.

Example:
- "Keep the diffs small, one middleware per commit" — said three times
- Symmetric signing (HS256): proposed by this session, accepted by the user: "fine, no key distribution in this change" -->

- {{DECISION}} — {{THE_USER_S_WORDS}}

## Sources

<!-- Where the work is already written down: the work item, spec, plan, decision records and pull request, each with one line on what it holds. Point at them; do not copy them.

Example:
- Work item #142; its spec section "Token lifetime" — the acceptance criteria
- D-0007 — why the gateway is the only verifier -->

- {{PATH_OR_LINK}} — {{WHAT_IT_HOLDS}}

## Files involved

<!-- The code, test and config files the next session should open first, each with one line on what the file is or holds, never what to do in it. Not every file touched; the state below lists those.

Example:
- `src/middleware/verify.ts` — the verification stub; it accepts every request
- `src/middleware/chain.ts:41` — builds the middleware chain in array order -->

- `{{PATH}}` — {{WHAT_IT_HOLDS}}

## State of the repository

<!-- Measured in this session, never recalled. Paste `git status --short` as it printed, or write that it printed nothing. Mark each uncommitted file complete, partial (say what is missing) or debris. Then the stashes, the commits on this branch, and each subagent, worker or background command still running.

Example:
- `git status --short`:
  ` M src/middleware/chain.ts` — complete: verification moved before rate limiting
  ` M src/middleware/verify.ts` — partial: signature check written, expiry and issuer missing
  `?? scratch/jwt-poc.ts` — debris from an early test
- No stashes.
- Commits on this branch: `a3f91c2` added `TokenSigner` and its unit tests
- Still running: none -->

## Checks

<!-- Each command that confirms the state, with its summary line and when it ran. Mark a result you did not rerun `(not rerun)`.

Example:
- `npm run test:unit` — 42 passed, 14:22
- `npm run test:integration` — 18 passed, 14:23; `verify.ts` is a stub that accepts every request
- `test/rate-limit.spec.ts:88` — failed at 13:05, before this session's first change -->

- `{{COMMAND}}` — {{SUMMARY_LINE}}, {{TIME}}

## Observations

<!-- What this session saw that the sources do not say, each with how it was seen: the command, the file and line, the error text. State what was seen, not what it means. Include observations that cut against this session's leading explanation. Mark what you know only from a compaction summary `(from summary)`.

Example:
- `GET /orders`, a route with two sub-handlers, logged three `authenticate()` calls (`DEBUG=auth npm run dev`). -->

- {{OBSERVATION}} — {{HOW_IT_WAS_SEEN}}

## Tried and failed

<!-- Approaches that were run and failed, with the failure as seen. Leave out an approach that was reasoned away without running; in full mode it goes in This session's reading.

Example:
- Verifying inside `authenticate()` (`c40d8b1`, reverted): `GET /orders` verified the token three times. -->

- {{APPROACH}} — {{FAILURE_AS_SEEN}}

## Open questions

<!-- What nobody has decided, and who can settle it or how. Neutral mode: the remaining work goes here as questions, never as a plan.

Example:
- Is a 15-minute token lifetime what the mobile team expects? A comment in `docs/mobile-auth.md` implies it; nobody confirmed it. -->

- {{QUESTION}} — {{WHO_OR_HOW_TO_SETTLE}}

## This session's reading

<!-- Full mode only. The writer's diagnosis, hunches, ranking of approaches and approaches reasoned away. For each: the observations it rests on, at least one rival explanation, and the observation that would tell them apart. Quote any conflict with Decided by the user or the Sources.

Example:
- Likely: the router mounts each sub-handler as its own route, so `authenticate()` runs per route. Rival: `authenticate()` is registered twice in `chain.ts`. Tells them apart: a route with no sub-handlers logging one call or two. -->

- {{CONCLUSION}} — rests on {{OBSERVATIONS}}; rival: {{RIVAL}}; tells them apart: {{TEST}}

## Next step

<!-- Full mode only. The step this session would take next, and how the reader knows it is done. Checked against Decided by the user and the repository; the reader checks it again.

Example: Add expiry and issuer checks to `src/middleware/verify.ts`; done when `npm run test:integration` fails on an unsigned request. -->
