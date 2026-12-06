# Self-Service Password Reset (SSPR)

**Status:** 🟢 Day 5 complete
**SC-300 domain:** Implement authentication and access management

## Objective
Let users reset their own forgotten password without calling IT, after verifying their identity with a registered method. Piloted on a group, then validated end-to-end.

## What was configured
- **Enabled SSPR** — piloted on the `Finance-Dept` group, then widened to **All** to validate.
- **Reset methods:** Email enabled. SMS and security questions were unavailable (this tenant runs the converged authentication methods policy, which retires security questions and had SMS disabled).
- **Methods required to reset:** 1.
- **Registration:** users required to register at next sign-in.

## End-to-end test — user: Sofia Andersson
1. Registered a reset email. ![register reset email](../docs/screenshots/sspr-01-register-reset-email.png)
2. Security info set up complete (Authenticator + Email). ![registration complete](../docs/screenshots/sspr-02-registration-complete.png)
3. Ran the reset at `aka.ms/sspr`, chose Email verification. ![choose reset method](../docs/screenshots/sspr-03-reset-choose-method.png)
4. Received the email verification code. ![email code](../docs/screenshots/sspr-04-email-verification-code.png)
5. Set a new password (shown as "strong"). ![set new password](../docs/screenshots/sspr-05-set-new-password.png)
6. **Password reset succeeded.** ![reset success](../docs/screenshots/sspr-06-reset-success.png)
7. Confirmation notification email received. ![reset notification](../docs/screenshots/sspr-07-reset-notification-email.png)

## Troubleshooting (problem → fix)
- **"Contact your administrator"** → user not in SSPR scope / settings not yet propagated. *Fix:* widened scope to All and waited for propagation.
- **"You haven't registered for password reset"** → the account only had passkey / Authenticator (sign-in methods), not a reset-capable method. *Fix:* registered **Email**.
- **Registration only offered Authenticator/passkey** → modern converged policy is passwordless-first; security questions retired, SMS disabled. *Fix:* used **Email**, which was enabled.

## Key lesson
In modern Entra, **sign-in methods (passkey, Authenticator) are not the same as reset methods (email, phone)**. SSPR only works when a reset-capable method is both *enabled in the policy* and *registered on the user*.
