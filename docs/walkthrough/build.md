# From a spec to merged

The agent builds, has the code reviewed and fixes what is clear. It comes back with a pull request, and you decide whether to merge it.

## Two ways to start

**From a published spec.** Say "build it" right after publishing, or "build the invoice export" in a new session.

**From a small request.** Say what you want: "the date on the invoice is wrong, fix it". It needs no spec and no issue, because the pull request is the record.

- **There is a real choice to make:** the agent says so and suggests a short spec.

## How it works

1. **The agent builds.** It works on a branch in its own worktree, writes code and tests, and runs the checks.
   - **The spec is wrong, or silent on something you would notice:** the agent stops and asks. Once you agree, it updates the issue and goes on.
   - **A step cannot be undone:** the agent asks first.
2. **Fresh subagents review.** They compare the code with the spec or your request, and look for bugs. The agent fixes clear problems and runs the checks again.
3. **You get a pull request.** The agent tells you what changed, how it was tested and what needs your choice.
   - **You want something changed:** say it in the chat or comment on the pull request.
   - **You no longer want it:** say "drop it". The agent asks once, then closes the pull request and the issue, and deletes the branch.
4. **Say "merge it".** The agent merges, closes the issue and removes the branch and worktree.

## With several slices

You still say "build it" once. The slices collect on one shared branch, the work branch, so nothing reaches the target branch half-finished.

1. Each slice goes through the steps above and comes back as its own small pull request.
2. When you merge one, the agent starts the slices that waited for it.
3. One last pull request brings everything to the target branch, and you approve that one too.

## Common questions

**Where do our decisions go?** The spec lists the decisions and terms you settled. The build writes them into the project docs, in the same pull request as the code. So the docs never describe something that was dropped.

**What if I stop halfway?** Say "carry on with the invoice export". The branch shows how far it got.
