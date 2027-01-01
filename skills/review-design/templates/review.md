<!-- Delete these comments as you fill.
Status: "pending" until every finding is ruled on and the fixes are checked, then "reviewed, 1 round" (or "2 rounds"), with ", fixes unchecked" at the end when no reviewer read the last fixes.
Design after fixes: the git hash-object of design.md once the last round's fixes were in, and "none" until then.
Rounds go below these lines, newest first. Each round numbers its findings from 1, blockers first. Write "No findings." when none is kept.
Evidence: "checked" with a file and line, or a command and its output; or "predicted" with each step to the failure.
Change: the smallest change that works. When only the user can choose, each option and the recommended one.
Ruling: "clear" for a fix that needs no answer from the user, then "fixed without asking"; "pending" for one the user rules on, then "fixed", "fixed, <the option the user chose>", "rejected, <the user's reason>" or "withdrawn, <the fact>".
A finding from the check of the fixes ends its heading with "(fix check 1)" or "(fix check 2)".
Dropped: one line per dropped finding with its reason. Leave the line and its list out when nothing was dropped.

Example round, with invented content:

## Round 1

### 1. Blocker: login fails through the dev proxy

- **What goes wrong:** a user logs in on the dev server, and the request is refused with 403
- **Design:** D2, "the proxy forwards /api to the server"
- **Evidence:** checked, `curl` through the running proxy printed 403; the same call in the test runner printed 200
- **Change:** the server trusts the dev server's origin; the same call then printed 200
- **Ruling:** clear

### 2. Concern: the export registry serves no planned feature

- **What goes wrong:** every new export is registered by hand, and nothing reads the registry
- **Design:** D3, "each export is added to the registry"
- **Evidence:** checked, neither the stories nor `PROJECT.md` names a list of exports
- **Change:** remove D3
- **Ruling:** pending

Dropped:

- The folder name could be shorter: nit -->

# Design

Status: {{STATUS}}
Design after fixes: {{HASH_OR_NONE}}

## Round {{N}}

{{FINDINGS_OR_NO_FINDINGS}}
