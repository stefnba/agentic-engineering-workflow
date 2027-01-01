# Architecture

Built from commit `1437d5f`, with uncommitted changes.

A set of agent skills, each one folder under `skills/` of Markdown and, in some, shell scripts, that an agent reads and follows inside another repository. The skills set up a repository's workflow facts, write its knowledge docs and READMEs, take a work item from spec through design, prototype, build and code review to the merge, reach the work items on GitHub, note new ideas there, recommend which one to start, set the rules for a code change, and save a session for a new one. A skill's Guardrails or steps name what it may write. A skill hands work to another skill by name, except that only the user starts `write-spec`, `review-spec`, `publish-spec`, `ship`, `add-backlog`, `interview-me` and `write-handover`.

## Parts

```mermaid
flowchart LR
  setup[setup-workflow] -.->|"names as next step"| describe[describe-project]
  describe -.->|"names as next step when AGENTS.md has no workflow block"| setup
  describe --> arch[write-architecture]
  describe -.->|"asks the user to start"| interview[interview-me]
  describe --> project[update-project]
  describe --> glossary[update-glossary]
  describe --> decision[record-decision]
  describe --> undecided[update-undecided]
  describe --> readme
  triage[triage-backlog] -.->|"names as next command"| writespec[write-spec]
  triage --> area
  writespec -.->|"names as next command"| reviewspec[review-spec]
  writespec -.->|"names as next command"| publishspec[publish-spec]
  writespec -->|"after the user's yes to a design"| writedesign[write-design]
  writespec --> reviewdesign[review-design]
  writedesign & reviewdesign -.->|"names as next command"| writespec
  publishspec -.->|"names when the design's review is missing or old"| reviewdesign
  writedesign -.->|"offers"| prototype
  writedesign --> area
  writedesign --> decision
  writedesign --> glossary
  reviewdesign --> decision
  reviewdesign --> glossary
  reviewspec -.->|"names as next command"| publishspec
  publishspec -.->|"names as next command"| implement[implement]
  implement -.->|"names as next command"| ship[ship]
  implement --> reviewcode[review-code]
  implement --> code
  implement --> arch
  implement --> area
  implement --> slicerule
  writespec & publishspec & ids & implement & reviewcode & ship & triage & add[add-backlog] --> track[track-work]
  describe -.->|"names as next command"| add
  track -->|"commands and status script"| issues
  track -.->|"reads the repository, types, priorities and labels"| facts
  writespec --> slicerule[slice-rule]
  writespec --> area
  writespec --> decision
  writespec --> undecided
  writespec --> glossary
  reviewspec -->|"slices angle"| slicerule
  reviewspec --> decision
  reviewspec --> undecided
  reviewspec --> glossary
  writespec -.->|"offers"| interview
  writespec & interview -.->|"offers"| prototype[prototype]
  ship -->|"runs the checks"| code
  implement & ship --> ids
  project --> undecided
  decision --> undecided
  decision & undecided & project -->|"ask for the next number"| ids
  describe & interview & arch & project & glossary & decision & undecided & research & readme --> area
  readme --> writing[writing]
  writespec --> draft[(spec draft, design, request and review files on the work branch)]
  reviewspec & writedesign & reviewdesign --> draft
  publishspec -->|"reads, then removes"| draft
  publishspec --> issues[(GitHub issue and tickets)]
  implement --> pulls[(branches and pull requests)]
  ship -->|"merges and removes"| pulls
  prototype --> trial[(prototype branch)]
  setup --> facts[(docs/workflow/ and docs/conventions/)]
  setup --> github[(GitHub labels)]
  arch --> knowledge[(knowledge docs in each area's docs folder)]
  project --> knowledge
  glossary --> knowledge
  decision --> knowledge
  undecided --> knowledge
  research[research] --> reports[(the area's research/ folder)]
  code[coding-principles] -.->|"asks for the rows whose checks to run"| area
  handover[write-handover] --> handovers[(.handovers/)]
  readme[write-readme] --> root[(root README and each app's README)]
  ids[check-record-ids] -->|"renumbers this branch's clashing records"| knowledge
  ids -.->|"reads the target branch and docs folders"| facts
  area[find-area] -.->|"reads the area rows"| facts
```

| Part | Owns | Backed by | Cite |
| --- | --- | --- | --- |
| `setup-workflow` | `docs/workflow/`, missing files in `docs/conventions/`, the workflow block in `AGENTS.md`, the import line in `CLAUDE.md`, the lines `/.worktrees/` and `**/research/.work/` in `.gitignore`, the tracker labels, the priorities it copies from old labels on a rerun, and the layout and area rows, on a rerun too; it commits its own files only after the user's yes | D-0004, D-0017 | `[skills/setup-workflow/SKILL.md:Guardrails]`, `[skills/setup-workflow/SKILL.md:3. Confirm with the user, then end your turn]`, `[skills/setup-workflow/SKILL.md:10. Commit after the review]` |
| `describe-project` | The order in which the knowledge docs of one area get written, and a subagent check of what was written; it writes no doc itself and only lists candidate work items | no record | `[skills/describe-project/SKILL.md:Guardrails]`, `[skills/describe-project/SKILL.md:5. Check with a subagent]` |
| `interview-me` | A summary that marks each point decided, assumed or open; it writes no file, and only the user starts it | D-0005 | `[skills/interview-me/SKILL.md:Guardrails]` |
| `add-backlog` | One work item per idea the user wants to keep, unless an open one already covers it; it writes no file, and only the user starts it | no record | `[skills/add-backlog/SKILL.md:1. Create the work items]` |
| `triage-backlog` | One recommended work item from the backlog, checked against the code; it writes no file and changes nothing on GitHub | no record | `[skills/triage-backlog/SKILL.md:Guardrails]`, `[skills/triage-backlog/SKILL.md:3. Check against the code]` |
| `write-spec` | The spec draft of a work item, its cut into slices and the request file beside it, on the work branch in its worktree; it creates and claims the work item | D-0002, D-0005 | `[skills/write-spec/SKILL.md:3. Open or resume the draft]`, `[skills/write-spec/SKILL.md:4. Settle what and why]` |
| `write-design` | `design.md` beside the spec draft: a work item's open choices about structure, names, API shape and shared screen patterns, each settled with the user and shown with an example; it answers a question that belongs to no work item in chat | no record | `[skills/write-design/SKILL.md:1. Find the work item]`, `[skills/write-design/SKILL.md:3. Settle the choices]` |
| `review-design` | `reviews/design.md` beside the draft, and the changes to the design from clear fixes and the user's rulings; one fresh subagent attacks the design, a fresh validator sorts its findings, and a fresh reviewer checks the fixes | no record | `[skills/review-design/SKILL.md:2. Attack and validate]`, `[skills/review-design/SKILL.md:3. Fix and take the rulings]`, `[skills/review-design/SKILL.md:4. Check the fixes]` |
| `review-spec` | One review file per angle, and the changes to the draft and its design from clear fixes and the user's rulings; one fresh subagent reviews per angle, a fresh validator sorts the findings, and a fresh reviewer checks the fixes | D-0005 | `[skills/review-spec/SKILL.md:4. Run the reviewers]`, `[skills/review-spec/SKILL.md:5. Sort and write]`, `[skills/review-spec/SKILL.md:6. Take the rulings and fix]` |
| `publish-spec` | The published spec: the work item's title and body, its tickets, the design as an artifact on its issue, the comment on rejected findings, the fold of the draft commits, the push of the work branch and the removal of the draft | D-0005 | `[skills/publish-spec/SKILL.md:Guardrails]`, `[skills/publish-spec/SKILL.md:3. Publish the design]`, `[skills/publish-spec/SKILL.md:6. Write the title and body]`, `[skills/publish-spec/SKILL.md:7. Fold and push]` |
| `prototype` | A throwaway answer to one question, on a branch and worktree of its own that is never merged, and the pick in words for the spec or the design | no record | `[skills/prototype/SKILL.md:Guardrails]`, `[skills/prototype/SKILL.md:5. Keep the pick]` |
| `implement` | One pull request taken to ready for review: its branch, tests, code and review rounds, the user's change requests, and a change to the spec or the design that the user agreed to | D-0002 | `[skills/implement/SKILL.md:Guardrails]`, `[skills/implement/SKILL.md:5. Review]`, `[skills/implement/SKILL.md:When the spec is wrong or a slice does not fit]` |
| `review-code` | A report of clear problems, of points for the user to decide and of the findings dropped with their reasons; one fresh subagent reviews per angle and a fresh validator sorts the findings, and in later rounds one fresh subagent checks only the fixes; it changes no code | no record | `[skills/review-code/SKILL.md:Guardrails]`, `[skills/review-code/SKILL.md:2. Start the reviewers]`, `[skills/review-code/SKILL.md:3. Validate the findings]`, `[skills/review-code/SKILL.md:Check the fixes]` |
| `ship` | The merge of the one pull request the user named, after the checks and CI, the close of its issue, the cleanup of its branch and worktree, and the final pull request of several slices | D-0002, D-0019 | `[skills/ship/SKILL.md:Guardrails]`, `[skills/ship/SKILL.md:4. Merge]`, `[skills/ship/SKILL.md:7. Finish the work item]` |
| `slice-rule` | The rule for cutting work into slices; it writes no file | D-0005 | `[skills/slice-rule/SKILL.md:The slice rule]` |
| `track-work` | The `gh` commands that create, list, read, claim, change and close work items and tickets, how a work item is dropped, the rules for when a work item may be created and how it is classified, the steps that create one after a check for an existing one, the read-only script that works out the status of one or of every open one, the script that sets GitHub's own status from it, and the script that sets a work item's priority; it writes no file | D-0001, D-0004 | `[skills/track-work/SKILL.md:Commands]`, `[skills/track-work/references/create.md]`, `[skills/track-work/SKILL.md:Classification]`, `[skills/track-work/SKILL.md:Drop a work item]`, `[skills/track-work/scripts/status.sh:filter]`, `[skills/track-work/scripts/sync-status.sh:want]`, `[skills/track-work/scripts/set-priority.sh:field]` |
| `update-project` | `PROJECT.md` in the area's docs folder, and in another app's for a point the user says binds that app too; no root `PROJECT.md` while another row names a docs folder of its own | D-0019, for use case numbers | `[skills/update-project/SKILL.md:Guardrails]`, `[skills/update-project/SKILL.md:2. Write the lines]` |
| `write-architecture` | `ARCHITECTURE.md` in the area's docs folder, a shared package's own in `<package>/docs/`, and the candidate decisions and terms it finds in code | D-0017, for a package's own file | `[skills/write-architecture/SKILL.md:Guardrails]`, `[skills/write-architecture/SKILL.md:1. Check there is code to describe]` |
| `update-glossary` | `GLOSSARY.md` in the area's docs folder, the root one for a term of a row that names the root `docs/` or once two apps share a term, and an entry in another app's glossary that a change makes wrong, after the user confirms it | no record | `[skills/update-glossary/SKILL.md:Guardrails]`, `[skills/update-glossary/SKILL.md:2. Write the entries]` |
| `record-decision` | The decision records in the area's `decisions/` folder, and the bar a decision must pass to get one | D-0019, for record numbers | `[skills/record-decision/SKILL.md:Guardrails]` |
| `update-undecided` | `UNDECIDED.md` in the area's docs folder; the skill is marked experimental | D-0019, for question and assumption numbers | `[skills/update-undecided/SKILL.md:Guardrails]` |
| `research` | The reports in the area's `research/` folder, or the root one on the user's word | no record | `[skills/research/SKILL.md:Guardrails]` |
| `write-readme` | The root README and the README of each app, and the root README's line naming each app; it stops on a shared package | no record | `[skills/write-readme/SKILL.md:Guardrails]` |
| `writing` | The rules for Markdown that steers or explains; it writes no file itself | no record | `[skills/writing/SKILL.md:Writing]` |
| `check-record-ids` | The check that no decision, use case, question or assumption ID was taken on two branches, the renumbering of this branch's clashing records and their citations, and the next free ID for each new record, which the writing skills ask it for | D-0019 | `[skills/check-record-ids/SKILL.md:Guardrails]`, `[skills/check-record-ids/SKILL.md:Next ID]`, `[skills/check-record-ids/scripts/check-record-ids.sh:ids]`, `[skills/check-record-ids/scripts/next-id.sh]` |
| `find-area` | The lookup of the area a piece of work belongs to and of that area's docs folder, the rows whose checks a code change runs, each row's own architecture file when it exists, and the stop when a file the work touches sits in a manifest folder that has no row; it writes no file | D-0017 | `[skills/find-area/SKILL.md:Guardrails]`, `[skills/find-area/SKILL.md:2. Pick the area]` |
| `coding-principles` | The rules for a code change and for the report of what was verified: run the area's checks before the first edit and the whole Used by chain before a pull request is marked ready for review, and update the Used by and Setup cells when an import between areas changes; it writes no file of its own | no record | `[skills/coding-principles/SKILL.md:How these rules apply]`, `[skills/coding-principles/SKILL.md:Areas]` |
| `write-handover` | A file in `.handovers/` that lets a new session continue the work, with what was seen kept apart from this session's conclusions; it runs only when the user starts it | no record | `[skills/write-handover/SKILL.md:Guardrails]`, `[skills/write-handover/SKILL.md:2. Save what only this conversation holds]` |

In this repository, `.agents/skills/<name>` links to `skills/<name>` for each folder with a `SKILL.md`, and the `.claude/skills` symlink points to `.agents/skills`, so both harnesses load the same folder. `[AGENTS.md:Guardrails]`

This repository also runs the workflow on itself. `docs/workflow/` and `docs/conventions/` hold its own facts, its one area checks with `uvx rumdl check .`, and the block at the end of `AGENTS.md` is a copy of `skills/setup-workflow/templates/agents-block.md` that the command under Docs compares with the template. `[AGENTS.md:Docs]`, `[docs/workflow/areas.md:Areas]`

## How a request flows

The example is the first description of a repository that already has code.

1. `setup-workflow` ends its report by naming `describe-project` as the next step when `docs/PROJECT.md` is missing. `[skills/setup-workflow/SKILL.md:9. Report]`
2. `describe-project` reads the docs that exist and checks whether the repository has code. `[skills/describe-project/SKILL.md:1. Read what exists]`
3. Because there is code, it runs `write-architecture`, which writes `ARCHITECTURE.md` in the area's docs folder and returns candidate decisions and terms. `[skills/describe-project/SKILL.md:2. Gather candidates]`
4. It lists the candidates and topics and asks the user to type the `interview-me` command. That skill asks in rounds and ends in a summary the user confirms. `[skills/describe-project/SKILL.md:3. Have the user start the interview]`
5. It hands the confirmed points to `update-project`, `update-glossary` and `record-decision`, the open points to `update-undecided`, and the written files to `write-readme`. `[skills/describe-project/SKILL.md:4. Write the docs]`
6. A subagent reads only the written files and restates them, and each gap goes back to the skill that writes the file. `[skills/describe-project/SKILL.md:5. Check with a subagent]`

## Data and external systems

The skills store what they write in files in the repository they run in, except the published spec, its design and its tickets, which are on GitHub. The table lists each artifact.

| Artifact | Holds | Written by | Read by | Cite |
| --- | --- | --- | --- | --- |
| `docs/workflow/git.md`, `areas.md`, `tracker.md`, `models.md` | The facts workflow skills read: branches and merge methods, the tracker's repository, types, priorities and labels, models, and in `areas.md` the Layout line, each area's checks, Setup, Used by and docs folder | `setup-workflow`; `coding-principles`, for the Used by and Setup cells | every knowledge-doc skill and `find-area`, for the area's docs folder; `check-record-ids`, for the target branch and every docs folder; `track-work`, for `tracker.md` and the branch names; `describe-project`, for whether `tracker.md` exists and its label for a needed decision; the loop skills, for branch names, merge method, Setup cells and review models; `write-handover`, for the target branch; any agent, before the work each covers, through the workflow block | `[skills/setup-workflow/SKILL.md:4. Write docs/workflow/]`, `[skills/check-record-ids/scripts/check-record-ids.sh:dirmap]`, `[skills/setup-workflow/templates/agents-block.md:Workflow]` |
| `spec.md`, `request.md`, `reviews/<angle>.md`, `design.md` and `reviews/design.md` when the work has a design, and, during a review round, `reports/<angle>.md` under `.work/`, in the branch and worktree that `docs/workflow/git.md` names | The spec draft, what was asked word for word with the agent's notes from the interview, each angle's findings with the user's rulings, the design, and the findings on it with the user's rulings | `write-spec`; `review-spec`, for the rounds and the changes to the draft and the design; `write-design`; `review-design`; `prototype`, for the pick | `write-spec`, on a resume; `write-design`; `review-design`; `review-spec`; `publish-spec` | `[skills/write-spec/SKILL.md:3. Open or resume the draft]`, `[skills/review-spec/SKILL.md:Path conventions]`, `[skills/review-spec/SKILL.md:5. Sort and write]`, `[skills/write-design/SKILL.md:Path conventions]`, `[skills/review-design/SKILL.md:2. Attack and validate]` |
| The work item's title, body and comments, the artifact `Design - <title>` on its issue when the work has a design, and one ticket per slice when there is more than one, in GitHub | The request, then the published spec ending in its Review section, with a Design section that links the design; rejected findings and what changed in the spec or the design as comments; the design in the artifact | `add-backlog` and `write-spec`, for a new work item; `publish-spec`; `implement`, for a changed spec or design | `write-spec`, `implement`, `review-code`; `check-record-ids`, for citations of a renumbered ID, which it changes after the user's yes | `[skills/publish-spec/SKILL.md:4. Create the tickets]`, `[skills/publish-spec/SKILL.md:6. Write the title and body]`, `[skills/review-code/SKILL.md:1. Gather the input]`, `[skills/check-record-ids/SKILL.md:3. Renumber each clashing record]` |
| Work, slice and prototype branches, and pull requests | The build, and apart from it each prototype | `write-spec`, `publish-spec`, `prototype`, `implement`, `ship` | `review-code`, `ship`, the status script | `[skills/implement/SKILL.md:4. Build]`, `[skills/prototype/SKILL.md:2. Make the branch and worktree]`, `[skills/ship/SKILL.md:6. Clean up]` |
| `docs/conventions/git.md`, `naming.md` | The repository's own git and naming rules | `setup-workflow`, only when missing | the loop skills and `setup-workflow`, for `git.md`; any agent, through the workflow block in `AGENTS.md` | `[skills/setup-workflow/SKILL.md:5. Seed docs/conventions/]` |
| The workflow block in `AGENTS.md`, the import line in `CLAUDE.md` | Which file to read before which kind of work, and how settled each project doc is | `setup-workflow` | the harness | `[skills/setup-workflow/SKILL.md:6. Point the instruction files to them]`, `[skills/setup-workflow/templates/agents-block.md:Project docs]` |
| `PROJECT.md` in the area's docs folder | What the project is, its users, use cases, constraints and non-goals | `update-project` | `describe-project`, `interview-me`, `write-spec`, `triage-backlog`, any agent, through the workflow block in `AGENTS.md` | `[skills/update-project/SKILL.md:Guardrails]`, `[skills/setup-workflow/templates/agents-block.md:Project docs]`, `[skills/triage-backlog/SKILL.md:2. Order the items]` |
| `ARCHITECTURE.md` in the area's docs folder, or a shared package's own in `<package>/docs/` | The current shape of the system, each claim with a cite | `write-architecture` | `interview-me`, `write-spec`, the fit angle of `review-spec`, any agent, through the workflow block in `AGENTS.md` | `[skills/write-architecture/SKILL.md:Guardrails]`, `[skills/setup-workflow/templates/agents-block.md:Project docs]` |
| `GLOSSARY.md` in the area's docs folder | One meaning per domain term | `update-glossary` | `interview-me`, `write-architecture`, `write-spec`, the fit angle of `review-spec`, any agent, through the workflow block in `AGENTS.md` | `[skills/update-glossary/SKILL.md:Guardrails]`, `[skills/setup-workflow/templates/agents-block.md:Project docs]` |
| `decisions/NNNN-slug.md` in the area's docs folder | One decision that passed the bar, with its status | `record-decision` | `interview-me`, `write-architecture`, `write-spec`, the fit angle of `review-spec`, any agent, through the workflow block in `AGENTS.md` | `[skills/record-decision/SKILL.md:3. Write the record]`, `[skills/setup-workflow/templates/agents-block.md:Project docs]` |
| `UNDECIDED.md` in the area's docs folder | Each open question and each working assumption, and nothing settled | `update-undecided` | `describe-project`, `interview-me`, `write-spec`, the other knowledge-doc skills before they write, any agent, through the workflow block in `AGENTS.md` | `[skills/update-undecided/SKILL.md:Guardrails]`, `[skills/setup-workflow/templates/agents-block.md:Project docs]` |
| `research/NNNN-slug.md` in the area's docs folder, or the root `docs/research/` | The sourced answer to one question about outside facts | `research` | `research`, before a new report; the other knowledge-doc skills, by title, before they write; any agent, through the workflow block in `AGENTS.md` | `[skills/research/SKILL.md:1. Look for an existing report]`, `[skills/setup-workflow/templates/agents-block.md:Project docs]` |
| The root README, and the README in each app's folder | What the repository or the app is, how to run it and where to go next | `write-readme` | `describe-project` | `[skills/write-readme/SKILL.md:Guardrails]` |
| `.handovers/<YYYYMMDD-HHMM>-<slug>.md` at the repository root | One session's goal, the user's decisions, the measured state of the repository, observations and, in full mode, the session's reading and next step | `write-handover` | the new session the user points at it; no skill | `[skills/write-handover/SKILL.md:2. Save what only this conversation holds]`, `[skills/write-handover/SKILL.md:5. Report]` |

GitHub is the one outside system. `setup-workflow` reads the repository, its issue types, Priority field, merge methods and branch protection through `gh`, creates the tracker labels, and on a rerun copies old priority labels into the Priority field. `[skills/setup-workflow/SKILL.md:2. Read the repository]`, `[skills/setup-workflow/SKILL.md:7. Create the tracker labels]`

The other skills reach work items with the commands of `track-work`. `publish-spec` pushes the work branch, `implement` opens a draft pull request and marks it ready, and `ship` merges it, closes the issue and removes the branch on GitHub too. `add-backlog` and `write-spec` create work items; `describe-project` only lists candidates for the user to add with `add-backlog`. `[skills/publish-spec/SKILL.md:7. Fold and push]`, `[skills/implement/SKILL.md:6. Hand over]`, `[skills/ship/SKILL.md:5. Close the issue]`, `[skills/describe-project/SKILL.md:6. Report]`

## Shared code

- What a file says about the build: the spec holds what a user or a caller observes, the design holds structure, and neither repeats the other. `implement` and `review-code` find the design through the `## Design` section of the work item or the ticket. On a conflict, they follow the spec on behaviour and the design on structure. `[skills/publish-spec/SKILL.md:3. Publish the design]`, `[skills/implement/SKILL.md:3. Read]`, `[skills/review-code/references/reviewer.md:Spec]`
- Trials: `write-design` and the subagents of `review-design` run a claim about a tool or the repository's setup in a throwaway worktree outside the repository, and remove it afterwards. `[skills/write-design/SKILL.md:3. Settle the choices]`, `[skills/review-design/references/trial.md]`
- Questions to the user: `interview-me` owns the rounds and the summary. `describe-project` asks the user to start it, and `write-spec` offers it for a big or vague idea. `[skills/describe-project/SKILL.md:3. Have the user start the interview]`, `[skills/write-spec/SKILL.md:4. Settle what and why]`
- Slicing: `slice-rule` owns the rule; `write-spec`, `implement` for a new cut and the slices angle of `review-spec` run it. `[skills/write-spec/SKILL.md:5. Slice]`, `[skills/implement/SKILL.md:When the spec is wrong or a slice does not fit]`, `[skills/review-spec/references/angles/slices.md]`
- The tracker: `track-work` owns the commands and the status. `status.sh` takes the repository from `tracker.md` and the names of the work branch and the slice branch from `git.md`, matches open pull requests to work items and tickets by them, and stores no status. `sync-status.sh` runs it and sets GitHub's own status from the result, which no skill reads. `write-spec`, `publish-spec`, `implement`, `review-code`, `ship`, `check-record-ids`, `add-backlog` and `triage-backlog` run the skill. `[skills/track-work/SKILL.md:Status]`, `[skills/track-work/scripts/status.sh:filter]`, `[skills/write-spec/SKILL.md:1. Open and claim the work item]`, `[skills/publish-spec/SKILL.md:1. Check the draft]`, `[skills/triage-backlog/SKILL.md:1. Read the backlog]`
- The bar for a decision record: `record-decision` owns it, and `interview-me` only tags candidates. `[skills/interview-me/SKILL.md:4. Hand back the summary]`
- The area: `find-area` owns the lookup. It stops first when a file the work touches sits in a manifest folder with no row. Then it takes the area the caller named, else the one docs folder every row names, else the innermost row holding the files, and it asks the user when the work touches no file or rows with different docs folders. `coding-principles` asks it for the rows whose checks to run before the first edit of a code change, and again when the change added a manifest; it then gives every changed file's row and asks nothing. Every skill that reads or writes a knowledge doc runs `find-area`, passes it the area its caller named, and reads the root set beside the area's folder; the fit reviewer of `review-spec` instead looks in the repository. A skill that writes such a doc writes to the area's folder, and to the root `docs/` only when the area's row names it or the user says the point binds more than one app; `update-project` instead writes the point into each app's `PROJECT.md` it binds. `[skills/find-area/SKILL.md:2. Pick the area]`, `[skills/record-decision/SKILL.md:1. Test the decision against the bar]`, `[skills/coding-principles/SKILL.md:Areas]`
- Record numbers: `record-decision`, `update-undecided` and `update-project` each ask `check-record-ids` for the next number, in the docs folder it writes to, which `next-id.sh` prints: one above the highest that folder has held in the git history of the branch and of the target branch fetched from `origin`, or in the files as they stand. The area part of the ID comes from `areas.md`, example IDs in shipped templates do not count, and the script prints a `STOP:` line on a shallow clone or a failed fetch. Two branches can still take one number, and `check-record-ids` finds it by comparing this branch's working tree with what the target branch added since the two split. `[skills/record-decision/SKILL.md:2. Number the record]`, `[skills/update-undecided/SKILL.md:2. Write the lines]`, `[skills/update-project/SKILL.md:2. Write the lines]`, `[skills/check-record-ids/SKILL.md:Next ID]`, `[skills/check-record-ids/scripts/next-id.sh]`, `[skills/check-record-ids/scripts/check-record-ids.sh:ids]`
- Templates and references: each skill keeps its own in its folder, and paths to them are relative to that folder. A path in a subagent's brief is absolute. `[skills/setup-workflow/SKILL.md:Path conventions]`, `[skills/research/SKILL.md:Path conventions]`
- Review before commit: `describe-project`, `update-project`, `update-glossary`, `record-decision`, `update-undecided` and `write-architecture` leave every change uncommitted, and the skills that write a docs file write no secret or private data. `implement` commits what `write-architecture` changes during a build. On a work branch, `write-spec`, `write-design`, `review-design` and `review-spec` commit what the record skills write, apart from the draft, and `publish-spec` folds the draft commits so that at most one commit of project docs remains. `[skills/write-spec/SKILL.md:4. Settle what and why]`, `[skills/publish-spec/SKILL.md:7. Fold and push]`, `[skills/update-project/SKILL.md:Guardrails]`, `[skills/research/SKILL.md:Guardrails]`
