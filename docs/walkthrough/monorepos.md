# Working in a monorepo

You work as you would in a single app. The agent finds out which app a change belongs to, runs the right checks and reads the right docs.

## Setting it up

The example has two apps, `apps/rca` and `apps/invoicing`.

1. **Set up the repository once, at the root.** The agent finds the apps and proposes a short name for each. Check the names, because they appear in labels and [IDs](setup.md#what-the-ids-mean) and are hard to change later.
2. **Answer one extra question:** which apps belong together as one product? Your answer decides where the docs go.

| Your answer | Where the docs go |
| --- | --- |
| All of them, such as a client and its server | One set in the root `docs/` |
| None of them | One set per app, such as `apps/rca/docs/`, and anything shared in the root `docs/` |
| Some of them | One set per product, and anything shared in the root `docs/` |

- **You add an app later:** the agent notices, proposes the settings for it, and you confirm.

## Working in it

Work as usual. For a change in `apps/rca`, the agent runs rca's checks and reads rca's docs.

- **The change is in a shared package:** the agent also runs the checks of every app that uses it.
- **The change touches both apps:** it stays one piece of work, and the checks of both run.
- **A decision affects both apps:** the agent proposes the root `docs/`, and you confirm.
- **The agent can't tell which app you mean:** it asks. This mostly happens with a new idea.
