---
name: coding-principles
description: Use when writing, changing or reviewing code — implementing a work item or slice, fixing a bug, refactoring, or reviewing a diff or pull request. Also use when the user asks to simplify or clean up code or remove dead code, says code is overengineered, too complex, hard to follow, duplicated or full of needless safeguards, or that an agent reported work as done when it was not. Not for Markdown documents.
---

# Coding principles

Rules for code that does what the work asks and nothing more, reads easily, and states plainly what was verified. _The work_ is the work item, or the user's request when there is none. _The report_ is your final message to whoever gave you the work, and the pull request body. A rule that is easy to over-apply ends with _Not when_: the case where applying it would cause the opposite failure.

## Path conventions

- `docs/workflow/` paths start at the repository root, `git rev-parse --show-toplevel`, not the current directory.

## How these rules apply

**Follow the repository's written rules over any rule here:** `AGENTS.md`, linter and formatter configuration, and Accepted decision records. Where a configured linter or check covers a rule here, leave that rule to it.

**Let existing code settle naming, style and layout, following the code nearest the change.** It never overrides the Errors or the Tests and done rules: a habit repeated in old code is not a decision.

**When two rules here conflict, keep the work's behaviour correct and verified first, then make the smaller change.** Name the conflict in the report.

**When you depart from a rule here, name the rule and the reason in the report.**

**A reviewer names the rule each design or style finding breaks.** A defect, such as wrong behaviour, lost data or a security hole, needs no rule; cite one only when it describes how the defect arose. A design or style point that breaks no rule here or in the repository is a suggestion, and says so.

**Hold a finding that asks for more code to these same rules.** A requested guard, abstraction or test for a case that cannot happen breaks them like any other code. Raise nothing, not even a suggestion, on code a _Not when_ here keeps.

## Scope

**Build everything the work asks for, including what its stated goal depends on.** These rules cut what nobody asked for; they never remove a requirement. When you think one is not needed, ask.

**Change only what the work asks for.** Every changed line traces to the work's intent or to making that change work. Current models add steps, options and safeguards nobody asked for, and each one is code someone has to read and keep.

- _Not when:_ the change cannot work without touching nearby code. Make that change, and name it in the report.

**Leave an improvement the work does not need as it is, and do not mention it.** A drive-by refactor hides in the diff and gets less review than the change around it.

**Name a problem outside the work only after a fresh subagent validated it independently.** Give the subagent the suspected problem and where it sits, without your proof or your opinion, and ask whether it is real and whether it matters. It passes when the subagent reproduced it on its own, with a failing test or a command, and can say who is hit and what goes wrong. Drop it otherwise.

**Give a problem that passed one line with the subagent's proof in the report, under a last heading `Noticed, not fixed`.** Leave the heading out when there is none. Neither create nor suggest a work item for it: a backlog that collects every finding stops being useful.

**Remove what your own change made unused:** imports, functions, parameters, files. On a request to clean up or remove dead code, remove unused code that was there before, too.

- _Not when:_ you have not proved it unused. Proof is the build or type check passing after removal, with the symbol not reachable from outside the repository, such as through a published package's interface, a plugin entry point or a documented command, and not reached by name through reflection, configuration or a framework. An empty search is not proof. Name it in the report instead.

**Treat removing an existing guard, fallback or abstraction as a change of behaviour, even on a request to clean up.** Remove one only when a test covers the behaviour it protects and passes before and after; otherwise name it in the report and leave it. Code that looks needless is sometimes load-bearing.

- _Not when:_ the guard silently continues or returns a default for a state the types or the code's own logic rule out. That is dead code under Errors: remove it, and name in the report what rules the state out.

## Reuse

**Search the repository, its installed dependencies and the standard library for an existing function, type or pattern before writing a new one, and use it when it fits.** Agents rebuild helpers that already exist, and two versions of one thing drift apart.

**Extend the existing code when the new behaviour belongs there, rather than layering a wrapper on top.** A layer added beside old code leaves both to maintain.

- _Not when:_ fitting the existing code would need a flag or a branch for each caller. Write the new one, and say in the report why the old one did not fit.

**Give a value one definition when its uses must change together**, such as a limit, a key or a message used in several places of production code. Values equal by coincidence stay separate, and tests may repeat literals so each reads on its own.

## Structure

**Add an abstraction only for a second caller that exists now.** An interface, base class, factory, registry, a config option the work did not ask for, or a parameter every caller passes the same value or leaves at its default, is otherwise a guess about the future, and the guess is paid for on every read.

- _Not when:_ it stands for something outside the process, such as a network service, the file system, the clock or randomness, and a test in this change replaces it in a way the repository's test tools cannot without it.

**Write one function a reader can follow top to bottom, rather than many small ones they must jump between.** Split off a part when it has a name of its own that tells the reader what it does. Length alone is never the reason to split.

**Return early for the cases that end the work, so the main path stays unnested.** Deep nesting is the first thing a reader loses track of.

## Errors

**Let an error the code cannot handle reach a place that can: re-raise it or return it, keeping its cause.** Add context when it helps. An empty catch, a catch that logs and continues, a discarded error value, a default or empty result returned on failure, or input the code cannot represent truncated or rounded to fit hides the failure and moves it somewhere harder to find.

- _Not when:_ the code has a real recovery, such as a retry of an operation that is safe to repeat, an alternative source, or a message the user can act on. Then handle exactly the errors that recovery covers.

**Check input where it enters from code or people you do not control, and trust it inside.** That boundary includes users, files, the network, other services and the callers of a public interface. A check that silently continues or returns a default for a state the code's own logic rules out, such as a null check on a value the type already excludes, is dead code that suggests the state can happen, and it needs no test.

- _Not when:_ the check fails loudly, such as an assertion or an exhaustiveness check. Keep it.

## Comments

**Write a comment only for what the code cannot say: the reason for a choice, a constraint, a gotcha.** A comment that restates the next line or narrates the change goes stale and buries the ones that matter.

- _Not when:_ the language or the repository expects doc comments on a public interface. Write those.

**State the reason in the comment itself.** A link to a lasting outside source, such as an upstream bug or a published standard, may follow the reason but never replaces it. A comment that points at a document, a brief or a work item goes stale when that target is moved, rewritten or closed after the work ships.

## Tests and done

**Make a failing test pass by fixing the code, never by changing the test to accept the wrong result.** Weakening an assertion, skipping a test, regenerating a snapshot or golden file without reading its diff, or special-casing a test's input in the code reports success on work that does not work.

- _Not when:_ the work changes the behaviour the test asserts. Change the test, and name the change and the reason in the report. When you only believe a test is wrong, ask.
- _Not when:_ the test failed or was flaky before your change. Leave it, and report it as failing before.
- _Not when:_ you wrote the test in this change and its expected value is wrong. Derive the value without running the code, such as by hand from the input, and say in the report how you derived it.

**Fix what a linter or type checker flags, rather than silencing it.** An ignore comment, a cast to an untyped value or a raised threshold hides the problem the check found.

- _Not when:_ the check is wrong about this line. Silence only that line, with a comment giving the reason.

**Fix the cause of a bug, not the place it shows up.** When you can only patch the symptom, say so in the report.

**Ask when the work leaves open a test's expected result or a user-visible outcome, rather than coding to whatever the tests accept.** Agents game tests far more often when the task leaves correct behaviour open.

- _Not when:_ nobody can answer. Choose the cheapest option to reverse, and code to it.

**List in the report, as working assumptions, each user-visible outcome the work left open and nobody settled, with what you chose.** Such outcomes include a payload shape, an output layout and the result for empty input.

**Run the listed checks before your first edit**, so the report can tell a failure you caused from one that was already there.

**When you report your own work as done, give the checks you ran and their results, failed runs and reruns included.** The checks are those `docs/workflow/areas.md` lists for the area you changed and its Used by chain; when none are listed, say so and name what you ran instead.

**Name as not verified each listed check you did not run and each requirement you did not verify.**

## Areas

**Run the `find-area` skill on the files the change will touch, before your first edit, and ask it for the rows whose checks to run.** It names every such row, and does not ask you to pick one.

**Run it again before the checks when the change added a manifest, such as a `package.json` or a `pyproject.toml`.** It stops the work when the new folder has no row in `docs/workflow/areas.md`, because the checks of the areas that use that folder would not run.

**Run the checks of the change's whole Used by chain, not only its own area's, before marking a pull request ready for review.** The chain is the checks of each of those rows plus those of every area in its Used by cell in `docs/workflow/areas.md`, and of every area in their cells in turn: when `shared` is used by `client` and `server`, a change to `shared` runs all three sets of checks. An area that imports the changed one can break without any edit of its own.

**Run each check from the directory in its Run from cell.**

**Mark no pull request ready for review while a check fails.**

**When a change adds or removes an import between areas, update the Used by cell in `docs/workflow/areas.md` in the same pull request, and the Setup cell of the importing area when the import needs the other area installed.** A stale Used by cell leaves out the checks of an area that now depends on the change, and a stale Setup cell leaves a fresh worktree unable to build the importing area.
