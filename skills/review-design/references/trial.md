How a subagent of the design review tries a claim.

**Work in a throwaway copy of the repository:** `git -C <worktree root> worktree add --detach <new temporary folder outside the repository> HEAD`, then the Setup cells of `docs/workflow/areas.md` in it. Commit and push nothing.

**Use made-up data, and change nothing outside that copy.** Copy no env file, and use no real credentials, account or live service. A claim that needs one stays untested.

**Run the claim along the path real use takes,** such as a request through the running dev proxy, because a test runner can hide the failure. When the code does not exist yet, write the smallest code that shows the claim.

**Afterwards stop what you started and run `git worktree remove --force <folder>`,** also when the trial failed.

Report the command, the versions and the output that matters. Call what you could not run untested, and say why.
