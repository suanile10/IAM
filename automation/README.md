# Automation — Microsoft Graph PowerShell

Operational scripts built against the **Microsoft Graph PowerShell SDK**. Each solves a real IAM task and was used to build this lab — turning manual clicking into repeatable, auditable runs.

## Scripts in this folder
| Script | What it does | Used on |
|---|---|---|
| `New-BulkUsers.ps1` | Creates 15 users from a defined roster; sets usage location, department, job title; assigns Entra ID P2 licenses. Idempotent (skips users that already exist). | Day 2 |
| `New-Groups.ps1` | Creates 1 assigned group (IT-Admins + members) and 3 dynamic groups (Finance-Dept, Store-Staff, Contractors) with department-based membership rules. Idempotent. | Day 3 |
| `New-AdminUnits.ps1` | Creates 5 department administrative units, adds members, and assigns a scoped **User Administrator** to each (least-privilege delegation). Idempotent. | Day 4 |

## How to run
```powershell
# Set $TenantId at the top of the script, then:
cd D:\Work\IAM\automation
.\New-BulkUsers.ps1
```
Each script connects with `Connect-MgGraph` using least-privilege scopes and signs in with the organizational Global Admin.

## Why automation matters
Doing this by hand is fine for 15 users; it does not scale to 500. These scripts show the shift from "click the same form repeatedly" to "define it once, run it anywhere" — the core of modern identity operations, and the single thing that separates this repo from a tutorial follow-along.
