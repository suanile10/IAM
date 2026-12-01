# Changelog

A day-by-day log of this IAM lab. Each entry maps to the project roadmap.

## Day 0 — 2026-12-01 — Environment setup (in progress)
- Stood up the lab **Microsoft Entra ID (Workforce)** tenant and confirmed Global Administrator access.
- Attached a billing profile to the Azure subscription.
- Attempted **Microsoft Entra ID P2** trial activation — currently blocked by new-tenant validation throttling; to be activated before Day 3 (dynamic groups).
- Installed the **Microsoft Graph PowerShell SDK** (v2.41.2).
- Initialized this GitHub repository and the project scaffold.

### Known issues (to fix on Day 0–1)
- `Connect-MgGraph` initially resolved to a personal Microsoft account; need to sign in with the organizational Global Admin and the correct tenant ID.
- Entra ID P2 trial pending (see above).

_Next: write the scenario, then create organizational users (Day 1–2)._
