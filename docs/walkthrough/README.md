# Walkthrough

You talk about what you want, and the agent does the rest. It waits for your clear yes before it publishes a spec, builds it or merges anything. Plain words are enough, and there are no commands to learn.

A whole piece of work can sound like this:

> **You:** What's in the backlog?
>
> **Agent:** Three ideas. I'd take 12, the CSV export, because two customers asked for it.
>
> **You:** Let's do that. One file per month, without drafts.
>
> **Agent:** Should credit notes be in it?
>
> **You:** Yes. Write the spec.
>
> **Agent:** Here it is. The reviewers found one gap, which I fixed. Publish it?
>
> **You:** Publish it and build it.
>
> **Agent:** The pull request is ready. All checks pass, and nothing is open.
>
> **You:** Merge it.

## The loop

| Step | You say | What you have afterwards |
| --- | --- | --- |
| [Spec](spec.md) | "Let's do 12" or a new idea, then "write the spec" and "publish it" | A GitHub issue holding the spec |
| [Build](build.md) | "Build it" | A tested and reviewed pull request |
| [Merge](build.md) | "Merge it" | The work on the target branch, and the issue closed |

A small, clear fix skips the spec: "the date on the invoice is wrong, fix it". An idea for later goes into the backlog: "note this for later".

## Other topics

| Topic | You say |
| --- | --- |
| [Status](status.md) | "Where are we?" |
| [Setup](setup.md) | "Set up this repository" |
| [Monorepos](monorepos.md) | Nothing special; the agent finds out which app you mean |

## What belongs here

These pages cover the common ways to work and the usual deviations, mostly ones that came up in real work. They leave out distant edge cases that may never happen. When one does happen, the agent shows you what it found and asks.

- **The walkthrough comes first.** We agree on a page, then write the skill that does what it says.
- **A new deviation or question joins a page only after it came up in real work.**
- **A deviation sits under the step where it happens.** Only what fits no step becomes a question at the end.

These pages will replace `docs/how-it-works.md` and `docs/design-notes.md`. Each of those files goes once the pages and skills cover what we still need from it.
