# Consent Framework & App Governance

## Purpose
How users and admins grant apps access to data, and how to govern it so an over-permissioned or malicious app can't quietly gain standing access — closing the **consent-phishing** attack path.

## The consent model
- **User consent** — users self-approve low-risk delegated permissions for an app.
- **Admin consent** — required for high-privilege or **application** permissions; granted tenant-wide by an admin only.
- **Delegated vs application** (from Day 17): delegated = the app acts on behalf of a user; application = the app acts as itself, always admin-consent.

## The threat: illicit consent grants (consent phishing)
An attacker registers a malicious app and tricks a user into consenting to it (a fake "sign in with Microsoft" prompt). Once consented, the app holds a **refresh token** and standing delegated access to the user's mail/files — no password needed, and it **survives password resets**. Over-permissioned *legitimate* apps are the same risk by accident. Controlling consent is the defense.

## Control 1 — Restrict user consent
**Enterprise applications → Consent and permissions → User consent settings**
- Set to **"Allow user consent for apps from verified publishers, for selected permissions."**
- **Effect:** users can self-consent only to permissions classified **low-impact**, and only for apps from **verified publishers** or registered in this org. Everything else is blocked and routes to admin.
- **Alternatives:** *Do not allow user consent* (strictest — all consent is admin-only); *Let Microsoft manage* (Microsoft's managed baseline). The dangerous "allow unrestricted" posture was avoided — that is what attackers rely on.

## Low-impact permission classification
With the verified-publisher option, **"low-impact"** defines the permissions users may still self-consent to. In this lab **none were classified**, so every consent beyond that routes to admin — the stricter posture. To let users self-serve the benign scopes, classify `openid`, `profile`, `email`, `User.Read`, `offline_access` as low-impact (Permission classifications tab).

## Control 2 — Admin consent workflow
**Consent and permissions → Admin consent settings**
- **"Users can request admin consent"** = Yes.
- **Reviewers:** one user (admin) selected; **email notifications** on; **expiration reminders** on; requests **expire after 30 days**.
- **Effect:** when a user needs an app that requires admin consent, they submit a **request routed to a reviewer** — instead of a dead end, and instead of handing out admin rights to get apps approved. Governed, notified, time-bound, auditable.

## Why this matters for least privilege
Consent is how apps accumulate access. Left open, every user is a path to tenant data. Restricting user consent and routing the rest through a reviewed workflow means app access is granted **deliberately, by the right person, on record** — the application-layer equivalent of the least-privilege model applied to users and admins earlier in the lab.
