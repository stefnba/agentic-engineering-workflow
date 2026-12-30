# From an idea to a published spec

You talk with the agent about what to build. Once you agree, it writes the spec, and you publish it as a GitHub issue.

## Two ways to start

**From the backlog.** The backlog is every idea you noted as a GitHub issue and have not started.

1. Say "let's do 12", or ask "what's in the backlog?". The agent compares the ideas with the code, recommends one and says why.
   - **An idea is done already or no longer wanted:** say "close 18". The agent closes nothing you did not name.
   - **You want one to come next, but not now:** say "keep 21 for next". It gets the label `next`, and the agent recommends it first next time.
2. The agent reads the issue and the code, and tells you how it understands the idea.
3. You talk through what is still unclear.

**From a conversation.** You have an idea, and there is no issue yet.

1. Describe it: "customers keep asking for reminders on late invoices".
2. The agent reads the code and tells you what is already there. If the backlog holds a similar issue, it says so.
3. You work out together what you want.
   - **The idea is big or vague:** the agent offers to interview you.
   - **You don't want to do it now:** say "note it for later", and it becomes an issue in the backlog. This works at any time, also in the middle of other work.

From here on, both are the same.

## From the discussion to the issue

1. **Say "write the spec"**, or say yes when the agent offers. It uses what you discussed and doesn't ask it again.
   - **The work is too big for one pull request:** the spec proposes slices.
2. **Fresh subagents review it.** They check the spec against your request and the code. The agent fixes clear mistakes.
3. **Read the spec.** The agent tells you what the review changed and asks you about anything only you can decide.
   - **You want something different:** say so, as often as you like.
   - **You no longer want it:** say "drop it". The agent asks once, then deletes the draft. An existing issue stays in the backlog.
4. **Say "publish it".** That is your approval, slices included. The agent then offers to build it.
   - **You started from the backlog:** the spec goes into that issue.
   - **You started from a conversation:** the agent creates the issue.
   - **There are several slices:** each gets a ticket.

## Where the draft lives

"Write the spec" creates a worktree from the target branch, so your own checkout can be on any branch. Nothing in it is committed, and publishing deletes it.

```text
.worktrees/spec-invoice-export/.work/
  spec.md       what to build and why
  request.md    what you asked for, from the issue or the chat
  reviews/      what the reviewers found, and what you decided
```

## Common questions

**What if I stop halfway?** Say "let's continue with the invoice export" in any later session. The agent finds the draft and tells you what is still open. If you stop before there is a draft, the agent offers to save one.

**Can I work on two specs at once?** Yes, in two sessions.

**What if a published spec turns out wrong?** Say what is wrong. The agent drafts the change with you. Publishing updates the issue and adds a comment that says what changed and why.
