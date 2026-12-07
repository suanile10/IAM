# Licensing

**Status:** 🟢 Day 6 complete
**SC-300 domain:** Implement and manage user identities

## Tenant licensing
This lab runs on a **Microsoft Entra ID P2** 30-day trial (25 licenses). All 15 Himlen AB users are assigned a P2 license (set in bulk by `automation/New-BulkUsers.ps1`).

## What each tier unlocks (why P2 is required here)
| Capability | Free | P1 | P2 |
|---|:--:|:--:|:--:|
| Users, groups, basic cloud sign-in | ✅ | ✅ | ✅ |
| Dynamic groups · administrative units | | ✅ | ✅ |
| Conditional Access | | ✅ | ✅ |
| Self-service password reset (full) | | ✅ | ✅ |
| Identity Protection (risk-based policies) | | | ✅ |
| Privileged Identity Management (PIM) | | | ✅ |
| Access reviews · entitlement management | | | ✅ |

The project needs **P2** because Week 3 (Identity Protection) and Week 4 (PIM, access reviews, access packages) are P2-only. Week 1's dynamic groups and administrative units need **P1**, which P2 includes.

## How licenses are assigned
In bulk via `Set-MgUserLicense` in `automation/New-BulkUsers.ps1`, after setting each user's **usage location** (a prerequisite for any license assignment).

## Note
The P2 trial lasts 30 days. For a permanent lab, the Microsoft 365 E5 Developer tenant includes P2.
