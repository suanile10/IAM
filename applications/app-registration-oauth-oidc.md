# App Registrations, OAuth 2.0 & OpenID Connect

## Purpose
How an application gets an identity in Entra and is authorized to call APIs on a user's behalf — the **OAuth 2.0** (authorization) and **OpenID Connect** (authentication) model, demonstrated with a registered app and a live token.

## The two protocols
- **OAuth 2.0 = authorization** — "what is this app allowed to do?" Delegated access to an API.
- **OpenID Connect (OIDC) = authentication** — "who is this user?" A thin identity layer *on top of* OAuth that adds the **ID token**.

## The four roles
- **Resource owner** — the user who owns the data.
- **Client** — the app requesting access (our `Himlen-OIDC-Demo` registration).
- **Authorization server** — **Entra ID** (issues tokens, handles consent).
- **Resource server** — the API holding the data (**Microsoft Graph**).

## The three tokens
- **Access token** — a bearer token the app sends to the API; carries the granted **scopes** (`scp`) and **audience** (`aud`). Short-lived (~1 hour).
- **ID token** — OIDC only; proves who the user is via identity claims (`name`, `preferred_username`). Issued to the app, not the API.
- **Refresh token** — used to obtain new access tokens without re-prompting the user.

## The app registration (built Day 17)
- **Name:** `Himlen-OIDC-Demo`
- **Account type:** Single tenant (this org only) — least exposure.
- **Redirect URI:** `https://jwt.ms` (Web) — a token-inspection endpoint for testing.
- **Application (client) ID / Directory (tenant) ID** — the app's and tenant's identifiers (public, safe to record).
- **Client secret** — a confidential credential; stored as a placeholder `<CLIENT_SECRET>` here and **never committed to Git**.
- **API permissions (delegated, Microsoft Graph):** `openid`, `profile`, `email`, `User.Read` — none require admin consent (low privilege; a user can self-consent).

## Delegated vs application permissions
- **Delegated** — the app acts **on behalf of a signed-in user**; effective access = the intersection of the app's scopes and the user's own rights.
- **Application** — the app acts **as itself** (no user), e.g. a daemon/background service; always requires admin consent. Least privilege matters most here.

## Consent
- **User consent** — for low-privilege scopes, each user approves the app's access themselves at first sign-in.
- **Admin consent** — a Global Admin approves once for the whole tenant (the "Grant admin consent" button); required for high-privilege scopes.
- **Over-permissioned apps** are a real attack surface — an app granted more than it needs is a liability. (Governing this is Day 19.)

## The live flow (verified in Graph Explorer)
1. Signed into **Graph Explorer** with the Himlen admin account — this ran the **authorization-code + consent** flow; the tenant switched from **"Sample"** to **Himlen AB**.
2. Ran `GET https://graph.microsoft.com/v1.0/me` — returned **200 OK** with the real user profile, proving the access token worked against Graph.
3. Inspected the token in the **Access token** tab (a long JWT). Its key claims: `aud` = Microsoft Graph (which API the token is for), `scp` = the granted scopes, `name` / `preferred_username` = identity (OIDC), `iss` = the Entra tenant issuer.

## Note: jwt.ms was down during the session
jwt.ms (Microsoft's token decoder) returned "Error 403 — web app stopped." The token was inspected directly in Graph Explorer's **Access token** tab instead — jwt.ms is only a convenience for decoding, not required to complete the flow.
