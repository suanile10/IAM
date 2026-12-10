# Multi-Factor Authentication (MFA)

**Status:** 🟢 Day 9 complete
**SC-300 domain:** Implement authentication and access management

## The three MFA enforcement models
| Model | How it works | Trade-off |
|---|---|---|
| **Security Defaults** | Free on/off switch; MFA for everyone | Simple but all-or-nothing, no customization |
| **Per-user MFA** | Toggled account by account (legacy) | Inflexible, being retired |
| **Conditional Access** | MFA based on who / what / where / risk (needs P1/P2) | Granular and modern — the professional choice |

**Key rule:** Security Defaults and Conditional Access are **mutually exclusive** — Security Defaults must be OFF to use Conditional Access.

## What was configured
- **Disabled Security Defaults** (reason: "using Conditional Access"), clearing the way for granular MFA policies.
- Confirmed strong, phishing-resistant methods are enabled in the authentication methods policy: **Microsoft Authenticator** and **Passkey (FIDO2)** (registered by users on Day 5).

## Enforcement
MFA is actually *enforced* by the Conditional Access policy built on Day 10 ("require MFA for admins"), not by this step. Between disabling Security Defaults and that policy there is a brief no-MFA window; in production the CA policy would be staged first.
