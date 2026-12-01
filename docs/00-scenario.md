# Scenario — Nimbus Retail AB

**Nimbus Retail AB** is a fictional ~50-person Swedish retailer used as the context for this lab. It has an IT team, a Finance team, Store staff, and two external contractors.

## Identity & access requirements
These requirements drive every configuration decision in the project:

1. **MFA for everyone.** All staff sign in with multi-factor authentication.
2. **No legacy authentication.** Legacy protocols (which bypass MFA) are blocked.
3. **Just-in-time admin.** Administrators receive privileges on demand, time-limited, not as standing access.
4. **Time-limited contractor access.** Contractor access auto-expires and is periodically reviewed.
5. **Risk-based protection.** Risky sign-ins are challenged or blocked automatically.
6. **Single sign-on.** At least one SaaS application is integrated via SSO.
7. **Least privilege and auditability.** Every role and access grant is scoped and traceable.

## Out of scope
On-premises Active Directory / hybrid sync (cloud-only lab), and production data of any kind.
