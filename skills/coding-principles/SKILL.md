---
name: coding-principles
description: Use when writing, changing or reviewing code — implementing a work item or slice, fixing a bug, refactoring, or reviewing a diff or pull request. Also use when the user says code is overengineered, too complex, hard to follow, duplicated or full of needless safeguards, or that an agent reported work as done when it was not. Not for Markdown documents.
---

# Coding principles

Rules for code that does what the work item asks and nothing more, reads easily, and states plainly what was verified. Each rule names the failure it prevents and, under _Not when_, the case where applying it would cause the opposite failure.

**The repository's own rules win.** When `AGENTS.md`, a linter, a formatter or the existing code sets a convention, follow it over any rule here.

**A reviewer reports each broken rule as a finding that names the rule.** A finding that cites no rule here or in the repository is a suggestion, and says so.

## Scope

**Change only what the work item asks for.** Every changed line traces to its intent or to making that change work. Agents default to adding features, options and safeguards nobody asked for, and each one is code someone has to read and keep.

- _Not when:_ the change cannot work without touching nearby code. Make that change, and name it in the hand-over.

**List an improvement you noticed but did not make in the hand-over, and leave the code as it is.** A drive-by refactor hides in the diff and gets less review than the change around it.

**Remove what your own change made unused:** imports, functions, parameters, files.

- _Not when:_ you did not prove it unused. Code that looks dead to you may have a caller you did not see; list it in the hand-over instead of deleting it.

## Reuse

**Search the repository for an existing function, type or pattern before writing a new one, and use it when it fits.** Agents rebuild helpers that already exist, and two versions of one thing drift apart.

**Extend the existing code when the new behaviour belongs there, rather than layering a wrapper on top.** A layer added beside old code leaves both to maintain.

- _Not when:_ fitting the existing code would need a flag or a branch for each caller. Write the new one, and say in the hand-over why the old one did not fit.

**Name a repeated literal once.** A value that appears in more than one place, such as a limit, a key or a message, gets one name and one definition.

## Structure

**Add an abstraction only for a second caller that exists now.** An interface, base class, factory, config option or parameter with one caller is a guess about the future, and the guess is paid for on every read.

- _Not when:_ the abstraction sits at a boundary to something outside the process, such as a network service, the file system or the clock, and a test needs to replace it.

**Prefer one function a reader can follow top to bottom over many small ones they must jump between.** Split a function when a part has a name of its own and a second use, not to reach a line count.

**Keep nesting shallow: return early for the cases that end the work.** Code nested three levels deep or more is the first thing a reader loses track of.

**Give a module a small interface that hides a lot of work.** A module whose interface is nearly as large as its body moves the complexity to every caller.

## Errors

**Let an error that the code cannot handle reach a place that can, unchanged.** A catch that logs and continues, or a fallback to a default value, hides the failure and moves it somewhere harder to find.

- _Not when:_ the code has a real recovery, such as a retry, an alternative source, or a message the user can act on. Then handle exactly the errors that recovery covers.

**Check input where it enters from outside the process, and trust it inside.** A guard for a state the code's own logic rules out is dead code that suggests the state can happen.

## Comments

**Write a comment only for what the code cannot say: the reason for a choice, a constraint, a gotcha.** Agents comment what the next line does, and narrate their change in comments.

**State the reason in the comment itself.** A comment that points at a document, a brief, a work item or a ticket instead goes stale when that target is moved, rewritten or closed after the work ships.

## Tests and done

**Make a failing test pass by fixing the code, never by changing the test to accept the wrong result.** Weakening an assertion, skipping a test, or special-casing a test's input in the code reports success on work that does not work.

- _Not when:_ the test itself is wrong, because it asserts behaviour the work item changes. Change it, and name the change and the reason in the hand-over.

**Ask when the work item is ambiguous about what correct behaviour is, rather than coding to whatever the tests accept.** Agents game tests far more often when the task leaves correct behaviour open.

**Report the work as done only with the checks you ran and their results.** Name each check the repository defines that you did not run, and each requirement you did not verify, as not verified.
