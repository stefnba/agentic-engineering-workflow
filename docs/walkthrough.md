# Walkthrough

<!--

Rules for this file:

- **Everything here is a draft until it has worked in real use.** Where a skill, a decision record or another doc says something else, this file wins.
- **The walkthrough comes first.** We agree on a section here, then write or cut the skill to match it.
- **Write for two readers:** a person who works with the workflow, and an agent who writes a skill from a section.
- **Describe the most common path as an overview, not as a step-by-step guide.** What only a skill needs stays in the skill.
- **Open a section with what the thing is or holds.**
- **Add a deviation only for a failure seen in real work, and record that failure in `docs/skill-rationale/<name>.md`.**
- **Put that deviation in this file too when it belongs to the most common path,** as a bullet under the sentence where it happens.
- **State a fact in one section and link to it from the others.**
- **Use the terms of `docs/GLOSSARY.md`.**

-->

This file covers the most common paths and leaves out distant edge cases that may never happen.

## Introduction

Before the first work item, you set up the repository once, as [Setup](#setup) describes.

A work item moves through these stages:

- **[Backlog](#backlog):** you note an idea for later.
- **[Shape](#shape):** you and the agent settle what to build, and the agent writes the spec.
- **[Build](#build):** the agent writes the code and its tests, subagents review them, and the agent fixes the clear problems.
- **[Review](#review):** you read the pull request and say what to change.
- **[Ship](#ship):** you approve the merge, then the agent merges and cleans up.

## The loop: from a spec to merged code

### Backlog

The backlog holds the ideas you have not started yet. Each one is a work item, kept as an open GitHub issue. A line such as "customers want reminders on late invoices" is enough, because the details come later.

An idea often comes up during other work. You type the `add-backlog` command with the idea, the agent creates the issue, and the other work goes on.

**The agent checks the open issues before it adds one.** Two cases differ from a plain new one:

- **The idea is already there:** it adds nothing and names the issue.
- **A similar one exists:** it adds yours and names the other.

Each new issue gets a title you can recognise in a list. Its body holds your own words, or the line you picked from a list. The agent marks any context it adds as its own.

**Only you start `add-backlog`, so the backlog holds what you chose.** The agent adds nothing on its own and suggests nothing while it works on something else. Other skills also find or need new items, such as these:

- **`describe-project` only lists the work it found.** You add the ones you want with `add-backlog`.
- **`write-spec` creates an issue itself, after the same check.** It does so when you start from an idea that has no issue. It also does so when you agree to split off a question too big for the spec, or to keep something for later work: a choice you settled, or a part of the [design](#design) that can wait. If an issue already covers your idea, it asks whether to go on with that one.

When you are ready for something new, you pick a work item by its issue number or ask the agent to triage. The one you pick moves to [Shape](#shape).

**The agent recommends one work item and says why.** Through the `triage-backlog` skill, it orders the backlog by priority, then by the roadmap and what other work depends on each item. It checks items against the code until it finds one that is still needed, and names any it finds already built or duplicated. It changes nothing: you pick.

- **An idea is already built or no longer wanted:** the agent closes its issue once you name it, and never on its own. [Where work stands](#where-work-stands) says how a dropped work item closes.

### Shape

Shaping turns an idea into a spec that you have approved. The spec says what to build and why, and the agent [builds](#build) from it. Every work item needs a spec before it is built.

Shaping starts in one of two ways:

- **From the backlog:** you have picked a work item, as [Backlog](#backlog) describes, and its issue is the starting point.
- **From a conversation:** you have an idea, and there is no issue for it yet.

**The idea is usually big or vague, so the agent offers to interview you.** The `interview-me` skill runs that interview. When you skip it, the agent asks you to write down everything you have in mind, in any order. If that is enough, it drafts the spec. If not, it first asks for what is missing.

**When you ask for the spec, the agent drafts it in a worktree of its own.** If you started from a conversation, the `write-spec` skill first checks that [no open issue covers your idea](#backlog), then creates one itself, with a body like that of any [new issue](#backlog). The skill then creates the worktree and its branch from the [target branch](#branches-worktrees-and-pull-requests) and names both after the issue number. Your own checkout can stay on any branch.

**The agent offers a [design](#design) when the work needs one,** and that section says when. With the offer, you see only the intent and the stories. A story is one sentence on who does what. The criteria, which say how each story is checked, come after the design, or after you say no. When the agent offers no design, you see the whole draft at once.

**The agent cuts the work into slices as part of the draft.** A slice is one part of a work item that runs through every layer its behaviour needs and leaves the system working. The agent makes as few as possible, and you see the cut with the draft.

The drafts are in the `.work/` folder of the new worktree:

```text
.worktrees/123-invoice-export/.work/
  spec.md            the draft of the spec
  request.md         what you asked for, and what the interview found
  design.md          the design, when there is one
  reviews/           what the reviewers of the design and the spec found, and what you decided
```

Each work item has a worktree of its own, so `.work/` needs no subfolder named after the work item.

**You can start a new session between the steps, because each one reads these files.** An interview fills the session with documents and search results that the spec no longer needs. So `write-spec` first saves your confirmed summary in `request.md`, with the reasons and facts behind it, and recommends a new session before it drafts.

Type `write-spec` with the issue number there, or say "go on" to stay. The agent recommends a new session again after the review of a design, before the review of the spec and before publishing.

The agent commits these files on the branch, so you can see how the draft changes. Publishing the spec keeps this worktree and its branch. The branch becomes the [work branch](#branches-worktrees-and-pull-requests) that the slices merge into.

**Fresh subagents review the spec.** Through the `review-spec` skill, they check it against your request and the code, each from one angle: purpose, simplicity, clarity, fit with the code, risks, security and slices. When there is a [design](#design), they also check that it can deliver each criterion and that the spec does not contradict it. Another fresh subagent, the validator, then tries to disprove each finding and keeps only what holds and matters. The agent fixes the clear problems by itself, such as a line that contradicts what you asked for, and shows you what it changed. Such a fix never changes a choice you settled. You decide the rest, such as preferences, scope and any choice between options. A last fresh subagent then checks only the fixes. The findings and your decisions are saved in `reviews/`, so you can pause a review and continue it later.

**You approve the reviewed spec through the `publish-spec` skill.** The final text then replaces the body of the work item's issue. The findings you rejected, those on the design included, go into a comment on that issue, each with your reason, so the code reviewers in [Build](#build) do not raise them again. When there is a [design](#design), publishing attaches it to that issue. The agent then removes `.work/` from the branch, because GitHub now holds what the build needs.

When a work item has several slices, publishing also gives each one a ticket, which is a child issue of the work item's issue.

#### Design

A design settles how the code is built where the spec leaves that open: its structure, folders and names, the shape of an API, or a screen pattern that several screens share. The [spec](#shape) says what the user can observe, and neither file repeats the other. On a conflict, the spec wins on behaviour and the design on structure.

Say you want to export invoices as a CSV file, and `PROJECT.md` already plans an export of customers. Two open choices depend on each other: where the code of an export goes, and who fetches its rows. The design settles them with an example:

```ts
// src/invoices/export.ts: each list has one such file
export const invoiceExport = defineExport({
  url: "/invoices.csv",
  rows: listInvoices, // the same query that fills the list on the screen
  columns: invoiceColumns,
});
```

**The agent offers a design when such choices depend on each other and later code will copy or call the result.** Choices you already settled count too, such as those from the interview: they go into the design as settled, and are tried and attacked with the rest. When there is no design, the spec holds the structure choices you settled, and the reason decides what happens to the open ones:

- **The code, a convention or an earlier decision record already answers the choices:** the agent names the pattern it follows.
- **Choices are open, but do not meet both conditions:** the agent asks you about each one while it drafts the spec.
- **You say no:** the agent does not ask again, and the build settles the open choices. You can still ask for a design until the spec is published.

**You can also ask how to structure something before there is a work item.** The agent answers in chat with an example, then asks what you want to build with it first. You type `write-spec` with that idea in the same session, so that your answers are kept, and the offer above applies to it.

**You settle one choice at a time.** Through the `write-design` skill, the agent shows each choice with an example, an alternative and its recommendation. Here the alternative is one export service that knows every list, and it loses because each new list would have to change it. Before the agent writes the options, a subagent looks up how the official docs and widely used repositories solve it. The common form is then one of the options, with its links. You can add an option at any time. A new option for a settled choice opens that choice again, and the agent names the settled choices that depend on it.

**The design is a living document that outlasts your sessions.** `design.md` holds each open choice with its options, what was tried and what you refused, and each settled one with its reason. Once no choice is open, its first section shows how the result fits together: the folder tree, and one user action followed through the parts. The agent saves as you go, also before you have answered. Stop whenever you like, and type `write-spec` with the issue number in a new session to go on.

**Fresh subagents attack the design.** Through the `review-design` skill, one looks for what breaks, such as a login that the dev proxy refuses, and for a simpler structure. The rest works as in the [review of the spec](#shape), from the validator to the check of the fixes. You decide the other findings one at a time, because one answer can change the next. The agent then goes on with the criteria and the slices.

**`write-design` and `review-design` try out what they cannot be sure of,** such as whether a login works through the dev proxy. They do so in a throwaway copy of your repository, a temporary worktree that is never committed or pushed. A subagent runs the trial, so that its output does not fill your session. The result goes into the design, and the trial's code is deleted. A trial answers "does it work?", while a [prototype](#prototype) answers "which do you want?".

**A design covers planned features, but builds nothing for them.** What is expensive to change later is settled now, such as one file per list, because the export of customers needs it too. For what can wait, such as an Excel format, the agent asks whether to keep it in the [backlog](#backlog). Ideas nobody planned are left out. The design is built with the first feature that uses it, and the export of customers then follows that code.

**Publishing attaches the design to the work item's issue as an artifact,** a Markdown document named after it, such as `Design - Invoice export`. There it stays with the issue it belongs to and adds no extra issue, and GitHub keeps its earlier versions. Agents read it with `gh`, which shows an artifact only when asked. So the issue's body has a `## Design` section that links the design and says to read it before building, and so has each slice's ticket.

#### Prototype

A prototype answers one question that talking cannot settle, such as which of three layouts works best, before you approve the spec. The agent proposes one during the interview or while it drafts the spec, and you can ask for one yourself.

What the agent makes depends on the question:

| Question | What you get to compare |
| --- | --- |
| A screen or how a user moves through it | Three to five variants that differ in structure, not only in colour or wording. You switch between them in the browser. |
| An API or an architecture where you must compare versions to choose | Three to five versions in writing, each with an example of its use and its trade-offs. The agent builds the ones you want to try. |
| Logic, such as the states of an invoice | One small page on which you click through the cases. |

**You pick, and the pick goes into the spec,** or into the [design](#design) when it is about structure. It is described there in words, and the spec links to the prototype.

**The prototype never becomes the product.** The `prototype` skill gives it a branch and a worktree of its own, and that branch is never merged. In [Build](#build), the agent writes the code anew, and the reviewers compare the result with the prototype too, because words alone lose the details of a screen. The agent deletes the prototype's branch once the work item has merged.

#### Shortcut

TBD: what the shortcut is, which is Q-22 in `docs/UNDECIDED.md`. It does not depend on whether the work is small or large, and the work still has a spec.

### Build

Build is a loop: the agent writes the code, fresh subagents review it, and the agent fixes the clear problems, until the review is clean. You wait for the agent during this stage, and the pull request stays a draft.

**The agent builds.** Through the `implement` skill, it works from the approved [spec](#shape) and from the [design](#design), when there is one. It writes each test before the code that makes it pass, and then runs the checks. The work happens on the branch of the work item or the slice, in a worktree, and shows up as a [draft pull request](#branches-worktrees-and-pull-requests).

**Fresh subagents review the code.** Through the `review-code` skill, they check it, each from one angle: whether it matches the spec and the design, whether it is correct and secure, whether the tests prove it, and whether it is simple and follows the repository's rules. As in the spec review, a fresh validator tries to disprove each finding, so the agent that wrote the code never judges findings on its own work. The findings stay in the agent's session, because it fixes the clear problems at once.

**After the first round, only the fixes are checked.** The agent fixes the clear problems and runs the checks again. One fresh subagent then reads the fixes and the findings behind them, and says whether each problem is solved and what a fix broke. Reviewing the whole change again would mostly bring up new, smaller points. The review is clean when no clear problem is left. Then the agent marks the pull request ready for review.

**What is not a clear problem is yours to decide.** The agent lists such findings in the pull request's body, for example a choice the spec left open. When clear problems are left after three rounds, the first one included, it stops and shows them to you.

**Each [slice](#shape) goes through this loop on its own.** When a work item has several slices, each one comes back to you as its own small pull request. One last pull request brings them all to the target branch, and you approve that one too. The subagents do not review it again, because they reviewed every slice.

**When the spec or the design turns out to be wrong, the agent stops and asks you.** It shows what does not work and proposes a change. The spec or the design changes only once you agree, as [Review](#review) describes.

**The agent drops most problems it notices outside its task.** Agents always find something, and a backlog that collects every finding stops being useful. When the current work needs the fix, the agent makes it as part of that work. It mentions any other problem only after an independent validation. A fresh subagent gets the suspected problem, without the first agent's proof or opinion, and both of these must hold:

- **It is real:** the subagent reproduced it on its own, with a failing test or a command.
- **It matters:** the subagent can name who is hit and what goes wrong, such as a customer who gets a wrong invoice total. Style, naming and "could be cleaner" never count.

Such a problem gets one line at the end of the pull request's body, with its proof. The agent neither creates a work item for it nor suggests one, so it reaches the [backlog](#backlog) only when you say so. A real problem that the agent cannot prove is lost, which is the price of a short backlog.

### Review

Review is your turn. The agent has finished its part and waits while you read the pull request.

**You say what to change.** The pull request becomes a draft again, what you ask for goes back through the [Build](#build) loop, and you wait for the agent. The loop starts with a full review again, because your changes are new work. Once the subagents' review is clean, the pull request returns to you. When you have nothing left to change, the work moves on to [Ship](#ship).

**When your request changes what the spec or the [design](#design) says, the agent first shows you the new wording, and changes the text on its issue once you agree.** The reviewers and later slices then work from what you now want. A short comment on the work item's issue says what changed and why.

### Ship

Ship brings the finished work in: you approve the merge, and the agent does the rest. You approve by starting the `ship` skill for that pull request, and until then the agent waits.

**The agent merges only what was tested.** Two changes that each pass alone can break together. So when the branch this work goes into has commits that the work lacks, the agent brings the work up to date and runs the checks again. It merges only once the checks pass, and the pull request's CI too, if there is any. If that takes a change to the code, such as solving a conflict, the work goes back through [Build](#build) and returns to you. Otherwise your approval still holds.

**The agent merges and cleans up.** It merges the pull request and removes its branch and worktree, both on your computer and on GitHub. After the last merge of a work item, a [prototype](#prototype) goes too. [Branches, worktrees and pull requests](#branches-worktrees-and-pull-requests) says which merge method it uses.

**The agent closes the issue right after the merge.** When a slice's pull request merges into the [work branch](#branches-worktrees-and-pull-requests), it closes the slice's ticket. When the work item's pull request merges into the target branch, it closes the work item's issue.

### Where work stands

Every work item has a status that shows how far it is through the stages above. The agent derives it from the signs in this table, and sets GitHub's own status from it:

| Stage | Status | How the agent knows | Status on GitHub |
| --- | --- | --- | --- |
| [Backlog](#backlog) | Backlog | The issue is open and shows none of the signs below | Backlog |
| [Shape](#shape) | Shaping | The issue has an assignee, who is shaping it | Todo |
| [Build](#build) | Ready to build | The issue holds the reviewed spec that you approved, or it is the ticket of a slice | Todo |
| [Ship](#ship) | Merged, not closed | The pull request is merged, but the issue is still open and nobody reopened it | In review |
| [Build](#build) | Building | The work has an open draft pull request | In progress |
| [Review](#review) | Ready to review | A pull request is marked ready for review | In review |
| [Ship](#ship) | Done | The issue is closed | Done, Not planned or Duplicate, which GitHub sets |

When several signs fit, the lowest row in the table counts. A work item with both an approved spec and an open draft pull request is therefore Building. Between the start of the build and the first pushed commit, it still reads as Ready to build.

**Filter and group by the status on GitHub, but do not change it there on an open issue.** The agent never reads it, and its next sync sets it back. The sync runs after each step that changes the status, and for all open issues when you ask where the work stands. After you change a pull request by hand, GitHub can show an old status until then. Add `no:parent-issue` to a search on GitHub to see work items without their tickets.

A work item with several slices shows the status of each slice and the progress of the whole, such as "2 of 3 slices merged".

A work item you drop also reads as Done, because its issue is closed. The reason GitHub stores with the closed issue tells it apart from finished work:

- **Not planned:** you no longer want it.
- **Duplicate:** another issue covers it, and the closed issue links to that one.

The agent uses no label for this and does not delete the issue, so you can still find it and reopen it.

## The workflow in general

Work items are tracked with GitHub Issues, and each work item is one issue there. What outlasts a work item, such as a decision or a term, goes into the [project docs](#project-docs).

### Setup

Setup records what the agent needs to know to work in your repository. When you ask for it, the agent takes what it can from the repository and asks you only for the rest.

Where it starts depends on the repository:

- **Existing repository (brownfield):** the agent reads the README, the code, the CI and the GitHub repository.
- **Empty repository (greenfield):** there is nothing to read, so the agent asks you for the settings.

The agent writes the settings, such as the target branch and the commands that check the code, into the [workflow docs](#workflow-docs). It also adds starting rules for commits and names in `docs/conventions/` when the repository has none. You look at the files, and the agent commits and pushes them once you agree. Setup never opens a pull request.

Setup does not write the [project docs](#project-docs). It recommends `describe-project`, which runs the skills that write all of them but `research/`.

### Work item tracking on GitHub

A work item is one GitHub issue from the first idea to the merge. Its body holds your request at first and the spec once you approve it. Its comments hold what comes up on the way, such as rejected findings, and what changed in the spec or the design and why. The [design](#design) is attached to it as an artifact.

Each work item gets a type and the label of every [area](#monorepos) it touches. A priority is optional. The type says what kind of work it is:

- **Feature:** adds or changes what the product does.
- **Bug:** the product does something wrong.
- **Task:** any other work, and the ticket of a slice.

The priority is GitHub's own Priority field: Urgent, High, Medium or Low. You can set it on the issue yourself or have the agent do it. The agent never picks one unasked, and a work item without one comes after the others in triage. A ticket has none.

The agent reaches the issues through the `track-work` skill, which also derives [where work stands](#where-work-stands).

### Branches, worktrees and pull requests

The agent builds every work item on branches of its own, each in its own worktree, so your checkout can stay on any branch. Work reaches the target branch only through a pull request that you approve.

Two branches carry these names throughout:

- **Target branch:** the branch finished work lands on, usually `main`. Setup records which one it is.
- **Work branch:** the branch of one work item. It is the branch the spec was drafted on in [Shape](#shape), and it lands on the target branch in one final pull request.

A work item with one slice is built directly on its work branch. With several slices, each slice has a branch of its own that merges into the work branch. Each branch reaches the branch it was cut from through one pull request:

| Branch | Cut from | Its pull request goes into | Opened as a draft | Marked ready for review |
| --- | --- | --- | --- | --- |
| The work branch of a work item with one slice | The target branch | The target branch | With its first pushed commit | When its review loop in [Build](#build) has ended |
| A slice branch | The work branch | The work branch | With its first pushed commit | When its review loop in [Build](#build) has ended |
| The work branch of a work item with several slices | The target branch | The target branch | When the first slice has merged into it | When the last slice has merged into it |

A pull request opens with the first pushed commit and not earlier, because GitHub opens one only for a branch that has a commit its base lacks.

How a pull request merges depends on what it brings in:

| Pull request | Merge method | What the branch it goes into gets |
| --- | --- | --- |
| A slice | Squash merge | One commit for the slice |
| A work item with one slice | Squash merge | One commit for the work item |
| A work item with several slices | Merge commit | Every commit of the work branch, so each slice stays a commit of its own |

With a merge commit, a line of code leads back to the slice that wrote it, and you can undo one slice alone. So that the spec drafts stay out of the target branch's history, publishing the spec folds their commits away before the first slice is built.

The work branch keeps unfinished slices off the target branch. When you drop a work item, the agent deletes its work branch and [closes its issue](#where-work-stands) with any open tickets, and the target branch stays untouched.

### Workflow docs

The workflow docs hold the settings the agent works by, while the [project docs](#project-docs) are about what you build. They are in `docs/workflow/` at the root of the repository:

| Doc | What it holds |
| --- | --- |
| `areas.md` | The [layout and the areas](#monorepos) of the repository, the commands that check each area, and where its project docs go |
| `git.md` | The target branch, the merge methods, the names of [branches and worktrees](#branches-worktrees-and-pull-requests), and where a spec draft is kept |
| `tracker.md` | The GitHub repository that holds the work items, and the types, priorities and labels they can get |
| `models.md` | Which model does each kind of work, such as shaping, building or reviewing, in Claude Code and in Codex |

[Setup](#setup) writes these files. To change a setting later, edit its file by hand or run setup again.

### Project docs

The project docs hold what outlasts a work item. The agent writes them, and creates each one only when it has something to hold.

| Doc | What it holds | What causes a change |
| --- | --- | --- |
| `PROJECT.md` | What you are building, for whom, and what it will not do | You change one of these |
| `GLOSSARY.md` | What your terms mean | You settle a term |
| `decisions/` | Choices that are hard to reverse | You make such a choice |
| `UNDECIDED.md` | Open questions and working assumptions | You leave a choice open, or make it only for now |
| `ARCHITECTURE.md` | How the code fits together | A build changes how it fits together |
| `research/` | Reports on outside facts, with their sources | You ask a question about such facts |

**Every change to a project doc goes through the skill that writes that doc.** Neither you nor the agent edits the file directly.

After setup, a change reaches the docs through the work item that causes it:

- **In [Shape](#shape):** what you settle, such as a decision, a term or an open question, is written on the work branch beside the spec draft.
- **In [Build](#build):** when the work changes how the code fits together, the agent also updates `ARCHITECTURE.md` before it gives you the pull request, so you review both together.

The change therefore reaches the target branch with the work item, and disappears with it when you drop the work item.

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

**Each set of docs numbers its own records.** IDs in the root `docs/` stay plain, such as `D-0002`. In an app's own docs they carry its short name, such as `D-rca-0003`.

### Monorepos

A monorepo holds several areas: folders that are built or tested on their own, such as an app, a layer of an app or a shared package.

An app is a program or product with its own users, terms and architecture. A client and its server share these, so they are layers of one app.

The layout is the shape of the whole repository. A monorepo has one of these:

- **One product:** one app in several layers, such as `apps/client` and `apps/server`.
- **Independent apps:** several apps, none of them split into layers, such as `apps/rca` and `apps/invoicing`.
- **Mixed:** several apps, at least one of them in layers, such as `apps/rca/client` and `apps/rca/server` beside `apps/invoicing`.

**Only an app can have a full set of [project docs](#project-docs) of its own, and only when the repository holds several apps.** The table shows where the project docs of each area go:

| Area | Where its project docs go |
| --- | --- |
| The only app in the repository, with all its layers | The root `docs/` |
| One of several apps, such as `apps/rca`, with all its layers | A folder inside that app, such as `apps/rca/docs/` |
| A supporting folder, such as `infra/` | The docs folder of the app it serves, or the root `docs/` when it serves several apps or none |
| A shared package, such as `packages/ui` | Its `ARCHITECTURE.md` in a folder inside that package, such as `packages/ui/docs/`. Its other docs in the docs folder of the app it serves, or the root `docs/` when it serves several apps or none |

When the repository holds several apps, the root `docs/` holds only what binds several of them or belongs to none.

A shared package gets its own `ARCHITECTURE.md` when you ask for that package's architecture. From then on the agent reads it and keeps it up to date.

**Setting it up.** You run [Setup](#setup) once for the whole repository, and again after you add an app or a package. The agent proposes the layout, a short name for each area and the folder its project docs go to. Once you confirm them, setup records each area with that folder in `docs/workflow/areas.md`, one of the [workflow docs](#workflow-docs).

Check the layout before you confirm, because independent apps that share a package can look like one app. Check the names too: they appear in labels and [record IDs](#record-ids), and are hard to change later.

**Working in it.** You work as you would in a repository with one app. The agent finds the area from the files a change touches, and writes its project docs where the table above puts them. It writes to the root `docs/` instead when you say that a point binds several apps, and it always reads the root docs too.

The agent runs the checks of that area and of every area that uses it, so a change to `packages/ui` also checks the apps that import it. A change that touches several areas stays one work item.

## Still to do

Remove a bullet when it is done.

- **To decide:** Q-22 in `docs/UNDECIDED.md`, on what the [Shortcut](#shortcut) is.
- **Test:** whether agents in both harnesses read the [design](#design) that the `## Design` section links, also when they start from a slice's ticket.
