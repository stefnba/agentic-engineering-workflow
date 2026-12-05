---
name: weigh-options
description: Use before a reply recommends one of two or more options, when the user asks "what do you recommend", "which is better", "should we do X or Y" or "what are the options", or when a reply leaves the user a choice to make. Also use when the user says a recommendation was overwhelming or hard to compare.
---

# Weigh options

Lay out each decision so the user can compare its options at a glance and pick one.

## The layout

**Open with one line on what the decisions share**, such as the failure they all guard against. Leave it out for a single decision.

**Give each decision these parts, in order:**

1. A bold numbered heading that names the decision, so the user can refer to it by number.
2. A bold `Why it matters:` line: what fails, or who is misled, while the decision stays open.
3. A table with the columns Option and Verdict. Letter the options A, B and C. The recommended option's verdict is `Recommended`; every other verdict is the reason it loses.
4. Bullets: first why the recommended option beats the runner-up, then any limit of it or condition it needs.

## The options

**List at most three options.** Drop the weakest when there are more.

**Count leaving things as they are as an option**, and list it when it is a real contender.

**Recommend exactly one option.** When the choice rests on a fact only the user knows, say which fact, and recommend for the likelier case.

## Example

```markdown
**1. Where the retry limit lives**

**Why it matters:** two services read the limit, and a copy in each drifts after the next change.

| Option | Verdict |
| --- | --- |
| A. One entry in the shared config file | Recommended |
| B. A constant in each service | Drifts on the first change to one of them |
| C. Leave it hard-coded in the client | The server cannot enforce a limit it never sees |

- A beats B because one edit changes both services.
- A needs the config file loaded before the first request; the client does that today.
```
