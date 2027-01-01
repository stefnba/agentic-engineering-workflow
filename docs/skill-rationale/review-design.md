# Failures behind review-design

- **The reviewer tries outside-tool claims and seams by running code, along the path real use takes.** In another repository, fresh agents that ran code against a design draft found a login that returns 403 through the dev proxy. The test runner did not show it. Seen on 2027-01-01.
- **The validator tries to disprove the proposed change, not only the finding.** In the same review, one fix the agents proposed was wrong. Seen on 2027-01-01.
- **The reviewer asks for a simpler option, and the validator keeps the smallest change that works.** In the same review, two of four recommendations were cut back, but only after the user asked for simpler solutions. Seen on 2027-01-01.
