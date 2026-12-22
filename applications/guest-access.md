# Guest (B2B) Access

**Status:** Day 20 complete

## What was configured
| Control | Setting | Why |
|---|---|---|
| Guest user access | Most restrictive (own directory objects only) | Guests have no need to browse staff or groups |
| Guest invite settings | Only specific admin roles can invite | Stops uncontrolled invitations |
| Guest account | External Consultant, Department = Contractors | Joins the Contractors dynamic group for the access review |
| CA07 | Block guests from Microsoft Admin Portals | CA01 already requires MFA, so this adds a new limit |
| Cross-tenant access | Reviewed defaults, unchanged | Applies to other Microsoft Entra organizations only |

## Test
Accepted the invitation, set up MFA, then opened the admin center as the guest. Access was blocked.