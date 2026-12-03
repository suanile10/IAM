# Users & Groups

**Status:** 🟢 Users created (Day 2) · 🔲 Groups planned (Day 3)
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
_To be documented on Day 3 — assigned security groups (`Finance-All`, `IT-Admins`, `Store-Staff`) and a dynamic group driven by the `department` attribute._
