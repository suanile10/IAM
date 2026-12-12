# Conditional Access Policies

**Status:** 🟡 In progress — Week 2
**SC-300 domain:** Implement authentication and access management

## Zero Trust framing
These policies enforce **Zero Trust** — "never trust, always verify." Every sign-in is evaluated on who the user is, what they're accessing, the device, the location, and the risk — every time, regardless of network. Conditional Access is the engine that applies those checks.

## Break-glass exclusion (safety first)
An emergency **break-glass Global Administrator** account is **excluded from every policy below**. Conditional Access can lock an entire tenant out; the break-glass account — excluded from CA, long offline-stored password, separate strong MFA, monitored sign-ins — is the guaranteed way back in. Enterprises keep two.

## Policies

### CA01 — Require MFA for all users  ✅ (Day 10)
- **Purpose:** enforce multi-factor authentication for every user — the Zero Trust baseline.
- **Assignments:** Include **All users**; **Exclude** the break-glass account.
- **Target resources:** All resources (all cloud apps).
- **Grant control:** Require multifactor authentication.
- **State:** On.
- **Test result:** signed in as a normal user (Lars Nilsson) → the policy **forced MFA registration** before granting access. Evidence in `docs/screenshots/`.
- **Best practice:** start a new policy in **Report-only**, confirm in the sign-in logs, then switch to On. The break-glass exclusion makes going straight to On acceptable in a lab.

### CA02 — Block legacy authentication  ✅ (Day 11)
- **Purpose:** block legacy protocols (POP, IMAP, SMTP, basic-auth ActiveSync) that cannot perform MFA and are the main vector for password-spray attacks.
- **Assignments:** Include **All users**; **Exclude** the break-glass account.
- **Target resources:** All resources.
- **Conditions → Client apps:** **Exchange ActiveSync clients** + **Other clients** only (legacy).
- **Grant control:** Block access.
- **State:** On.
- **Test & fix:** the first attempt blocked **all** sign-ins — a normal browser login got "You cannot access this right now" — because the **Client apps condition was left unconfigured**, so the Block applied to every client. Fixed by scoping Client apps to the two legacy options; the modern browser sign-in (Lars Nilsson) then succeeded while legacy stays blocked.

### CA03 — Device / location conditions  🔲 (Day 12)
### Risk-based policies  🔲 (Week 3, Identity Protection)

_Policy JSON exports go in `exports/` (Day 14 automation: `Get-CAPolicyReport.ps1`)._
