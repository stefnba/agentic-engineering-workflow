# Glossary

The words this project uses in its own sense, one meaning each. In code, docs and conversation, use each term as defined here, in place of any word in its Avoid list.

**App**: the program or product that one docs folder in `docs/workflow/areas.md` describes, such as `apps/rca/` with `apps/rca/docs/`; a repository whose rows all name the root `docs/` is one app. Not an **Area**, which an app may span several of, and not a shared library or `infra/`, which serves apps. Avoid: application.

**Area**: one directory of a repository that is built or tested on its own, listed as a row of `docs/workflow/areas.md` with a short name, its path, `area:<name>` label, checks, the directory they run from, Setup command, the areas that use it in its Used by cell, and its docs folder; the short name is the area's commit scope, and every ID in a docs folder other than the root `docs/` carries the name of the innermost row whose path holds that folder. A repository with one app has one area, `.`. Not a **Layout**, which is the shape of the whole repository. Avoid: workspace, project, module, component.

**Backlog**: the work items nobody has chosen yet, a state of a **Work item** rather than a kind of one. Avoid: backlog item.

**Consuming repository**: a repository the skills are installed into.

**Layout**: the shape of a repository, recorded on the Layout line of `docs/workflow/areas.md` as single area, one product, independent apps or mixed; it decides which docs folder each **Area** names. Avoid: monorepo type, repository kind.

**Open question**: a choice not made yet; work that needs it waits until the **User** decides it or makes it a **Working assumption**.

**Owner**: the maintainer of this workflow repository, who decides its design. Not the **User**.

**Package**: a shared library that apps import, in a folder of its own with its own manifest, usually under `packages/`, such as `packages/ui`; it becomes an **Area** once it has a row in `docs/workflow/areas.md`. Not an **App**, and not every workspace member, which npm and pnpm also call a package.

**Reference repository**: one of the agent-workflow skill repositories this project compares itself with in `docs/research/`, such as Matt Pocock's skills, the Elephant Goldfish Model, Spec Kit, OpenSpec, GSD, BMAD and superpowers.

**Shaping**: turning a chosen **Work item** into what can be built, by questioning the **User**, writing its spec with its slices, and having the spec reviewed, until the **User** approves what will be built. Not Shape Up's shaping, which comes before work is chosen. Avoid: planning, refinement, grooming, specifying.

**Slice**: one part of a **Work item** that runs end to end through every layer its behaviour needs and leaves the system working, built in one session, reviewed on its own and landed as one pull request; every work item has one or more. Not a **Ticket**, which is the slice's entry in the **Tracker**. Avoid: task.

**Spec**: the document that **Shaping** writes for every **Work item**, holding what to build and why but not how, which becomes the body of the work item's entry in the **Tracker** once the **User** approves it. Not a test file such as `*.spec.ts`, and not the plan of a harness's plan mode. Avoid: plan, design doc, PRD, brief, proposal.

**Subagent**: an agent that a skill starts with a fresh context window, so it sees only what its brief gives it. Avoid: sub-agent, fresh reader.

**Target branch**: the branch a **Work item** lands on, named in `docs/workflow/git.md`, usually `main`. Not the **Work branch**, which slices merge into.

**Ticket**: the entry in the **Tracker** that tracks one **Slice**, a child of its **Work item**'s entry. Not the **Slice**, which is the work itself, and not the work item's own entry. Avoid: sub-issue, slice issue.

**Tracker**: the one place that holds every **Work item** and its state, reached only through the commands in `docs/workflow/tracker.md`. Not the **Backlog**, which is one state of the work items in it. Avoid: issue tracker, board, GitHub issues.

**User**: the person who uses the workflow in a **Consuming repository**. Not the **Owner**, though in this repository the **Owner** is also its **User**.

**Work branch**: the branch of one **Work item** that its slices merge into, and which lands on the **Target branch** in one final pull request.

**Work item**: one piece of work from capture until it ships, meaning its tracker entry plus everything its number names, such as its branch, spec, slices, tickets and pull requests. Not a **Ticket**, which tracks one of its slices. Avoid: feature, task, issue.

**Working assumption**: a choice made so work can go on before the **User** has thought it through, cheap to reverse and recorded with what reversing it would cost; a hard-to-reverse choice is never one, because the **User** decides it. Not an **Open question**.
