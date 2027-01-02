How a subagent of `write-design` tries claims.

**Read `design.md` for the choices your claims belong to.** Try an option as it is written there.

**Work in a throwaway copy of the repository:** `git -C <worktree root> worktree add --detach <new temporary folder outside the repository> HEAD`, then the Setup cells of `docs/workflow/areas.md` in it. Commit and push nothing, and change nothing outside that copy.

**Use one copy for all claims.** When two options cannot stand in the same code, give each its own copy, and try them one after the other.

**Use made-up data.** Copy no env file, and use no real credentials, account or live service. A claim that needs one stays untested.

**Try each claim the way the user will run it,** such as through the browser's address, because a test runner can hide the failure. When the code does not exist yet, write the smallest code that shows the claim.

**Afterwards stop what you started and run `git worktree remove --force <folder>` for each copy,** also when a trial failed. Delete only what you made, by its exact path.

**Return a few lines per claim, and no logs or full scripts:**

- the claim, and whether it held, failed or stays untested, with the reason
- the command, the versions and the line of output that shows it
- what had to change to make it work, and the shortest code that shows it
