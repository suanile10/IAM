# Changelog

A day-by-day log of this IAM lab. Each entry maps to the project roadmap.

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

_Next: Day 2 — create the Himlen AB users (with usage location and P2 licensing)._
