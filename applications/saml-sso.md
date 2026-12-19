# Enterprise Applications & SAML Single Sign-On

## Purpose
How a third-party SaaS app lets users sign in with their Entra identity instead of a separate password — federated **single sign-on over SAML**, built and configured with Microsoft's SAML Toolkit test app.

## The concept
- **SSO** — authenticate once at Entra; reach many apps without re-entering credentials.
- **IdP (Identity Provider)** — **Entra ID**. Authenticates the user and issues a signed token.
- **SP (Service Provider)** — the app (here, the SAML Toolkit). Trusts the IdP and consumes the token.
- **SAML** — the XML standard between them. On sign-in, Entra builds a digitally **signed SAML assertion** (the user's identity + attributes) and posts it to the app's **ACS URL**; the app trusts it because it is signed by Entra's certificate.

## Enterprise applications vs app registrations
- **App registration** (Day 17) — an app identity you own/build; the **client** side.
- **Enterprise application** (Day 18) — an instance of a SaaS app integrated into the tenant; the **SP** side, where SSO, user assignment and provisioning are configured.

## The app integrated (Day 18)
**Microsoft Entra SAML Toolkit** — a free, Microsoft-hosted test SP for practising SAML SSO without a real SaaS subscription. Supports **SP-initiated SSO**.

## SAML configuration (Entra / IdP side)
**Basic SAML Configuration:**
- Identifier (Entity ID): `https://samltoolkit.azurewebsites.net`
- Reply URL (ACS): `https://samltoolkit.azurewebsites.net/SAML/Consume`
- Sign on URL: `https://samltoolkit.azurewebsites.net/`

**Attributes & Claims** (sent in the assertion) — left at defaults:
- **Unique User Identifier (Name ID)** = `user.userprincipalname` — the key claim identifying the user to the app.
- `givenname`, `surname`, `emailaddress`, `name` — supporting profile claims.
- (Note: `emailaddress` maps to `user.mail`, which may be empty for lab users; it doesn't affect SSO since Name ID uses UPN.)

**SAML signing certificate** — downloaded the Base64 certificate and copied the **App Federation Metadata URL**. This is what the SP uses to verify Entra's signature.

**The three IdP endpoints the SP needs (section 4):**
- **Login URL** — where users are sent to sign in.
- **Microsoft Entra Identifier** (`https://sts.windows.net/{tenant}/`) — Entra's entity ID / token issuer.
- **Logout URL** — single sign-out endpoint.

## User assignment (access control)
Assigned the user **Sunil Lama Tamang** to the app under **Users and groups**. **Only assigned users can sign in** through the app — the access-control layer on top of the technical integration. Unassigned users are refused even with valid credentials.

## The SAML handshake (SP-initiated)
1. User goes to the app (SP) and tries to sign in.
2. The SP redirects the user to **Entra (IdP)** with a SAML authentication request.
3. Entra authenticates the user (and applies any **Conditional Access** — this is where CA01–CA06 plug in).
4. Entra returns a **signed SAML assertion** to the app's ACS URL.
5. The app validates the signature against Entra's certificate and signs the user in.

## Note on testing
A full live test requires configuring the **SP side** on `samltoolkit.azurewebsites.net` (registering and pasting the IdP URLs + certificate). The **Entra-side configuration — the IAM engineer's actual responsibility — is complete** and documented here.
