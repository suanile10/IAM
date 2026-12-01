# Automation — Microsoft Graph PowerShell

**Status:** 🔲 Planned — added on their respective days

Operational scripts built against the **Microsoft Graph PowerShell SDK**. Each solves a real IAM task and is added on the day it's used, so the commit history shows the work being built incrementally.

| Script | Purpose | Day |
|---|---|---|
| `New-BulkUsers.ps1` | Create users from a CSV (onboarding automation) | Day 6 |
| `Get-CAPolicyReport.ps1` | Export all Conditional Access policies to JSON + a readable table | Day 14 |
| `Get-StaleGuests.ps1` | Find guest accounts with no recent sign-in (offboarding hygiene) | Day 21 |
| `Export-PIMRoleAssignments.ps1` | Report eligible vs active privileged roles (least-privilege audit) | Day 27 |

## Connecting
```powershell
Connect-MgGraph -TenantId <tenant-id> -Scopes "User.ReadWrite.All","Group.ReadWrite.All","Directory.Read.All"
```
Sign in with the organizational Global Admin account. Verify with `Get-MgContext` (TenantId must match the lab tenant).
