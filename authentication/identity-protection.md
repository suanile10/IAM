# Identity Protection & Risk-Based Conditional Access

## What Identity Protection is
An **Entra ID P2** feature. Microsoft evaluates every authentication against its threat intelligence (trillions of signals) and assigns a **risk level**. It turns access control from static rules into something that reacts to live threat signals. There are two kinds of risk:

- **Sign-in risk** — the probability that *this particular sign-in* is not the legitimate account owner. A real-time judgement about one login.
- **User risk** — the probability that *the account itself is compromised* (for example, its password has appeared in a breach dump).

## The risk signals Entra scores
**Sign-in risk detections:** anonymous IP address (Tor/anonymising VPN), atypical / impossible travel, malware-linked IP, unfamiliar sign-in properties, malicious IP address, password-spray activity, Microsoft Entra threat intelligence.

**User risk detections:** leaked credentials (found in breach/paste dumps), Microsoft threat intelligence, anomalous user activity, admin-confirmed account compromise.

## The two policies built (Day 15)

### CA05 — Require MFA for risky sign-ins
Users: **All users**, exclude **break-glass** · Target: **All resources** · Condition: **Sign-in risk = High + Medium** · Grant: **Require MFA** · State: **Report-only**

**Why each option was chosen:**
- **Why sign-in risk (not user risk):** sign-in risk is a real-time signal about one login. The correct response is to challenge it *in the moment* — MFA proves it is really the user.
- **Why High *and* Medium:** catching only High misses too much; Medium is where most genuine anomalies sit (unusual location, unfamiliar device). Including Medium casts a wider but still-defensible net. **Low is left out** to avoid false positives on ordinary behaviour.
- **Why Require MFA (not Block):** a risky sign-in may still be the real user travelling. MFA lets a genuine user prove themselves and continue, while stopping an attacker who cannot pass the second factor. Blocking would generate help-desk calls for every traveller.
- **Why exclude break-glass:** a risk policy could otherwise lock out the emergency account during the exact incident when it is needed most.

### CA06 — Require password change for high-risk users
Users: **All users**, exclude **break-glass** · Target: **All resources** · Condition: **User risk = High** · Grant: **Require password change** (MFA auto-added) · State: **Report-only**

**Why each option was chosen:**
- **Why user risk here:** user risk means the account itself is probably compromised (e.g. a leaked password). A one-time MFA prompt does not fix that — forcing a **secure password change** makes the leaked credential useless.
- **Why High only (not Medium):** a forced reset is disruptive, so it is reserved for high-confidence compromise. Medium user-risk would reset too many people on weaker evidence.
- **Why Require password change (+ MFA):** MFA first proves identity, *then* the user sets a new password — **self-remediation** that automatically clears their risk once done. This depends on the user being **SSPR-registered** (set up on Day 5) — which is exactly why SSPR came first in the build order.
- **Why exclude break-glass:** same principle — never force the emergency account through a reset gate.

## Why Report-only for both
- A real High-risk event cannot be safely generated in a lab, and a misfiring risk policy could lock out or disrupt real accounts.
- **Report-only** evaluates the policy on every sign-in and **logs what *would* have happened** (visible in the sign-in logs) without enforcing it.
- This mirrors the real-world rollout pattern: pilot in report-only, review the "would-have-applied" results for false positives, then switch to **On**. Pushing a risk policy straight to enforced in production is a classic way to cause an outage.

## Why risk-based Conditional Access, not the legacy Identity Protection policies
The standalone sign-in-risk and user-risk policies inside Identity Protection are **legacy**; Microsoft recommends moving them into Conditional Access. CA keeps all access logic in one place (CA01–CA06), lets risk be **combined** with location/device/app conditions, and supports **report-only** — which the legacy policies do not.

## How this maps to Zero Trust
This is "**verify explicitly**" and "**assume breach**" in action: access decisions adapt to live risk signals instead of trusting a static rule. A normal login passes through untouched; a risky one is challenged (CA05) or automatically remediated (CA06).
