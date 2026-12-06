---
name: write-handover
disable-model-invocation: true
description: Use when the user says "hand over", "write a handover", "handoff", "save where we are for a new session", "start fresh" or "the context is nearly full", after the conversation was compacted, or when answers degrade in a long session, such as rules forgotten, work repeated or corrections not sticking. Also use when the user wants a new session to look at a problem without this session's view of it, even if they do not say "handover".
---

# Write a handover

A handover is a file that lets a new session continue the work without this conversation, with what was seen kept apart from what this session concluded.

## Path conventions

- `docs/workflow/` paths start at the repository root, `git rev-parse --show-toplevel`, not the current directory.

## Guardrails

**Save what only this conversation holds before you measure anything.** The next session can measure the repository again; it cannot recover a user's decision, an observation or a failed attempt once this context is gone. Writing a handover at the limit has used up sessions before the file existed.

**Keep every observation apart from every conclusion.** An observation is something seen: command output, an error, a file's content, a commit, a sentence the user said. A conclusion is this session's reading: a diagnosis, a ranking of approaches, a plan. Conclusions go only into the template's section for them. A reader takes a stated conclusion as evidence whether it is right or wrong, and no tested wording stops that, so the neutral mode leaves conclusions out.

**After a compaction, treat what you hold only from the summary as recalled, not seen.** Quote the user only from messages you still see word for word, and mark the rest `(from summary)`. Summaries paraphrase rules, state guesses as facts and bring back requests already answered.

**Write what exists only in this conversation, and point at the rest.** Give the path, issue, commit or pull request for a spec, plan, decision record or diff, and leave its content where it is.

**Name a secret by where it lives, and leave its value out:** "uses `PAYMENT_API_KEY` from `.env`". The file is not committed, but it can still be read, copied or pasted.

**Leave the repository as you found it.** Commit, stash, check out and clean nothing, and change no tracked file. The user may be mid-thought, and the handover describes the state they left.

**Keep the document out of the conversation.** Report the path and let the next session read the file.

## Process

### 1. Settle the mode and the goal

**Take the next session's goal from the user's words.** When they gave none, write the goal as this session understood it, marked `(this session's reading of the goal)`.

**Use the neutral mode when the user asks for a fresh view, a neutral or unbiased session, or problem-only.** It leaves out this session's reading and next step. When the user did not say, and either the same approach failed two or more times or this skill runs because answers degraded, ask the user in one question whether the next session should get this session's conclusions. Otherwise use the full mode.

Done when your reply or notes name the mode and the goal, in one sentence each.

### 2. Save what only this conversation holds

**Find the root and the time:**

```bash
git rev-parse --show-toplevel
date '+%Y-%m-%d %H:%M | %Y%m%d-%H%M'
```

The left half of the `date` output goes into the front matter, the right half into the file name. A conversation carries no clock, so a time from memory is a guess.

**Check whether `.handovers/` at that root is ignored:** run `git check-ignore -q .handovers/x` from the root. Leave every ignore file as it is; the report names a folder that is not ignored.

**Fill `templates/handover.md` from this skill's folder into `.handovers/<YYYYMMDD-HHMM>-<slug>.md` at the root.** The slug is two to four kebab-case words naming the work. When the path exists, add a word to the slug rather than overwrite another session's file.

**Fill these sections first, and save the file:** Goal, Decided by the user, Observations, Tried and failed, Open questions, and in the full mode This session's reading. They need no command.

**When the file cannot be written, tell the user why and ask whether to leave plan mode or the sandbox.** Keep the document out of the reply.

Done when the file exists with those sections filled.

### 3. Measure the state

**Run these from the root, and keep only what the template asks for:**

```bash
git branch --show-current
git log -1 --format='%h %s'
git status --short
git stash list
```

**List the commits on this branch with `git log --oneline <target>..HEAD`**, where `<target>` is the target branch named in `docs/workflow/git.md`. When that file is missing, list `git log --oneline -10` and mark the list `(range unknown)`.

**List each subagent, worker or background command this session started that has not reported back**, with what it was doing. Its writes can land after you measured.

**Rerun each check whose result you will report when it takes under a minute, and keep its summary line**, such as the pass and fail counts. Report a slower one with its last result and time, marked `(not rerun)`. When the context or the usage is nearly out, rerun nothing and mark every result `(not rerun)`.

**Call a failure older than this session only when this session saw it fail before its first change.** Otherwise mark it `(unchecked)`.

**Mark any other claim about the repository or the system that you did not check with `(unchecked)`.**

**Fill the remaining sections from these results.** State of the repository and Checks always stay, also when `git status` printed nothing; write that it did.

Done when every section is filled or deleted as empty, and every claim about the repository is measured or marked.

### 4. Check the file

**Compare This session's reading and Next step with Decided by the user and the Sources.** Where they conflict, quote both in This session's reading; the user's decision stands.

**Search the file for `{{` and `<!--`,** and fill or delete what you find.

Done when the file holds no placeholder or comment, no conclusion outside This session's reading.

### 5. Report

**Reply with these parts only:**

- the absolute path of the file
- two or three lines on what it covers, so the user can tell it caught the right things without opening it
- each other file in `.handovers/`, so the user can delete the stale ones
- when `.handovers/` is not ignored: that the file shows as untracked and must stay out of commits, and a request to add `/.handovers/` to `.gitignore`
- the Decided by the user list, with the question whether it is complete and right; the file is already saved, so a context that runs out here loses nothing
- the line the user pastes into a new session, for the mode used; a resumed or forked session carries this conversation and loses the fresh view:

```text
Full: Read /path/to/repo/.handovers/20261205-1430-token-signing.md, check its claims, then continue the work.
Neutral: Read /path/to/repo/.handovers/20261205-1430-token-signing.md and judge the problem from its evidence; it leaves out the earlier session's conclusions on purpose.
```

**When the user corrects the list, change the file to match.** A decision the user confirms loses its `(from summary)` mark.

Done when the reply holds every part, and the file holds every correction the user gave.
