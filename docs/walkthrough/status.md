# Seeing where things stand

Ask "where are we?", for example after a break. The agent lists all open work, and what waits for you comes first. Nobody updates a status, because the agent works it out from what already exists.

| Status | What is happening | How the agent knows | Your next move |
| --- | --- | --- | --- |
| Backlog | An idea is noted | An open issue with none of the signs below | Pick it when you like |
| Shaping | You are working out the spec | A spec draft is on your machine | Continue or drop it |
| Ready to build | The spec is published | The issue holds a spec | Say "build it" |
| Building | The agent builds, and fresh subagents review | The work has a branch | None, or say "carry on" if it stopped |
| Ready to review | The agent is finished | A pull request is open | Read it, then say "merge it" or what to change |
| Done | It is on the target branch | The issue is closed | None |

When more than one fits, the one furthest down counts.

- **The idea has no issue yet:** its draft shows as Shaping, under its topic.
- **It is a small fix without an issue:** it shows from Building on, under its branch or pull request.
- **The work has several slices:** you see each one's status, and the progress of the whole, such as "2 of 3 slices merged".
