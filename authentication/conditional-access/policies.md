# Conditional Access Policies

**Status:** 🟢 Core set complete + strict pilot (Week 2)
**SC-300 domain:** Implement authentication and access management

## Zero Trust framing
These policies enforce **Zero Trust** — "never trust, always verify." Every sign-in is evaluated on who the user is, what they're accessing, the device, the location, and the risk — every time, regardless of network.

## Break-glass exclusion (safety first)
An emergency **break-glass Global Administrator** account is **excluded from every policy below** — the guaranteed way back in if a policy locks the tenant out. Enterprises keep two.

## Policies

### CA01 — Require MFA for all users  ✅ (Day 10)
- All users (exclude break-glass), All resources, Grant: Require MFA. **On.**
- Tested: a normal user (Lars) forced through MFA registration. Evidence in `docs/screenshots/`.

### CA02 — Block legacy authentication  ✅ (Day 11)
- All users (exclude break-glass), Conditions → Client apps: Exchange ActiveSync + Other clients, Grant: Block access. **On.**
- Fix: first attempt blocked all clients (Client apps unconfigured); scoped to legacy only. (See `docs/LESSONS-LEARNED.md`.)

### CA03 — Block access from outside allowed countries  ✅ (Day 12)
- All users (exclude break-glass), Conditions → Locations: Include Any location / Exclude named location **Allowed countries (Sweden)**, Grant: Block access. **On.**
- The include/exclude *direction* is the whole logic. (See `docs/LESSONS-LEARNED.md`.)

### CA04 — Require phishing-resistant MFA for admins  🟣 Report-only (Day 13)
- **Purpose:** require admins to use **phishing-resistant MFA** (FIDO2/passkey, Windows Hello, certificate-based) — the strongest MFA — not just any second factor.
- **Assignments:** Include directory role **Global Administrator** (+ User Administrator); Exclude break-glass.
- **Target resources:** All resources.
- **Grant:** Require authentication strength → **Phishing-resistant MFA**.
- **State:** **Report-only** — it *evaluates and logs* what would happen without enforcing, because admins don't have passkeys registered yet. Flip to On once they do. This is the safe rollout pattern for a strict control.

#### Device conditions — documented, not enforced (needs Intune / MDM)
- Grant → Require compliant / hybrid-joined device; Conditions → Device platforms / Filter for devices. Next step once devices are enrolled.

## Authentication strengths & passwordless
- **Passwordless** sign-in (Authenticator passwordless, FIDO2/passkey, Windows Hello) removes the password as an attack surface entirely.
- **Authentication strengths** let a CA policy demand a specific MFA grade: **MFA** (any combination), **Passwordless MFA**, or **Phishing-resistant MFA** (strongest, can't be phished or relayed). CA04 uses the strongest, for admins.

## Risk-based policies  🔲 (Week 3, Identity Protection)

_Policy JSON exports go in `exports/` (Day 14 automation: `Get-CAPolicyReport.ps1`)._
