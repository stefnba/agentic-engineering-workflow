# Glossary

The words this project uses in its own sense, one meaning each. In code, docs and conversation, use each term as defined here, in place of any word in its Avoid list.

**App**: the program or product that one docs folder in `docs/workflow/areas.md` describes, such as `apps/rca/` with `apps/rca/docs/`; a repository whose rows all name the root `docs/` is one app. Not an **Area**, which an app may span several of, and not a shared library or `infra/`, which serves apps. Avoid: application.

**Area**: one directory of a repository that is built or tested on its own, listed as a row of `docs/workflow/areas.md`. Not a **Layout**, which is the shape of the whole repository. Avoid: workspace, project, module, component.

**Backlog**: the work items nobody has chosen yet, a state of a **Work item** rather than a kind of one. Avoid: backlog item.

**Consuming repository**: a repository the skills are installed into.

**Design**: the document that says how the code of a **Work item** is structured where its **Spec** leaves that open, such as its folders, names, interfaces and shared screen patterns. Not the **Spec**, which says what a user can observe, and not how a screen looks. Avoid: design doc, technical design.

**Layout**: the shape of a repository: single area, one product, independent apps or mixed. Avoid: monorepo type, repository kind.

**Open question**: a choice not made yet. Not a **Working assumption**, which is made for now.

**Owner**: the maintainer of this workflow repository, who decides its design. Not the **User**.

**Package**: a shared library that apps import, in a folder of its own with its own manifest, usually under `packages/`, such as `packages/ui`. Not an **App**, and not every workspace member, which npm and pnpm also call a package.

**Prototype**: a throwaway answer to one question about what to build, such as which of several layouts works best, which the **User** picks by trying it.

**Reference repository**: one of the agent-workflow skill repositories this project compares itself with in `docs/research/`, such as Matt Pocock's skills, the Elephant Goldfish Model, Spec Kit, OpenSpec, GSD, BMAD and superpowers.

**Shaping**: turning a chosen **Work item** into a **Spec** the **User** has approved. Not Shape Up's shaping, which comes before work is chosen. Avoid: planning, refinement, grooming, specifying.

**Slice**: one part of a **Work item** that runs end to end through every layer its behaviour needs and leaves the system working. Not a **Ticket**, which is the slice's entry in the **Tracker**. Avoid: task.

**Spec**: the document that says what a **Work item** should build and why. Not the **Design**, which says how its code is structured, not a test file such as `*.spec.ts`, and not the plan of a harness's plan mode. Avoid: plan, PRD, brief, proposal.

**Subagent**: an agent that a skill starts with a fresh context window, so it sees only what its brief gives it. Avoid: sub-agent.

**Target branch**: the branch a **Work item** lands on, named in `docs/workflow/git.md`, usually `main`. Not the **Work branch**, which lands on it.

**Ticket**: the entry in the **Tracker** that tracks one **Slice**, a child of its **Work item**'s entry. Not the **Slice**, which is the work itself, and not the work item's own entry. Avoid: sub-issue, slice issue.

**Tracker**: the one place that holds every **Work item** and its state. Not the **Backlog**, which is one state of the work items in it. Avoid: issue tracker, board, GitHub issues.

**User**: the person who uses the workflow in a **Consuming repository**. Not the **Owner**, though in this repository the **Owner** is also its **User**.

**Work branch**: the branch of one **Work item**, which its **Spec** was drafted on and which lands on the **Target branch** in one final pull request.

**Work item**: one piece of work from capture until it ships, meaning its tracker entry plus everything its number names, such as its branch, spec, slices, tickets and pull requests. Not a **Ticket**, which tracks one of its slices. Avoid: feature, task, issue.

**Working assumption**: a choice made for now, before the **User** has thought it through, and cheap to reverse. Not an **Open question**, which is a choice not made yet.
