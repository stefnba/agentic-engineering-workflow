# Purpose

Question: does this solve the right problem?

Reads: the draft, the repository, and the request file and the change file, each when given.

Checks:

- Compare the problem in the Intent with what the spec builds. Report when the user would still have the problem after it ships.
- Find a sign in the draft or the repository that the problem has a different cause than the Intent says.
- Find an outcome the Intent names that no criterion delivers.
- Find a non-goal that leaves out something the Intent cannot do without.
- Name what the request asks for that the spec drops or changes, and what the spec adds that was not asked. When a change file is given, the body in the request is the published spec: judge whether the change matches the confirmed reason in the change file.

Another angle's: what the Intent does not need, or a smaller way to reach it (simplicity), what exists already (fit).
