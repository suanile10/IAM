# Users & Groups

**Status:** 🟢 Users created (Day 2) · 🟢 Groups created (Day 3)
**SC-300 domain:** Implement and manage user identities

## Users — Himlen AB
Created with `automation/New-BulkUsers.ps1`. Every user has **usage location = Sweden** and a **Microsoft Entra ID P2** license. Passwords are not recorded here.

| Display name | Department | Job title |
|---|---|---|
| Anna Lindqvist | IT | IT Administrator |
| Erik Johansson | IT | Systems Engineer |
| Johan Berg | IT | IT Support Technician |
| Karin Svensson | Finance | Finance Manager |
| Lars Nilsson | Finance | Accountant |
| Sofia Andersson | Finance | Payroll Specialist |
| Maja Persson | Store | Store Manager |
| Oskar Karlsson | Store | Sales Associate |
| Elin Gustafsson | Store | Sales Associate |
| Nils Pettersson | Store | Warehouse Lead |
| Linnea Olsson | Store | Cashier |
| Henrik Larsson | HR | HR Manager |
| Ida Eriksson | HR | HR Coordinator |
| Per Dahl | Contractors | IT Consultant |
| Sara Holm | Contractors | Marketing |

Plus two admin accounts: the **Global Administrator** and a **break-glass** emergency admin (to be excluded from Conditional Access in Week 2).

## Groups
Created with `automation/New-Groups.ps1`. Dynamic groups auto-populate from the `department` attribute (a Microsoft Entra ID P2 feature).

| Group | Type | Membership |
|---|---|---|
| IT-Admins | Assigned | Anna Lindqvist, Erik Johansson, Johan Berg |
| Finance-Dept | Dynamic | `user.department -eq "Finance"` → 3 users |
| Store-Staff | Dynamic | `user.department -eq "Store"` → 5 users |
| Contractors | Dynamic | `user.department -eq "Contractors"` → 2 users |
