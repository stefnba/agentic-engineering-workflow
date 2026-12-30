# Setup

You set up a repository once, in one conversation. The agent reads what is there and asks only what it cannot find. After that, the [project docs](../walkthrough.md#project-docs) change as you work.

## Two ways to start

**In a repository with code.** Say "set up this repository". The agent reads the README, the code, the CI and the GitHub repository, then sends you one proposal:

```text
Invoicing lets freelancers send invoices and see who has paid.
Target branch: main. Checks: pnpm lint, pnpm test.
One question: is there anything it should deliberately not do?
```

**In an empty repository.** Say the same. There is nothing to read, so the agent asks what you are building, for whom and what is out of scope. The first build adds the checks.

If you ask for a feature in a repository without setup, the agent offers setup first and then continues with your feature.

## From the proposal to work

1. **Correct the proposal or say yes.**
2. **The agent opens a pull request** with the settings and the first project docs, and you merge it.
3. **Start working.**
   - **A setting changes later:** say so, for example "we merge into `dev` now". The agent updates it.

## What the IDs mean

Some entries get an ID, so that specs, code and other docs can point to them.

| ID | What it is | Where it is |
| --- | --- | --- |
| `D-0002` | A decision | `decisions/` |
| `UC-2` | A use case | `PROJECT.md` |
| `Q-3` | An open question | `UNDECIDED.md` |
| `A-3` | An assumption you work with for now | `UNDECIDED.md` |

The agent picks the next free number when it writes the entry, and never reuses an old one. You don't have to remember any of them, because the agent always says what an ID stands for.

- **Two branches took the same number:** the agent finds it before the merge and renumbers the later one.
- **You have several apps with their own docs:** the ID carries the app's name, such as `D-rca-0003`.
