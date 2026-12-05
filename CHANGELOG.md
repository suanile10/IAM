# Changelog

A day-by-day log of this IAM lab. Each entry maps to the project roadmap.

## Day 4 — 2026-12-05 — Administrative units + scoped RBAC
- Created 5 department administrative units (IT, Finance, Store Staff, HR, Contractors) with scoped **User Administrator** delegation (department head; IT Support for contractors).
- Demonstrated least privilege: each admin manages only their own unit, not the tenant.
- Noted restricted-management AUs as the lockdown counterpart for protecting sensitive accounts.

## Day 3 — 2026-12-05 — Groups created (assigned + dynamic)
- Created 1 assigned group (IT-Admins) and 3 dynamic groups (Finance-Dept, Store-Staff, Contractors) via `automation/New-Groups.ps1`.
- Dynamic membership is driven by the `department` attribute — self-maintaining groups, a P2 feature.

## Day 2 — 2026-12-03 — Users created & licensed
- Created **15 Himlen AB users** across IT, Finance, Store, HR, and external Contractors using a Microsoft Graph PowerShell script (`automation/New-BulkUsers.ps1`).
- Set **usage location (Sweden)**, department, and job title on each; temporary password with forced change at first sign-in.
- Assigned **Microsoft Entra ID P2** licenses to all users via the script.
- Documented the roster in `identity/users-groups.md`.
- *Automation note:* the same script is the Day 6 "bulk onboarding" deliverable — turning a manual, 15-click task into one repeatable run.

## Day 1 — 2026-12-02 — Tenant confirmed, portal orientation
- Confirmed Global Administrator sign-in to the lab tenant (**Himlen AB**) and located the Tenant ID.
- Portal orientation completed — found and reviewed: Users, Groups, Roles & admins, Conditional Access, Identity Protection, Password reset, Identity Governance (PIM / Access reviews / Entitlement management), Enterprise applications, and Sign-in / Audit logs.
- Reviewed the scenario (`docs/00-scenario.md`) and aligned the lab company name to the tenant (Himlen AB).

## Day 0 — 2026-12-01 — Environment setup (complete)
- Stood up the lab **Microsoft Entra ID (Workforce)** tenant; confirmed Global Administrator access.
- Attached a billing profile and **activated the Microsoft Entra ID P2 trial** (25 licenses).
- Installed the **Microsoft Graph PowerShell SDK** (v2.41.2) and connected with `Connect-MgGraph`.
- Initialized this GitHub repository and the project scaffold.

## Lessons learned (so far)
- A brand-new free Entra tenant **throttles premium trials (P2) for ~24–48h** as an anti-fraud measure; activation succeeded once the tenant had aged and a billing profile was attached.
- `Connect-MgGraph` can default (via WAM) to a **personal Microsoft account**; always pass `-TenantId` and sign in with the **organizational Global Admin** so `Get-MgContext` resolves the correct tenant.
- The Entra admin center menu is reorganized periodically — the **top search bar** is the reliable way to reach any service (Conditional Access, Identity Governance, etc.).

_Next: Day 5 — enable and test self-service password reset (SSPR)._
