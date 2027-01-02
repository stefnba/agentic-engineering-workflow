# Failures behind write-design

- **A question about architecture is answered as a design question, and without a work item in chat.** In another repository, an agent asked about app architecture offered a feature spec, then a decision record. The user refused both. Seen in the transcript on 2027-01-01.
- **A claim about an outside tool is tried the way the user will run it, not only under a test runner.** In the same repository, a login returned 403 through the dev proxy, and the test runner did not show it. Fresh agents found it in the design draft by running code. Seen in the transcript on 2027-01-01.
- **The smallest option is always among the choices, and a larger one needs a named failure.** In the same run, two of four recommendations were cut back after the user asked for simpler solutions. Seen in the transcript on 2027-01-01.
- **Subagents run the trials and read the research reports.** In the same repository, the main session did both. It held 225,000 tokens with most choices still open. The trials had added 37,000, and the reports about 35,000. Reported by the owner and measured in the transcript on 2027-01-02.
- **A trial deletes only what it made, by its exact path.** In the same run, the cleanup deleted every file that matched `/tmp/trial-*`, whoever had made it. Seen in the transcript on 2027-01-02.
