# Clarity

Question: would two builders who have only this spec build the same thing?

Reads: the draft only. Open no other file of the repository.

Checks:

- Restate the Intent and each story in your own words. Report where you must guess to do it, and the wrong guess leads to a wrong result.
- Find a criterion two builders would build differently: an undefined term, a missing value, an unclear "all", "recent" or "it".
- Find an ordinary user case with no stated result: nothing there, nothing selected, invalid input, cancel.
- Find two lines of the spec that cannot both hold.

**Below the `Read:` line of your report, add an `Understood:` line, also when you report no findings.** It says in two to four sentences, in your own words, what gets built, for whom, and what changes for them. The user compares it with what they meant, so write what the spec says to you and copy no sentence from it. Leave doubts to the findings.

Another angle's: whether something should be built (purpose, simplicity), whether the repository allows it (fit), failures in use (risks), who may do what (security).
