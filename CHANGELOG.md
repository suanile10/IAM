# Changelog

A day-by-day log of this IAM lab. Each entry maps to the project roadmap.

## Day 13 — 2026-12-14 — Passwordless & authentication strengths
- Reviewed the three built-in authentication strengths (MFA / Passwordless MFA / Phishing-resistant MFA) and the passwordless methods already enabled.
- Built **CA04 — Require phishing-resistant MFA for admins** in **Report-only** (evaluates without enforcing, since admins have no passkeys yet) — a strict control piloted the safe way.

## Day 12 — 2026-12-14 — CA03: location-based access + device conditions
- Named location **"Allowed countries (Sweden)"** + **CA03 — Block access from outside allowed countries** (Include Any, Exclude Sweden; Block). Fixed a reversed include/exclude. **Core CA set complete** (CA01/CA02/CA03).

## Day 11 — 2026-12-12 — CA02: block legacy authentication
- **CA02 — Block legacy authentication**; hit and fixed an over-broad block (Client apps unconfigured).

## Day 10 — 2026-12-11 — First Conditional Access policy (CA01: require MFA)
- Built and **tested** **CA01 — Require MFA for all users** (break-glass excluded). Prepared a Terms of Use PDF for Day 26.

## Day 9 — 2026-12-10 — MFA model chosen (Conditional Access)
- Chose Conditional Access; **disabled Security Defaults** (mutually exclusive); confirmed phishing-resistant methods.

## Day 8 — 2026-12-09 — Week 2 start: Zero Trust framing + break-glass account
- Created the emergency **break-glass Global Administrator** (excluded from all CA); documented Zero Trust and break-glass hardening.

## Day 7 — 2026-12-07 — Architecture write-up (Week 1 closed)
- Architecture diagram + `docs/01-architecture.md`. **Week 1 complete.**

## Day 6 — 2026-12-07 — Automation & licensing documented
- Documented licensing (Free vs P1 vs P2) and the three Graph PowerShell scripts.

## Day 5 — 2026-12-06 — Self-Service Password Reset (SSPR)
- Enabled SSPR (Email), **reset a test user's password end-to-end**, troubleshot the passwordless-first policy.

## Day 4 — 2026-12-05 — Administrative units + scoped RBAC
- 5 department admin units with scoped **User Administrator** delegation (least privilege).

## Day 3 — 2026-12-05 — Groups created (assigned + dynamic)
- 1 assigned + 3 dynamic groups via `automation/New-Groups.ps1`.

## Day 2 — 2026-12-03 — Users created & licensed
- 15 users via `automation/New-BulkUsers.ps1`; usage location, departments, P2 licenses.

## Day 1 — 2026-12-02 — Tenant confirmed, portal orientation
- Confirmed Global Admin, Tenant ID, portal tour, scenario.

## Day 0 — 2026-12-01 — Environment setup (complete)
- Stood up the **Entra ID (Workforce)** tenant; **P2 trial**; **Graph PowerShell SDK**; repo initialized.

## Lessons learned (summary — full log in docs/LESSONS-LEARNED.md)
- New tenants **throttle the P2 trial** ~24–48h.
- Always pass **`-TenantId`** to `Connect-MgGraph`.
- Use the **search bar** — the menu moves (CA = Entra ID → Conditional Access).
- **Sign-in methods ≠ reset methods.**
- **Build the break-glass account before any CA policy.**
- **Security Defaults and Conditional Access are mutually exclusive.**
- **Scope Block policies tightly**, and mind include/exclude direction ("block outside X" = Include Any / Exclude X).
- **Pilot strict controls in Report-only** before enforcing (e.g. phishing-resistant MFA before passkeys are registered).

_Next: Day 14 — export CA policies to JSON (Get-CAPolicyReport.ps1); close Week 2._
