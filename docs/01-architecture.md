# Architecture

**Status:** 🟢 Day 7 complete — Week 1 closed
**SC-300 domain:** Implement and manage user identities

![Himlen AB Entra ID architecture](screenshots/architecture.svg)

## Overview
Himlen AB runs a single **Microsoft Entra ID (Workforce)** tenant on an **Entra ID P2** trial. The design follows two principles the role is built around: **least privilege** and **self-service**.

## Identities
- **15 users** across 5 departments (IT, Finance, Store, HR, Contractors), each with an Entra ID P2 license and usage location Sweden.
- **2 admin accounts:** the Global Administrator, and a **break-glass** emergency admin held in reserve (to be excluded from Conditional Access in Week 2 so a bad policy can never lock everyone out).

## Groups
- **IT-Admins** — assigned membership (a curated admin list).
- **Finance-Dept · Store-Staff · Contractors** — dynamic membership driven by the `department` attribute, so they maintain themselves as people join or move.

## Delegation (least privilege)
Five **administrative units**, one per department, each with a **scoped User Administrator** who can manage only that unit:

| Administrative unit | Scoped admin |
|---|---|
| IT | Anna Lindqvist |
| Finance | Karin Svensson |
| Store Staff | Maja Persson |
| HR | Henrik Larsson |
| Contractors | Johan Berg (IT Support) |

No account below Global Admin holds tenant-wide user management, so a compromised department admin cannot reach other departments.

## Authentication
- **Self-Service Password Reset** enabled (Email method), piloted on Finance then validated tenant-wide.
- The tenant uses the modern **converged authentication methods policy** (passwordless-first), with Email as the reset-capable method.

## Next (Week 2 — Conditional Access)
Require MFA, block legacy authentication, and add device/location conditions — with the break-glass account excluded from every policy.
