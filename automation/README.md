# Automation — Microsoft Graph PowerShell

Operational scripts built against the **Microsoft Graph PowerShell SDK**. Each solves a real IAM task and was used to build this lab — turning manual clicking into repeatable, auditable runs.

## Scripts in this folder
| Script | What it does | Used on |
|---|---|---|
| `New-BulkUsers.ps1` | Creates 15 users from a roster; sets usage location, department, job title; assigns Entra ID P2 licenses. Idempotent. | Day 2 |
| `New-Groups.ps1` | Creates 1 assigned group + 3 dynamic (department-based) groups. Idempotent. | Day 3 |
| `New-AdminUnits.ps1` | Creates 5 department administrative units, adds members, assigns scoped **User Administrators**. Idempotent. | Day 4 |
| `Get-CAPolicyReport.ps1` | Exports all Conditional Access policies to `ca-policies.json` + a readable `ca-policies-summary.md` (policy-as-code / audit). | Day 14 |

| `Get-StaleGuests.ps1` | Reports guests with no recent successful sign-in. Read-only. | Day 21 |

## How to run
```powershell
# set $TenantId at the top of the script (in DOUBLE QUOTES), then:
cd D:\Work\IAM\automation
.\New-BulkUsers.ps1
```
Each script connects with `Connect-MgGraph` using least-privilege scopes and signs in with the organizational Global Admin.

**Gotchas learned the hard way (see `docs/LESSONS-LEARNED.md`):**
- Run in the **same PowerShell edition** where the Graph module is installed (modules are per-edition — PowerShell 7 vs Windows PowerShell 5.1).
- **Quote the Tenant ID** (`$TenantId = "...."`) — a bare GUID is read as an expression and errors.
- Use the **correct tenant** — omitting `-TenantId` connects to the signed-in account's home tenant.

## Why automation matters
Doing this by hand is fine for 15 users; it doesn't scale to 500. These scripts show the shift from "click the same form repeatedly" to "define it once, run it anywhere" — the core of modern identity operations.
