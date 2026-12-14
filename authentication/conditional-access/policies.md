# Conditional Access Policies

**Status:** 🟢 Core set complete (Week 2)
**SC-300 domain:** Implement authentication and access management

## Zero Trust framing
These policies enforce **Zero Trust** — "never trust, always verify." Every sign-in is evaluated on who the user is, what they're accessing, the device, the location, and the risk — every time, regardless of network. Conditional Access is the engine that applies those checks.

## Break-glass exclusion (safety first)
An emergency **break-glass Global Administrator** account is **excluded from every policy below**. Conditional Access can lock an entire tenant out; the break-glass account — excluded from CA, long offline-stored password, separate strong MFA, monitored sign-ins — is the guaranteed way back in. Enterprises keep two.

## Policies

### CA01 — Require MFA for all users  ✅ (Day 10)
- **Purpose:** enforce MFA for every user — the Zero Trust baseline.
- **Assignments:** Include All users; Exclude break-glass. **Target:** All resources. **Grant:** Require MFA. **State:** On.
- **Test:** a normal user (Lars Nilsson) was forced through MFA registration before access. Evidence in `docs/screenshots/`.
- **Best practice:** start in Report-only, confirm in sign-in logs, then switch to On.

### CA02 — Block legacy authentication  ✅ (Day 11)
- **Purpose:** block legacy protocols (POP, IMAP, SMTP, basic-auth ActiveSync) that can't do MFA — the main password-spray vector.
- **Assignments:** Include All users; Exclude break-glass. **Target:** All resources. **Conditions → Client apps:** Exchange ActiveSync clients + Other clients. **Grant:** Block access. **State:** On.
- **Test & fix:** the first attempt blocked *all* sign-ins because the Client apps condition was unconfigured; scoping it to the two legacy options fixed it. (See `docs/LESSONS-LEARNED.md`.)

### CA03 — Block access from outside allowed countries  ✅ (Day 12)
- **Purpose:** block sign-ins from outside the countries Himlen operates in (Sweden) — cuts the attack surface from regions the business never signs in from.
- **Assignments:** Include All users; Exclude break-glass. **Target:** All resources.
- **Conditions → Locations:** Include **Any location**; Exclude named location **Allowed countries (Sweden)**.
- **Grant:** Block access. **State:** On.
- **Named location:** "Allowed countries (Sweden)" — country-based (IP-resolved), unknown countries not included.
- **Config note:** the include/exclude *direction* is the whole trick — Include *Any location*, Exclude the allowed country, so the block hits everywhere except Sweden. Reversing it would block Sweden instead. (See `docs/LESSONS-LEARNED.md`.)

#### Device conditions — documented, not enforced (needs Intune / MDM)
- **Grant → Require compliant device** or **Require Microsoft Entra hybrid joined device** (device meets security policy).
- **Conditions → Device platforms** and **Filter for devices** (target by OS or device attributes).
These require device management (Microsoft Intune), so they are the next step once devices are enrolled.

## Risk-based policies  🔲 (Week 3, Identity Protection)

_Policy JSON exports go in `exports/` (Day 14 automation: `Get-CAPolicyReport.ps1`)._
