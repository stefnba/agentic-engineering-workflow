# Areas

Each directory that is built or tested on its own, with its checks. Every path starts at the repository root. Written by the `setup-workflow` skill; edit by hand or rerun that skill.

Layout: single area. The root `docs/` folder holds all project docs, because the repository has one area.

| Area | Path | Label | Checks | Run from | Setup | Used by | Docs |
| --- | --- | --- | --- | --- | --- | --- | --- |
| workflow | `.` | `area:workflow` | `uvx rumdl check .` | `.` | none | none | `docs/` |

Not areas: none
