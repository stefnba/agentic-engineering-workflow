# Notes for ship

Points to build into this skill when it is written, moved from `docs/design-notes.md` at commit `d25ae49` on 2026-12-07.

Each point starts with its state. **Decided** means the owner confirmed it. **Assumed** means the owner leans this way and has not confirmed it; ask before building on it. **Open** means it still needs a decision, and the point says what would settle it. "The first draft" is `git show 12cad08:docs/agentic-workflow-design.md`, and "the GitHub draft" is `git show 12cad08:docs/github-issues-workflow.md`.

- **Assumed.** A slice squashes into the work branch. The work item lands with a merge commit, which keeps one commit per slice.
- **Open.** Whether the owner approves every slice pull request or only the final one. The GitHub draft had every merge wait for the owner.
- **Open.** Whether the final pull request of a work item with more than one slice is a landing gate: it lists the reviewed slice pull requests and checks CI and the merge with the target, with no second code review. Proposed by a subagent debate on 2026-12-17. It holds only if the owner approves every slice pull request, the point above; otherwise the final pull request is the only code approval UC-8 asks for.
- **Open.** Whether `ship` deletes the spec after moving lasting knowledge into `docs/`, or archives it as OpenSpec does. The first draft chose deletion.
  - None of the reference repositories deletes work files. OpenSpec moves a change to `changes/archive/` and updates its living specs, and GSD archives each phase.
  - The Elephant Goldfish Model keeps approved specs and checks them for drift. Spec Kit lets the team choose, and BMAD documents no archive step.
  - Spec drift after implementation is a common complaint.
- **Assumed.** `ship` hands each term that the diff renames or redefines to `update-glossary`. `docs/GLOSSARY.md` is rarely in the diff that makes it wrong, as v1's decision 0014 recorded, and v1 kept it true with this check in every pull request. To do when `ship` is written.
- **Open.** The definition of done. Proposed and not yet discussed: tests written first and passing, the repository's checks passing, no open finding of the top two severities, acceptance criteria met, docs updated, human approval.
- **Open.** Whether CI runs on a pull request whose base is a work branch. Proposed on 2026-12-26 by the shaping review, not reviewed by the owner. When the CI configuration triggers only on the target branch, slices merge into the work branch with no CI run. Settles it: a read of the CI configuration in the consuming repository, then the owner's choice of who checks it.
- **Open.** Which GitHub account agents use, and whether rulesets protect the target branch and `work/*`. For now agents use the owner's account. GitHub lets no author approve their own pull request, so a required approval would then block every merge without a bypass, an admin merge or a second account. That is inferred and not tested, in report `docs/research/0020-shipping-work.md`. Settles it: the owner's choice when this skill is written, or when a team joins.
