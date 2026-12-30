# Walkthrough

<!--

Rules for this file:

- **The walkthrough comes first.** We agree on a section here, then write or cut the skill to match it.
- **Write for two readers:** a person who works with the workflow, and an agent who writes a skill from a section.
- **Describe the most common path as an overview, not as a step-by-step guide.** What only a skill needs stays in the skill.
- **Open a section with what the thing is or holds.**
- **Add a deviation only for a failure seen in real work, and record that failure in `docs/skill-rationale/<name>.md`.**
- **Put that deviation in this file too when it belongs to the most common path,** as a bullet under the sentence where it happens.
- **State a fact in one section and link to it from the others.**
- **Use the terms of `docs/GLOSSARY.md`.**

-->

This file covers the most common paths. They leave out distant edge cases that may never happen.

These pages will replace `docs/how-it-works.md` and `docs/design-notes.md`. Each of those files goes once the pages and skills cover what we still need from it.

## Introduction

Before the first work item, you set up the repository once, as [Setup](#setup) describes.

A work item moves through these stages:

- **[Backlog](#backlog):** you note an idea for later.
- **[Shape](#shape):** you and the agent settle what to build, and the agent writes the spec.
- **[Build](#build):** the agent writes the code and its tests, and subagents review them.
- **[Review](#review):** you read the pull request and say what to change.
- **[Ship](#ship):** the agent merges.

## The loop: from a spec to merged code

### Backlog

The backlog holds the ideas you have not started yet. Each one is a work item, kept as an open GitHub issue. A line such as "customers want reminders on late invoices" is enough, because the details come later.

An idea often comes up during other work. You ask the agent to note it for later. It creates the issue, and the other work goes on.

When you are ready for something new, you pick a work item by issue number or ask the agent to triage (tbd if triage skill is coming to v2: It compares the backlog with the code, recommends one and says why). The one you pick moves to [Shape](#shape).

- **An idea is already built or no longer wanted:** the agent closes its issue once you name it, and never on its own.

### Shape

Shaping creates a spec that is used for the implementation.

Two ways to start:

- From the backlog:
- From a conversation. You have an idea, and there is no backlog issue yet.

**Usually, the idea is big or vague:**, so the agent offers to interview you.

Where the draft lives:
The shaping docs are drafted locally inside `` folder, already on a separte worktree.

"Write the spec" creates a worktree from the target branch, so your own checkout can be on any branch. Nothing in it is committed, and publishing deletes it.

```text
.worktrees/spec-invoice-export/.work/
  spec.md       what to build and why
  request.md    what you asked for, from the issue or the chat
  reviews/      what the reviewers found, and what you decided
```

**Fresh subagents review the spec.** They check the spec against your request and the code. Different angles.

After the spec is reviewed, it needs to be approved by the user through `` skill. The final spec text is then pasted into a GitHub Issue body (newly created or replaced if one existed already).

- **You started from the backlog:** the spec goes into that issue.
- **You started from a conversation:** the agent creates the issue.
- **There are several slices:** each gets a ticket.

#### Shortcut

The idea is that a small request, such as "the date on the invoice is wrong, fix it", can be built without all the ceremony. TBD how exactly.

### Build

**The agent builds.** It works on a branch in its own worktree, writes code and tests (test driven design), and runs the checks. With its first pushed commit it opens a draft pull request, as [Branches, worktrees and pull requests](#branches-worktrees-and-pull-requests) describes.

A work item can have one or several slices. A slice is one part of a work item that runs through every layer its behaviour needs and leaves the system working.

- Each slice goes through the steps above and comes back as its own small pull request.
- One last pull request brings everything to the target branch, and you approve that one too.

### Review

 **Fresh subagents review.** They compare the code with the spec or your request, and look for bugs. The agent fixes clear problems and runs the checks again.

Code review is done among several angles.

### Ship

Cleanup work is done, if any.

Final PR is merged. User needs to approve first.

The issue is closed and the branch and worktree removed.

### Where work stands

Every work item has a status that shows how far it is through the stages above. The status is derived, not stored.  

| Stage | Status | How the agent knows |
| --- | --- | --- |
| [Backlog](#backlog) | Backlog | The issue is open and shows none of the signs below |
| [Shape](#shape) | Shaping | The issue has an assignee, who is shaping it |
| [Build](#build) | Ready to build | The issue holds the reviewed spec that you approved |
| [Build](#build) | Building | The work has an open draft pull request |
| [Review](#review) | Ready to review | A pull request is marked ready for review |
| [Ship](#ship) | Done | The issue is closed |

When several signs fit, the lowest row in the table counts. A work item with both an approved spec and an open draft pull request is therefore Building. Between the start of the build and the first pushed commit, it still reads as Ready to build.

A work item with several slices shows the status of each slice and the progress of the whole, such as "2 of 3 slices merged".

## The workflow in general

Work items are tracked with GitHub Issues, and each work item is one issue there. What outlasts a work item, such as a decision or a term, goes into the [project docs](#project-docs).

### Setup

Setup records what the agent needs to know to work in your repository.

Two ways to start:

- **Brownfield (existing repository):** The agent reads the README, the code, the CI and the GitHub repository
- **Greenfield (empty repository):** There is nothing to read, so the agent asks what you are building, for whom and what is out of scope.

It leaves the settings, such as the target branch and the commands that check the code, and the first [project docs](#project-docs).

When you ask for setup, the agent takes what it can from the repository and asks you only for the rest. The result is a pull request that you merge.

### Work item tracking on GitHub

### Branches, worktrees and pull requests

The agent builds every work item on branches of its own, each in its own worktree, so your checkout can stay on any branch. Work reaches the target branch only through a pull request that you approve.

Two branches carry these names throughout:

- **Target branch:** the branch finished work lands on, usually `main`. Setup records which one it is.
- **Work branch:** the branch of one work item with several slices. Its slices merge into it, and it lands on the target branch in one final pull request.

A work item with one slice needs no work branch, only one branch and one pull request. Each branch reaches the branch it was cut from through one pull request:

| Branch | Cut from | Its pull request goes into | Opened as a draft | Marked ready for review |
| --- | --- | --- | --- | --- |
| The branch of a work item with one slice | The target branch | The target branch | With its first pushed commit | When the agent has finished the work item |
| A slice branch | The work branch | The work branch | With its first pushed commit | When the agent has finished the slice |
| The work branch | The target branch | The target branch | When the first slice has merged into it | When the last slice has merged into it |

A pull request opens with the first pushed commit and not earlier, because GitHub opens one only for a branch that has a commit its base lacks.

The work branch keeps unfinished slices off the target branch. When you drop a work item, the agent deletes its work branch, and the target branch stays untouched.

### Project docs

The project docs hold what outlasts a work item. The agent writes them, and creates each one only when it has something to hold.

| Doc | What it holds | What causes a change |
| --- | --- | --- |
| `PROJECT.md` | What you are building, for whom, and what it will not do | You change one of these |
| `GLOSSARY.md` | What your terms mean | You settle a term |
| `decisions/` | Choices that are hard to reverse | You make such a choice |
| `UNDECIDED.md` | Open questions and working assumptions | You leave a choice open, or make it only for now |
| `ARCHITECTURE.md` | How the code fits together | A build changes how it fits together |

**Every change to a project doc goes through the skill that writes that doc.** Neither you nor the agent edits the file directly.

After setup, a change reaches the docs through the work item that causes it:

[to come]

### Record IDs

These entries in the [project docs](#project-docs) get an ID, so that specs, code and other docs can point to a single entry:

| ID | What it is | Where it is |
| --- | --- | --- |
| `D-0002` | A decision | `decisions/` |
| `UC-2` | A use case | `PROJECT.md` |
| `Q-3` | An open question | `UNDECIDED.md` |
| `A-3` | A working assumption | `UNDECIDED.md` |

The agent picks the next free number when it writes the entry, and never reuses a number.

- **Two branches took the same number:** the agent finds it before the merge and renumbers the later one.

**Record IDs.** Each set of docs numbers its own records. IDs in the root `docs/` stay plain, such as `D-0002`. In an app's own docs they carry its short name, such as `D-rca-0003`.

### Monorepos

A monorepo holds several areas in one repository. An area is a folder that is built or tested on its own, such as an app, one layer of an app, or a shared package.

The layout says which areas form an app together, and that decides where the [project docs](#project-docs) go:

| Layout | Example | Where the project docs go |
| --- | --- | --- |
| One app in several layers | `apps/client`, `apps/server` | One set in the root `docs/` |
| Independent apps | `apps/rca`, `apps/invoicing` | One set per app, such as `apps/rca/docs/` |
| Mixed: several apps, some in layers | `apps/rca/client`, `apps/rca/server`, `apps/invoicing` | One set per app, which its layers share |

Any layout can also hold areas that are not apps:

- **Shared packages:** libraries that apps import, such as `packages/ui`.
- **Supporting folders:** anything else that serves the apps, such as `infra/`.

Their docs go with the app that uses them, or into the root `docs/` when several apps or none do.

A client and its server have the same users, terms and architecture, so one set covers both. Independent apps share none of these, so each keeps its own. The root `docs/` then holds only what binds several apps or belongs to none.

**Setting it up.** You run [Setup](#setup) once for the whole repository. The agent proposes the layout and a short name for each area, and you confirm both. Check the layout, because independent apps that share a package can look like one app. Check the names too: they appear in labels and [record IDs](#record-ids), and are hard to change later. After you add an app or a package, run setup again.

**Working in it.** You work as you would in a single app. The agent finds the area from the files a change touches, and reads that area's docs and the root ones. It runs the checks of that area and of every area that uses it, so a change to `packages/ui` also checks the apps that import it. A change that touches several areas stays one work item.
