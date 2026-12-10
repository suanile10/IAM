# Changelog

A day-by-day log of this IAM lab. Each entry maps to the project roadmap.

## Day 9 — 2026-12-10 — MFA model chosen (Conditional Access)
- Compared the three MFA enforcement models (Security Defaults vs per-user MFA vs Conditional Access) and chose **Conditional Access** for its granularity.
- **Disabled Security Defaults** — they are mutually exclusive with Conditional Access — clearing the way for Day 10's CA policies.
- Confirmed phishing-resistant methods (Microsoft Authenticator, Passkey) are enabled for users to satisfy MFA.

## Day 8 — 2026-12-09 — Week 2 start: Zero Trust framing + break-glass account
- Created an emergency **break-glass Global Administrator** account to be excluded from all Conditional Access policies — the safety net built *before* any policy that could lock the tenant out.
- Documented the **Zero Trust** principle ("never trust, always verify") that Week 2's Conditional Access policies enforce.
- Noted break-glass hardening: long offline-stored password, excluded from CA, separate strong MFA, monitored sign-ins, and the enterprise practice of keeping two such accounts.

## Day 7 — 2026-12-07 — Architecture write-up (Week 1 closed)
- Produced an architecture diagram (`docs/screenshots/architecture.svg`) showing the tenant, admins, department administrative units with scoped admins, groups, SSPR, and licensing.
- Wrote `docs/01-architecture.md` tying the whole Week 1 design together.
- **Week 1 complete:** identity foundation, groups, delegation, and self-service all built, automated where sensible, and documented.

## Day 6 — 2026-12-07 — Automation & licensing documented
- Documented the tenant licensing model (Free vs P1 vs P2) and exactly what P2 unlocks (`identity/licensing.md`).
- Consolidated the three Graph PowerShell automation scripts in `automation/README.md`.

## Day 5 — 2026-12-06 — Self-Service Password Reset (SSPR)
- Enabled SSPR (piloted on Finance-Dept, validated tenant-wide), configured **Email** as the reset method, and required registration at sign-in.
- **Successfully reset a test user's password end-to-end** (Sofia Andersson) — evidence in `docs/screenshots/`.
- Troubleshot the modern passwordless-first policy: resolved "contact your administrator" (scope/propagation) and "you haven't registered for password reset" (a passkey is a *sign-in* method, not a *reset* method) by enabling and registering Email.
- See `docs/PROJECT-STORY.md` for the plain-English write-up of the whole week.

## Day 4 — 2026-12-05 — Administrative units + scoped RBAC
- Created 5 department administrative units with scoped **User Administrator** delegation (department head; IT Support for contractors).
- Demonstrated least privilege: each admin manages only their own unit, not the tenant.
- Noted restricted-management AUs as the lockdown counterpart for protecting sensitive accounts.

## Day 3 — 2026-12-05 — Groups created (assigned + dynamic)
- Created 1 assigned group (IT-Admins) and 3 dynamic groups (Finance-Dept, Store-Staff, Contractors) via `automation/New-Groups.ps1`.
- Dynamic membership is driven by the `department` attribute — self-maintaining groups, a P2 feature.

## Day 2 — 2026-12-03 — Users created & licensed
- Created **15 Himlen AB users** across IT, Finance, Store, HR, and external Contractors using a Microsoft Graph PowerShell script (`automation/New-BulkUsers.ps1`).
- Set **usage location (Sweden)**, department, and job title on each; temporary password with forced change at first sign-in.
- Assigned **Microsoft Entra ID P2** licenses to all users via the script.

## Day 1 — 2026-12-02 — Tenant confirmed, portal orientation
- Confirmed Global Administrator sign-in to the lab tenant (**Himlen AB**) and located the Tenant ID.
- Portal orientation across Users, Groups, Roles & admins, Conditional Access, Identity Protection, Password reset, Identity Governance, Enterprise applications, and Sign-in / Audit logs.
- Reviewed the scenario (`docs/00-scenario.md`) and aligned the lab company name to the tenant (Himlen AB).

## Day 0 — 2026-12-01 — Environment setup (complete)
- Stood up the lab **Microsoft Entra ID (Workforce)** tenant; confirmed Global Administrator access.
- Attached a billing profile and **activated the Microsoft Entra ID P2 trial** (25 licenses).
- Installed the **Microsoft Graph PowerShell SDK** (v2.41.2) and connected with `Connect-MgGraph`.
- Initialized this GitHub repository and the project scaffold.

## Lessons learned
- A brand-new free Entra tenant **throttles premium trials (P2) for ~24-48h**; it activated once the tenant aged and a billing profile was attached.
- `Connect-MgGraph` can default (via WAM) to a **personal Microsoft account**; always pass `-TenantId` and sign in with the **organizational Global Admin**.
- The Entra admin center menu is reorganized often — the **top search bar** is the reliable way to reach any service.
- **Sign-in methods are not reset methods:** passkeys/Authenticator are for signing in; email/phone are for SSPR.
- **Build the break-glass account before any Conditional Access policy** — CA can lock out the whole tenant, and an excluded emergency admin is the only guaranteed way back in.
- **Security Defaults and Conditional Access are mutually exclusive** — disable Security Defaults before building CA policies. (Security Defaults lives inside Entra ID → Properties, not its own page.)

_Next: Day 10 — first Conditional Access policy (require MFA for admins, break-glass excluded)._
