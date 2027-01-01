# Failures behind write-spec

- **The body of a new work item has a line for context added by the agent.** In another repository, the body held only two replies copied from a chat, such as "this we should show", so nobody could tell from the issue what it was about. Reported by the owner on 2027-01-01.
- **`write-spec` saves the interview summary and its reasons, then recommends a new session, and again before the review.** In another repository, one session ran the interview, the spec and its review. It held 164,000 tokens after the interview and was compacted at 268,000 during the review. Reported by the owner and measured in the transcript on 2027-01-01.
- **An answer of no that gets no line in the draft goes into `request.md`.** In the same run, the user said that one browser address needs no decision record. No file held that answer, and a reviewer proposed the record again. Seen in the transcript on 2027-01-01.
