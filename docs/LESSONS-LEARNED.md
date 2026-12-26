# Troubleshooting & Lessons-Learned Log

A running, day-by-day record of every problem hit during this lab — what went wrong, the root cause, how it was fixed, and the takeaway. Real engineering is as much about diagnosing failures as building things, so this log is kept deliberately: the troubleshooting is made visible, not hidden.

| Day | What went wrong | Root cause | How it was fixed | Lesson |
|---|---|---|---|---|
| 0 | Entra ID **P2 trial "Activate" was greyed out** | New tenants are throttled ~24–48h as anti-fraud | Waited a day and attached a billing profile | New accounts are throttled — patience, not force |
| 0 | PowerShell **signed into a personal account**; `Get-MgContext` empty | WAM defaulted to a personal Microsoft account | Reconnected with `-TenantId` and the org Global Admin | Always name the tenant in automation |
| 1–10 | **Couldn't find services** in the menu | The Entra admin center menu is reorganized often | Used the **top search bar** (CA = Entra ID → Conditional Access; Security Defaults = Entra ID → Properties) | Use search, not the menu |
| 5 | SSPR: **"Contact your administrator"** | User not in scope / settings not propagated | Widened scope to All and waited for propagation | Settings take time to apply |
| 5 | SSPR: **"You haven't registered for password reset"** | Account only had passkey/Authenticator (sign-in methods) | Registered **Email**, a reset-capable method | Sign-in methods are not reset methods |
| 5 | **Security questions / SMS not offered** | Converged policy retires security questions; SMS was off | Used **Email** | Modern Entra is passwordless-first |
| 8 | Risk of a tenant-wide CA lockout | CA policies can lock everyone out | Created a **break-glass admin excluded from CA** first | Build the safety net first |
| 9 | Couldn't build CA-based MFA | **Security Defaults was on** (mutually exclusive) | Disabled Security Defaults | SD and CA can't both run |
| 10 | Lars's **temp password rejected** | Already changed earlier | Admin-reset the password | Reset clears a stuck account |
| 10 | **MFA text code never arrived** | SMS to a non-real lab number | Switched to Email / Authenticator | Use Authenticator/Email for lab MFA |
| 11 | A **normal browser sign-in got blocked** | Block policy's **Client apps condition left unconfigured** → applied to all clients | Scoped Client apps to Exchange ActiveSync + Other clients | An unscoped Block blocks everything |
| 12 | Location policy **reversed** (would block *from* Sweden) | Allowed country was Included, not Excluded | Include Any location / Exclude Allowed countries (Sweden) | In a Block policy, include/exclude direction is the whole logic |
| 14 | `Connect-MgGraph` **"not recognized"** in a fresh window | Graph module installed in PowerShell 7, window was Windows PowerShell 5.1 | Used PowerShell 7 / installed in the current edition | Graph modules are per-edition |
| 14 | Sign-in blocked: **"account does not exist in tenant 'Himmel AB'"** | Used a **different tenant's ID** (Himmel AB) instead of the lab (Himlen AB) | Connected without `-TenantId` and picked the @HimlenAB account; used the correct ID from Overview | Verify the tenant ID — similar names mislead; omit `-TenantId` to use the home tenant |
| 14 | Script error: a **GUID "not recognized as a cmdlet"** | Tenant ID assigned **without quotes** — hyphens read as operators | Wrapped it in double quotes | Always quote GUIDs/strings in PowerShell |

| 16 | Risk-test sign-in blocked — "You cannot access this right now" | **CA03 (block outside Sweden)** caught the foreign Tor exit IP | None needed — working as designed; the risk detection still registered separately | Access block (CA) and risk detection (Identity Protection) are **independent layers** — a blocked sign-in is still scored and investigable |
| 16 | Risk detection didn't appear in the reports immediately | Identity Protection detections are partly processed **offline** and can lag minutes-to-hours | Waited and refreshed; the "Anonymous IP" detection then appeared under Risky users | Don't expect real-time — risk reports lag |

| 17 | jwt.ms wouldn't load — "Error 403 - web app stopped" | Microsoft's jwt.ms decoder (an Azure web app) was temporarily down | Inspected the token directly in Graph Explorer's **Access token** tab | jwt.ms is a convenience, not required — the Access token tab shows the same token; never paste real tenant tokens into third-party decoders |

| 18 | Couldn't find the **Single sign-on** tab | SSO config lives *inside* the **Enterprise application** (under Manage), not on the gallery view or in App registrations | Opened Enterprise applications -> the app -> Manage -> Single sign-on | SSO is configured on **Enterprise applications**, not App registrations |

| 20 | Git refused the project folder after a laptop format | The folder belonged to the old Windows account | Added it to Git's safe.directory list | Push often; a reinstall changes who owns your files |

| 22 | A published temporary password was in the public repo | It was hard-coded in New-BulkUsers.ps1 | Reset lab users and generate the password in the script | Never commit passwords, even temporary lab ones; Git history keeps them |

_This log is updated every day alongside the changelog._
