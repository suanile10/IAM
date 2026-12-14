# Troubleshooting & Lessons-Learned Log

A running, day-by-day record of every problem hit during this lab — what went wrong, the root cause, how it was fixed, and the takeaway. Real engineering is as much about diagnosing failures as building things, so this log is kept deliberately: the troubleshooting is made visible, not hidden.

| Day | What went wrong | Root cause | How it was fixed | Lesson |
|---|---|---|---|---|
| 0 | Entra ID **P2 trial "Activate" was greyed out** | New tenants are throttled for ~24–48h as anti-fraud | Waited a day and attached a billing profile, then it activated | New accounts are throttled — patience, not force |
| 0 | PowerShell **signed into a personal account**; `Get-MgContext` came back empty | WAM defaulted to a personal Microsoft account | Reconnected with `-TenantId` and the org Global Admin | Always name the tenant in automation |
| 1–10 | **Couldn't find services** in the menu (Security defaults, Conditional Access…) | The Entra admin center menu is reorganized often | Used the **top search bar**; learned CA lives under **Entra ID → Conditional Access** and Security Defaults under **Entra ID → Properties** | Use search, not the menu — Microsoft moves things |
| 5 | SSPR reset: **"Contact your administrator"** | User not yet in scope / settings not propagated | Widened the SSPR scope to All and waited for propagation | Settings take time to apply — "broken" is often "not propagated yet" |
| 5 | SSPR reset: **"You haven't registered for password reset"** | The account only had passkey / Authenticator (sign-in methods) | Registered **Email**, a reset-capable method | Sign-in methods are **not** reset methods |
| 5 | **Security questions / SMS never offered** at registration | The converged authentication methods policy retires security questions, and SMS was disabled | Used **Email**, which was enabled in the policy | Modern Entra is passwordless-first; available methods are governed by the converged policy |
| 8 | Risk of locking the whole tenant out with Conditional Access | CA policies can lock everyone out | Created a **break-glass admin excluded from CA** *before* building any policy | Build the safety net first |
| 9 | Couldn't build CA-based MFA | **Security Defaults was on** (mutually exclusive with CA) | Disabled Security Defaults (under Entra ID → Properties) | Security Defaults and Conditional Access can't both run |
| 10 | Lars's **temporary password was rejected** | It had already been changed in an earlier test | Admin-reset the password to a fresh temporary one | Admin password reset clears a stuck account state |
| 10 | **MFA text code never arrived** | SMS was sent to a non-real lab phone number | Switched to **Email / Authenticator** | Use Authenticator or Email for MFA testing in a lab |
| 11 | A **normal browser sign-in got blocked** after creating the block-legacy-auth policy | The Grant was **Block access** but the **Client apps condition was unconfigured**, so it applied to *all* clients | Scoped **Conditions → Client apps** to only Exchange ActiveSync + Other clients | A Block policy with no client-app scope blocks everything — scope block policies tightly |
| 12 | The location policy was configured **backwards** (Include = Sweden), which would have **blocked sign-ins *from* Sweden** | For a "block outside X" policy, the allowed country must be **Excluded**, not Included | Flipped it: **Include Any location, Exclude Allowed countries (Sweden)** | In a Block policy the **include/exclude direction** is the whole logic: "block outside X" = Include Any, Exclude X |

_This log is updated every day alongside the changelog._
