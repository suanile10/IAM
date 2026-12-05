# Administrative Units & RBAC

**Status:** 🟢 Day 4 complete
**SC-300 domain:** Implement and manage user identities

## Department administrative units (scoped delegation)
Each department has an administrative unit with a scoped **User Administrator** who can manage only that unit's members — least privilege instead of tenant-wide admin.

| Administrative Unit | Members | Scoped User Administrator |
|---|---|---|
| IT | Anna Lindqvist, Erik Johansson, Johan Berg | Anna Lindqvist (IT Administrator) |
| Finance | Karin Svensson, Lars Nilsson, Sofia Andersson | Karin Svensson (Finance Manager) |
| Store Staff | Maja, Oskar, Elin, Nils, Linnea | Maja Persson (Store Manager) |
| HR | Henrik Larsson, Ida Eriksson | Henrik Larsson (HR Manager) |
| Contractors | Per Dahl, Sara Holm | Johan Berg (IT Support — manages external accounts) |

## Why this matters
A department head manages only their own team — not the whole tenant. Versus a tenant-wide User Administrator, this limits blast radius: a mistaken or compromised Store Manager account can't touch IT or Finance identities.

## Restricted-management AUs (noted, not used)
A *restricted management* AU locks members so even tenant-wide admins can't modify them — for protecting break-glass, executive, or service accounts. Not used here, since this is delegation, not lockdown.