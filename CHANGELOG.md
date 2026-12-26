# Changelog

A day-by-day log of this IAM lab. Each entry maps to the project roadmap.

## Day 22 - 2026-12-26 - PIM eligible assignment (Week 4 start)
- Made Erik Johansson eligible for User Administrator (just-in-time, 1 month).
- Replaced the published temporary password: reset lab users and changed the bulk script to generate one.

## Day 21 - 2026-12-23 - Stale guest report (Week 3 closed)
- Wrote automation/Get-StaleGuests.ps1, a read-only report of guests with no successful sign-in for N days.
- **Week 3 complete:** risk policies, risk investigation, app registration, SAML SSO, consent and guest access.

## Day 20 - 2026-12-22 - Guest (B2B) access
- Restricted guest directory access and who can invite guests.
- Invited an external guest and built CA07 (block guests from admin portals); tested the block.
- Reviewed cross-tenant access defaults. See applications/guest-access.md.

## Day 19 — 2026-12-20 — Consent framework & app governance (Week 3)
- Restricted **user consent** to "apps from verified publishers, for selected permissions" (blocks silent consent to unverified/malicious apps). No low-impact permissions classified -> all other consent routes to admin.
- Enabled the **admin consent workflow**: users can request consent, routed to a reviewer, with email notifications, expiration reminders, and 30-day expiry.
- Documented the consent model and the **consent-phishing / over-permissioned app** risk in `applications/consent-governance.md`.

## Day 18 — 2026-12-19 — Enterprise app & SAML SSO (Week 3)
- Added the **Microsoft Entra SAML Toolkit** enterprise app (free test SP for SAML SSO).
- Configured SAML (IdP side): Identifier, Reply URL (ACS), Sign on URL; reviewed Attributes & Claims (Name ID = UPN); downloaded the Base64 signing certificate + App Federation Metadata URL; recorded Login URL / Entra Identifier / Logout URL.
- Assigned user **Sunil Lama Tamang** to the app (only assigned users can SSO).
- Wrote `applications/saml-sso.md` (SSO concept, IdP vs SP, the SAML handshake, full config).

## Day 17 — 2026-12-19 — App registration & OAuth/OIDC (Week 3)
- Registered an app (`Himlen-OIDC-Demo`, single-tenant, redirect `https://jwt.ms`); recorded client/tenant IDs and created a client secret (**kept out of Git** as `<CLIENT_SECRET>`).
- Added delegated Microsoft Graph permissions: `openid`, `profile`, `email`, `User.Read` (no admin consent required).
- Walked the live OAuth/OIDC flow in **Graph Explorer**: signed in (consent), tenant switched Sample -> Himlen AB, `GET /me` returned **200** with the real profile; inspected the access token (`aud`/`scp`/`name`/`iss`).
- Wrote `applications/app-registration-oauth-oidc.md` (concept + app + token walkthrough).

## Day 16 — 2026-12-17 — Simulate & investigate risk
- Simulated a suspicious sign-in: signed in as test user **Lars** via the **Tor Browser**.
- **CA03 (block outside Sweden)** blocked access on the foreign exit IP ("You cannot access this right now") — live proof the location policy works.
- Identity Protection still recorded it independently: Lars flagged **Medium risk**, **"Anonymous IP address"** detection.
- Walked the investigate -> remediate workflow and **Confirmed user safe** (known benign test) -> risk cleared to green.
- Wrote `authentication/risk-investigation.md` (analyst runbook + remediation action table).

## Day 15 — 2026-12-17 — Identity Protection risk policies (Week 3 start)
- Reviewed Identity Protection dashboards — **Risky users, Risky sign-ins, Risk detections** — all clean (17 users, no risk, no detections).
- Built two **risk-based Conditional Access** policies in **Report-only**:
  - **CA05** — Sign-in risk (High + Medium) -> Require MFA.
  - **CA06** — User risk (High) -> Require password change.
- Both exclude break-glass. Used CA (not the legacy Identity Protection policies) per Microsoft's current guidance.
- Wrote `authentication/identity-protection.md` with the signals Entra scores and the **rationale for every option chosen**.

## Day 14 — 2026-12-15 — CA policy export (Week 2 closed)
- Wrote **`Get-CAPolicyReport.ps1`** — exports all Conditional Access policies to `ca-policies.json` + a readable `ca-policies-summary.md` (policy-as-code / audit artifact).
- Exported all **4 policies** (CA01–CA04); the summary correctly shows CA04 as Report-only.
- Troubleshot a per-edition module issue, a **wrong-tenant** connection (Himmel vs Himlen), and an unquoted-GUID error. (See `docs/LESSONS-LEARNED.md`.)
- **Week 2 complete:** full Conditional Access set (MFA, legacy block, location, phishing-resistant admin pilot), exported and documented.

## Day 13 — 2026-12-14 — Passwordless & authentication strengths
- Reviewed the three authentication strengths; built **CA04 — Require phishing-resistant MFA for admins** in **Report-only** (piloted the safe way).

## Day 12 — 2026-12-14 — CA03: location-based access + device conditions
- Named location **Allowed countries (Sweden)** + **CA03** (Include Any, Exclude Sweden; Block). Fixed a reversed include/exclude. **Core CA set complete.**

## Day 11 — 2026-12-12 — CA02: block legacy authentication
- **CA02** built; hit and fixed an over-broad block (Client apps unconfigured).

## Day 10 — 2026-12-11 — First Conditional Access policy (CA01: require MFA)
- Built and **tested** **CA01 — Require MFA for all users** (break-glass excluded). Prepared a Terms of Use PDF.

## Day 9 — 2026-12-10 — MFA model chosen (Conditional Access)
- Chose Conditional Access; **disabled Security Defaults**; confirmed phishing-resistant methods.

## Day 8 — 2026-12-09 — Week 2 start: Zero Trust framing + break-glass account
- Created the emergency **break-glass Global Administrator** (excluded from all CA); documented Zero Trust.

## Day 7 — 2026-12-07 — Architecture write-up (Week 1 closed)
- Architecture diagram + `docs/01-architecture.md`. **Week 1 complete.**

## Day 6 — 2026-12-07 — Automation & licensing documented
- Documented licensing (Free vs P1 vs P2) and the Graph PowerShell scripts.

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
- Always pass **`-TenantId`** (quoted) to `Connect-MgGraph`; Graph modules are **per-PowerShell-edition**; verify the **right tenant** (Himmel vs Himlen).
- Use the **search bar** — the menu moves.
- **Sign-in methods ≠ reset methods.**
- **Build the break-glass account before any CA policy.**
- **Security Defaults and Conditional Access are mutually exclusive.**
- **Scope Block policies tightly** (right apps, right locations, right direction) — an unscoped block blocks everything.
- **Pilot strict controls in Report-only** before enforcing.

_Next: Week 3 — Identity Protection (risk policies) + Applications (SSO)._
