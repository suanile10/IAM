# Changelog

A day-by-day log of this IAM lab. Each entry maps to the project roadmap.

## Day 11 — 2026-12-12 — CA02: block legacy authentication
- Built **CA02 — Block legacy authentication** (All users, break-glass excluded, legacy client apps only, grant = Block access); set to On.
- **Hit and fixed a real misconfiguration:** the Block initially caught *all* sign-ins (a normal browser login was blocked) because the Client apps condition was unconfigured; scoped it to Exchange ActiveSync + Other clients, and modern sign-in worked again.
- Verified: a normal user (Lars) signs in fine via browser; legacy protocols are blocked. (Logged in `docs/LESSONS-LEARNED.md`.)

## Day 10 — 2026-12-11 — First Conditional Access policy (CA01: require MFA)
- Built **CA01 — Require MFA for all users** (All users, break-glass excluded, all resources, grant = require MFA); set to On.
- **Tested live** — a normal user (Lars Nilsson) was forced through MFA registration before access. Evidence in `docs/screenshots/`.
- Documented the Report-only rollout best practice; prepared a reusable **Terms of Use PDF** for the Day 26 control.

## Day 9 — 2026-12-10 — MFA model chosen (Conditional Access)
- Compared the three MFA models and chose **Conditional Access**; **disabled Security Defaults** (mutually exclusive with CA); confirmed phishing-resistant methods.

## Day 8 — 2026-12-09 — Week 2 start: Zero Trust framing + break-glass account
- Created an emergency **break-glass Global Administrator** (excluded from all CA) — the safety net built before any policy. Documented Zero Trust and break-glass hardening.

## Day 7 — 2026-12-07 — Architecture write-up (Week 1 closed)
- Produced the architecture diagram and `docs/01-architecture.md`. **Week 1 complete.**

## Day 6 — 2026-12-07 — Automation & licensing documented
- Documented licensing (Free vs P1 vs P2) and consolidated the three Graph PowerShell scripts.

## Day 5 — 2026-12-06 — Self-Service Password Reset (SSPR)
- Enabled SSPR (Email), **reset a test user's password end-to-end**, and troubleshot the passwordless-first policy. See `docs/PROJECT-STORY.md`.

## Day 4 — 2026-12-05 — Administrative units + scoped RBAC
- Created 5 department admin units with scoped **User Administrator** delegation (least privilege).

## Day 3 — 2026-12-05 — Groups created (assigned + dynamic)
- Created 1 assigned + 3 dynamic groups via `automation/New-Groups.ps1`.

## Day 2 — 2026-12-03 — Users created & licensed
- Created **15 users** via `automation/New-BulkUsers.ps1`; usage location, departments, P2 licenses.

## Day 1 — 2026-12-02 — Tenant confirmed, portal orientation
- Confirmed Global Admin, located the Tenant ID, toured the portal, reviewed the scenario.

## Day 0 — 2026-12-01 — Environment setup (complete)
- Stood up the **Entra ID (Workforce)** tenant; activated the **P2 trial**; installed the **Graph PowerShell SDK**; initialized the repo.

## Lessons learned (summary — full log in docs/LESSONS-LEARNED.md)
- New tenants **throttle the P2 trial** for ~24–48h.
- Always pass **`-TenantId`** to `Connect-MgGraph` (it can default to a personal account).
- The admin-center menu moves — **use the search bar**. (CA = Entra ID → Conditional Access; Security Defaults = Entra ID → Properties.)
- **Sign-in methods are not reset methods** (passkey/Authenticator vs email/phone).
- **Build the break-glass account before any CA policy.**
- **Security Defaults and Conditional Access are mutually exclusive.**
- **A Block policy with no Client-apps scope blocks everything** — scope block policies tightly.

_Next: Day 12 — CA policy with device / location conditions._
