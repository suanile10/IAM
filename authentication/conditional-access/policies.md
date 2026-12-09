# Conditional Access Policies

**Status:** 🟡 In progress — Week 2
**SC-300 domain:** Implement authentication and access management

## Zero Trust framing
These policies enforce **Zero Trust** — "never trust, always verify." Every sign-in is evaluated on who the user is, what they're accessing, the device, the location, and the risk — every time, regardless of network. Conditional Access is the engine that applies those checks.

## Break-glass exclusion (safety first)
An emergency **break-glass Global Administrator** account exists and is **excluded from every policy below**. Conditional Access can lock an entire tenant out (for example "require MFA for all admins" combined with a broken MFA method); the break-glass account — excluded from CA, long offline-stored password, a separate strong MFA method, and monitored sign-ins — is the guaranteed way back in. Enterprises keep two such accounts.

## Policies (built this week)
Each entry will record: purpose, assignments, conditions, grant controls, test result, and a JSON export in `exports/`.

- **Day 10** — Require MFA for admin / portal access (break-glass excluded)
- **Day 11** — Block legacy authentication
- **Day 12** — Device / location conditions (named locations)
- **Week 3** — Risk-based policies (Identity Protection)

_To be filled in as each policy is built and tested._
