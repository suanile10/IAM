# Changelog

A day-by-day log of this IAM lab. Each entry maps to the project roadmap.

## Day 10 — 2026-12-11 — First Conditional Access policy (CA01: require MFA)
- Built **CA01 — Require MFA for all users**: All users included, **break-glass excluded**, all resources, grant control = require MFA; set to **On**.
- **Tested it live** — signed in as a normal user (Lars Nilsson), the policy **forced MFA registration** before granting access; completed via Authenticator/Email. Evidence in `docs/screenshots/`.
- Documented the Report-only rollout best practice.
- Prepared a reusable **Terms of Use PDF** (`Himlen-AB-Terms-of-Use.pdf`) for the Day 26 Terms-of-Use control — ahead of schedule.

## Day 9 — 2026-12-10 — MFA model chosen (Conditional Access)
- Compared the three MFA enforcement models (Security Defaults vs per-user MFA vs Conditional Access) and chose **Conditional Access** for its granularity.
- **Disabled Security Defaults** — mutually exclusive with Conditional Access — clearing the way for CA policies.
- Confirmed phishing-resistant methods (Microsoft Authenticator, Passkey) are enabled.

## Day 8 — 2026-12-09 — Week 2 start: Zero Trust framing + break-glass account
- Created an emergency **break-glass Global Administrator** account to be excluded from all Conditional Access policies — the safety net built *before* any policy that could lock the tenant out.
- Documented the **Zero Trust** principle ("never trust, always verify").
- Noted break-glass hardening: long offline password, excluded from CA, separate strong MFA, monitored sign-ins, two accounts in enterprises.

## Day 7 — 2026-12-07 — Architecture write-up (Week 1 closed)
- Produced an architecture diagram (`docs/screenshots/architecture.svg`) and wrote `docs/01-architecture.md` tying the whole Week 1 design together.
- **Week 1 complete:** identity foundation, groups, delegation, and self-service all built, automated where sensible, and documented.

## Day 6 — 2026-12-07 — Automation & licensing documented
- Documented the licensing model (Free vs P1 vs P2) in `identity/licensing.md` and consolidated the three Graph PowerShell scripts in `automation/README.md`.

## Day 5 — 2026-12-06 — Self-Service Password Reset (SSPR)
- Enabled SSPR (Email method), piloted on Finance then validated tenant-wide; **reset a test user's password end-to-end** (Sofia Andersson) — evidence in `docs/screenshots/`.
- Troubleshot the passwordless-first policy: fixed "contact your administrator" (scope/propagation) and "you haven't registered for password reset" (a passkey is a *sign-in* method, not a *reset* method).
- See `docs/PROJECT-STORY.md` for the plain-English write-up.

## Day 4 — 2026-12-05 — Administrative units + scoped RBAC
- Created 5 department administrative units with scoped **User Administrator** delegation — least privilege: each admin manages only their own unit.
- Noted restricted-management AUs for protecting sensitive accounts.

## Day 3 — 2026-12-05 — Groups created (assigned + dynamic)
- Created 1 assigned group (IT-Admins) and 3 dynamic groups (Finance-Dept, Store-Staff, Contractors) via `automation/New-Groups.ps1`; dynamic membership driven by `department`.

## Day 2 — 2026-12-03 — Users created & licensed
- Created **15 Himlen AB users** via `automation/New-BulkUsers.ps1`; set usage location (Sweden), department, job title; assigned Entra ID P2 licenses.

## Day 1 — 2026-12-02 — Tenant confirmed, portal orientation
- Confirmed Global Administrator sign-in (**Himlen AB**), located the Tenant ID, toured the admin center, reviewed the scenario.

## Day 0 — 2026-12-01 — Environment setup (complete)
- Stood up the lab **Entra ID (Workforce)** tenant; activated the **P2 trial** (25 licenses); installed the **Graph PowerShell SDK**; initialized this repository.

## Lessons learned
- A brand-new free Entra tenant **throttles premium trials (P2) for ~24-48h**; it activated once the tenant aged and a billing profile was attached.
- `Connect-MgGraph` can default (via WAM) to a **personal Microsoft account**; always pass `-TenantId` and sign in with the **organizational Global Admin**.
- The Entra admin center menu is reorganized often — the **top search bar** is the reliable way to reach any service. (Conditional Access now sits under **Entra ID → Conditional Access**, not "Protection"; Security Defaults is under **Entra ID → Properties**.)
- **Sign-in methods are not reset methods:** passkeys/Authenticator are for signing in; email/phone are for SSPR.
- **Build the break-glass account before any Conditional Access policy** — CA can lock out the whole tenant.
- **Security Defaults and Conditional Access are mutually exclusive** — disable Security Defaults before building CA.
- **When a CA policy requires MFA, users register a method at first sign-in** — SMS to an unreachable lab number fails, so Authenticator or Email is the reliable method for testing.

_Next: Day 11 — CA policy to block legacy authentication._
