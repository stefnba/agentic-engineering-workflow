# Walkthrough

This file describes the most common paths.

## Introduction

Before the first work item, you set up the repository once, as [Setup](#setup) describes.

A work item moves through these stages:

- **[Backlog](#backlog):** you note an idea for later.
- **[Shape](#shape):** you and the agent settle what to build, and the agent writes the spec.
- **[Build](#build):** the agent writes the code and its tests, and subagents review them.
- **[Review](#review):** you read the pull request and say what to change.
- **[Ship](#ship):** the agent merges.

## The loop

The tracker is GitHub Issues, and each work item is one issue there. What outlasts a work item, such as a decision or a term, goes into the [project docs](#project-docs).

### Backlog

### Shape

### Build

### Review

### Ship

### Where work stands

## The repository

### Setup

### Branches, worktrees and pull requests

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

### Monorepos
