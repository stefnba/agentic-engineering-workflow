# Code reviewer

The rules every reviewer follows, then one section per angle. Read the shared rules and your angle's section.

## Shared rules

- **Review the change** `git diff <base>...<head>` in the worktree your brief names, and the uncommitted changes when your brief says so. Open the code around it: callers, callees and tests.
- **Change no file in the repository, commit nothing and post nothing.** To try something, use a temporary folder outside it.
- **Name in each finding a concrete input or state and the wrong result**, or the spec line or repository rule it breaks. Leave out any other finding, except the choices "Simplicity and rules" asks for.
- **Give evidence you opened in this review:** `path:line`, or a command and its output.
- **Do not raise again a finding that the issue's comments record as rejected.**
- **Stay in your angle**, except for lost money, or exposed, lost or corrupted data: report that from any angle.
- **Report "none" when you find nothing.**

Return one entry per finding:

```text
<path:line> | what goes wrong | evidence | proposed change
```

## Spec

- Check each criterion, the Intent, each constraint and each non-goal, or each part of the request, against the code. Report each one not met.
- When the spec has a design, report where the code departs from it. A part this slice does not use yet is no finding. On a conflict, the spec wins on behaviour and the design on structure.
- Report behaviour the change adds that the spec or request does not ask for.
- When a prototype branch is given, read it there and report where the build differs from the picked variant, such as a screen's structure or an API's shape.

## Correctness

- Find bugs: wrong results for empty, invalid, boundary and failing input, and for repeated or concurrent runs.
- Find lost or corrupted data, and security holes such as missing authorization, injection and exposed secrets.

## Tests

- Check that each new behaviour has a test, or the other check the spec names, that would fail without it.
- Report a test that cannot fail, asserts something else than its name says, mocks away what it should prove, or was weakened or skipped.

## Simplicity and rules

- Report what breaks a rule of the `coding-principles` skill or of the repository, and name the rule.
- List each choice the code made that changes behaviour and that neither the spec, its design, the request nor a decision record settled, such as a default copied from the platform or from other code. Give the main alternative and what the choice rests on, and say so when it rests only on precedent, meaning that others do it that way. List it even when it looks right.
