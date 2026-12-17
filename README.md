# Microsoft Entra ID — Identity & Access Management Lab

A hands-on portfolio project building, securing, automating, and documenting a real **Microsoft Entra ID** identity environment for a fictional company, **Himlen AB**. Built over 30 days as evidence of practical **IAM / Identity & Access Administrator** skills.

> 🚧 **Status:** In progress — Week 3 (Day 16 complete). Updated daily.

## Objective
Design and operate a least-privilege, **Zero Trust**-aligned identity environment covering the full identity lifecycle: identity, authentication, access control, identity protection, application SSO, and identity governance (PIM, access reviews, access packages). Everything is configured in an isolated lab tenant and documented with the reasoning behind each decision.

## Scenario
Himlen AB is a ~50-person Swedish retailer (IT, Finance, Store staff, plus external contractors). See [`docs/00-scenario.md`](docs/00-scenario.md) for the full requirements.

## Skills demonstrated
- Microsoft Entra ID administration (users, groups, administrative units, RBAC)
- Conditional Access, MFA, passwordless, Identity Protection (risk-based policies)
- Application integration: SAML and OpenID Connect / OAuth 2.0, consent framework
- Identity Governance: Privileged Identity Management (PIM), access reviews, entitlement management
- Automation with Microsoft Graph PowerShell
- Zero Trust principles and least-privilege design

## Tech and tools
Microsoft Entra ID (P2 trial) · Microsoft Graph PowerShell SDK · Microsoft Graph API · Azure · (stretch) AWS IAM federation

## Repository structure
```
.
├── docs/                 # scenario, architecture, Zero Trust assessment, screenshots
├── identity/             # users, groups, administrative units, RBAC, licensing
├── authentication/       # MFA, SSPR, Conditional Access (+ policy exports)
├── identity-protection/  # risk-based policies
├── applications/         # SAML SSO, OIDC/OAuth, app registrations
├── governance/           # PIM, access reviews, access packages
└── automation/           # Microsoft Graph PowerShell scripts
```

## Roadmap
- **Week 1 — Foundations & Identity:** users, groups, administrative units, RBAC, SSPR
- **Week 2 — Authentication & Access Control:** MFA, Conditional Access, passwordless
- **Week 3 — Identity Protection & Applications:** risk policies, app registrations, SAML/OIDC SSO
- **Week 4 — Identity Governance:** PIM (just-in-time admin), access reviews, access packages
- **Capstone:** Zero Trust assessment report + demo

See [`CHANGELOG.md`](CHANGELOG.md) for the day-by-day progress log.

## Note on data
This is an **isolated lab tenant** using a fictional company and synthetic users. No real or production data is used. Any identifiers in exported artifacts come from the lab tenant and/or are redacted.

---
Maintained by **Sunil Lama Tamang**.
