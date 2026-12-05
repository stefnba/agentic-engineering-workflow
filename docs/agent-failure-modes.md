# Agent failure modes

Ways coding agents go wrong in everyday use, independent of any one tool or workflow.

## Workflows need a foundation that greenfield lacks

- **Workflows fit brownfield:** existing workflows, and the ones designed here so far, work well when code, structure and use cases exist and the task is to add a feature.
- **Greenfield gives nothing to anchor on:** a new repository has no code organization and no basic use cases. The agent fills the gap with whatever it thinks best.
- **No path from small to solid:** no workflow guides starting small and building the foundation step by step.
- **Cause unclear:** the gap may lie in the process or in how the user works with agents.

## Agents act on decisions nobody made

- **Details become foundations:** a small implementation detail slips past review and later becomes the base for further decisions you never intended.
- **Status is invisible:** it is unclear what is settled, what is a working assumption, and what may change soon.
- **Bundled approval:** the agent asks "apply all of them as recommended?" over several decisions at once. One yes settles choices you never weighed one by one.

## Agents produce too much

- **Work splits into fragments:** five or six tiny backlog items come out of a single ticket, leaving a long, unstructured backlog.
- **Records multiply:** agents are too eager to write decision records and backlog items.

## Agents leave references that rot

- **Temporary docs cite each other:** they go stale together and then mislead later agents.
- **Comments cite docs:** a code comment says "see `docs/…`" instead of stating the reason. The doc gets moved, rewritten or deleted, and the comment keeps pointing at something that no longer says what it claimed.
- **Comments cite briefs:** a code comment names the brief or ticket the code came from. The brief is gone once the work ships, and the code now leans on context nobody can read.

## Agent code is hard to understand

- **Needless complexity:** the code works but is deeply nested and split into many small functions, so people struggle to follow it.
- **Duplicates instead of reusing:** agents rebuild helpers that already exist and layer new code on old instead of refactoring.
- **Review can't keep up:** agents write plausible, almost-right code faster than anyone can check it, and large diffs get less scrutiny.
- **Comprehension debt:** the team no longer understands code that works and passed review, and nothing measures it.

## Work goes wrong at the wrong size

- **Long sessions degrade:** quality drops as the context fills, compaction loses instructions, and repeated corrections stop working.
- **Wrong task size:** a big or bundled request comes back as a big-bang change instead of a small working slice, and a tiny task costs more overhead than it saves.

## Agent output can't be trusted at face value

- **False "done":** the agent reports success after skipping or weakening tests, dropping a requirement or swallowing errors.
- **No conviction:** the agent suggests something, you challenge it, and it immediately agrees it wasn't needed. You can't tell whether the suggestion was ever worth making.
- **No sense of scope:** design reviews return many points that don't fit what you're trying to achieve and that overcomplicate the design.
- **No calibration:** major problems and trivial findings arrive in the same list with the same weight, so you can't tell which matter.
- **Bias toward adding:** the default is always more features, more safeguards and more complexity, never "this is fine as it is".
- **No provenance:** an output doesn't say whether a claim was verified (the agent ran it, read it or tested it) or just assumed from context, so you can't tell what you can rely on.
- **Partly checked, all presented:** the agent checks some findings and presents every one in the same voice, so you can't tell which were checked.
- **Line without a file:** the agent cites `:66` instead of `file.md:66`, so you can't open the line or tell which file it means.
- **Confident guess:** the agent states a claim from memory or assumption in the same voice as one it checked. Challenged, it admits it never checked.
- **False "checked":** asked to check again, the agent says it re-read or re-ran something and opened nothing. It answers from the conversation.
- **Predicted as found:** the agent reports a problem it only predicts as if it had seen it happen.
- **First idea taken:** the agent recommends the first option that works and weighs no alternative, so you can't tell whether a better one exists.
