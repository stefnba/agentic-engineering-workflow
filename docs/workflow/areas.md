# Areas

Each directory that is built or tested on its own, with its checks. Written by the `setup-workflow` skill; edit by hand or rerun that skill.

**Run every check of the work item's area, from the directory in its Run from cell, before opening a pull request.** A failing check blocks the pull request.

| Area | Path | Label | Checks | Run from | Docs |
| --- | --- | --- | --- | --- | --- |
| workflow | `.` | `area:workflow` | `uvx rumdl check .` | `.` | `docs/` |
