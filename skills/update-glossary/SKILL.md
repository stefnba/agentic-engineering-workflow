---
name: update-glossary
description: Use when the user defines a domain term, says "add this to the glossary" or "what do we call this", when one word is used in two senses or two words for one thing, or when another skill hands over terms to record. Also use when a term in a `GLOSSARY.md` no longer matches how the code or the user uses it.
---

# Update the glossary

`GLOSSARY.md` in the docs folder in your area's row of `docs/workflow/areas.md` gives each domain term one meaning, as the user confirmed it. Below, "the glossary" is that file and "the area's docs folder" is that folder.

## Path conventions

- `templates/` paths are relative to this skill's folder, the folder holding this file.
- `docs/` paths, and every path in `docs/workflow/areas.md`, start at the repository root, `git rev-parse --show-toplevel`, not the current directory.

## Guardrails

**Write the area's `GLOSSARY.md`, and the root `docs/GLOSSARY.md` or another app's glossary only where "Write the entries" allows it.**

**Write an entry only as the user confirmed it, Avoid list included.** A name in the code shows that a term exists, not what it means, and readers follow an Avoid list as a rule.

**Write no secret and no private data, such as a token or a customer's email address: everything in a docs folder must be safe to publish.**

**Leave every change uncommitted.** The user reviews the diff first.

## Process

### 1. Compare each term with the glossary

**Run the `find-area` skill, and pass it the area the caller named in its hand-off when it named one.** It gives the area and its docs folder, or stops the work.

**Read the area's glossary, and the root `docs/GLOSSARY.md` when it exists beside it, and sort each term you were given.** A term in either counts as in the glossary. Read both on every run of this skill, also when an earlier turn of the session read them: a compacted session keeps their names, not their entries. When the change spans several apps, also read the glossary of each.

**Also read the heading of each record in the area's and the root `decisions/`, the title of each report in both `research/` folders, and the area's and the root `UNDECIDED.md` when they exist.** A record may already settle a name, an open question may hold a term's meaning as not yet decided, and a report may already define a term from outside the project.

**Sort each term as one of these:**

- **General:** a general programming concept, such as a timeout or a retry. Skip it, even when the code uses it often.
- **New:** not in the glossary.
- **Same:** in the glossary with the same meaning. Skip it.
- **Conflict:** in the glossary with another meaning, or a second word for a term already there, including a rename and a word in an Avoid list.

**Ask the user to settle each conflict and each new term without a confirmed entry**, one numbered question per term, with the exact entry line you would write, in the shape "Write the entries" gives and with every term that has its own entry in the target glossary bolded. Terms from a confirmed interview summary need no second yes.

**For two words that name one thing, ask which word to keep.** The other word goes in the kept entry's Avoid list.

**For a rename, edit the existing entry in place.** The new word takes the entry and the old word goes to its Avoid list, so the glossary never holds two entries for one thing.

**For one word with two senses, ask which sense keeps the word and what the other sense is called.**

Done when every new or conflicting term has a confirmed entry, or the user dropped it.

### 2. Write the entries

**Write to the area's docs folder by default.** A row that names the root `docs/` writes to the root. When the area's folder is not the root, write to the root glossary only when the user says two or more apps share the term, and name those apps in the entry's definition, such as "Used by rca and invoicing." A term only one app uses stays in that app's glossary. When a write to the root `docs/` is refused, write nothing elsewhere: tell the user, and suggest starting the session at the repository root.

**When another row names a docs folder of its own, start the root `docs/GLOSSARY.md` only for a term of a row that names the root `docs/`, or once two apps share a term.** Until then the root has none. When every row names the root `docs/`, the root glossary is the area's own.

**When the change makes an entry in another app's glossary wrong, propose an edit of that entry too, and write it only after the user confirms it.** This covers a change across several apps, such as a rename in two apps, and a new root entry for a term an app's glossary already defines. For such an app entry, ask whether to delete it, because the root now holds the meaning, or to keep the app's meaning under another word, because a term in either glossary counts. Edit no glossary of an app the change does not touch.

**Show the final line of every entry you would change, in each glossary, for each option you offer, and write no line that differs from the one shown, bolding included.** A general yes, such as "go ahead as you propose", covers only the text you showed, and only when you showed one version of it: when you offered options, ask which one before you write.

**When a read of the glossary's exact path fails, start it from `templates/GLOSSARY.md`, and delete its comments.**

**Write each entry in this shape, keeping the list in alphabetical order:**

```markdown
**Invoice**: the monthly bill for one customer. Not a **Receipt**, which confirms a single payment. Avoid: bill, statement.
```

**Keep each entry on one line, with the definition in one sentence.** A search for any word in the entry then returns the term with it.

**Say what the term means, never how the project handles it.** Steps, rules and who does what belong in the doc or skill that owns them: an entry that repeats them turns wrong when the process changes.

**Name the term it is confused with, when there is one.** That sentence stops the next reader from mixing up two different things.

**List the other words for the same thing after "Avoid:", when there are any.** Readers use the term in their place.

**Edit a conflicting entry in place.** Git keeps its history.

Done when each confirmed term has exactly one entry.

### 3. Report

**List each term as added, changed or skipped, with the reason for a skip, and each word moved to an Avoid list.**

Done when the caller or the user has the list.
