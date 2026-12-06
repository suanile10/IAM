# Himlen AB Identity Lab — A Plain-English Build Journal

*What I built, why it matters, and the mistakes I made (and fixed) along the way — written so anyone can follow, even without an IT background.*

---

## The big picture, with no jargon

Picture a company's computer systems as a **big building full of locked rooms**. Payroll is in one room, customer data in another, the break room is open to everyone. Every employee needs into *some* rooms but not others. Somebody has to decide **who gets which keys, how people prove they really are who they say they are, and what happens when someone loses a key.**

That "somebody" is an **Identity and Access Management (IAM) engineer**. This project is me doing exactly that job — building the digital locks, keys, and rules for a pretend 50-person Swedish retailer I named **Himlen AB**, using the same cloud identity system real companies use: **Microsoft Entra ID**.

It is all built in a safe practice environment with made-up employees, so nothing real was ever at risk. The point is to *prove I can do the job* — and to document it the way a professional would, so an employer sees not just the result, but the thinking.

---

## Meet Himlen AB

A small retailer with about 15 staff across five teams:
- **IT** — the people who run the systems (and hold the most powerful keys)
- **Finance** — payroll and money
- **Store** — shop-floor staff
- **HR** — people and hiring
- **Contractors** — two outside freelancers who should only ever have temporary, limited access

Real companies look exactly like this, which is what makes the security decisions realistic instead of random.

---

## Day 0 — Setting up the workshop

Before any real work, I rented the "building" (created a Microsoft Entra **tenant** — a company's private identity space), switched on the premium toolset (a 30-day trial of **Entra ID P2**, which unlocks the advanced security features), installed a way to do work with code (Microsoft Graph PowerShell), and created a public **GitHub** page to track everything day by day — like a builder's logbook an employer can flip through.

**Mistake #1 — the premium toolset would not switch on.** The "Activate" button for P2 was greyed out.
**Lesson:** Microsoft deliberately throttles brand-new accounts for 24–48 hours to prevent fraud. Once the account had aged a day and I added a billing profile, it activated. *Patience was the fix, not force.*

**Mistake #2 — the code tool logged into the wrong account.** When I connected PowerShell, it signed in as my *personal* Microsoft account instead of the company one, and nothing worked.
**Lesson:** always tell the tool exactly which company ("tenant") to use. Adding the Tenant ID fixed it instantly.

---

## Day 1 — Getting oriented

I confirmed I was the top administrator ("Global Administrator") of the building, and walked every floor so I knew where things lived — users, groups, security policies, sign-in logs.

**Lesson:** Microsoft constantly rearranges the menus, so clicking around to find a feature is a waste of time. The reliable trick is the **search bar at the top** — type the feature's name and go straight to it. Small thing, big time-saver.

---

## Day 2 — Hiring the staff (creating the users)

I created the 15 employees, each with a name, a department, a job title, and a licence. Instead of typing 15 forms by hand, I wrote a small **script** — a set of instructions the computer runs — that created them all in one go.

**Why it matters:** doing 15 by hand is fine; doing 500 by hand is a nightmare and full of typos. Turning a manual chore into a one-click script is exactly what makes an IT team faster — and it is the single thing that separates a real engineer's portfolio from a "I followed a tutorial" one.

---

## Day 3 — Sorting people into teams (groups)

I put people into groups — like team lists, but for security. Two kinds:
- **Assigned groups:** a list I write by hand (e.g. "IT Admins").
- **Dynamic groups:** a *smart* list that fills itself. I set a rule like "anyone whose department is Finance," and the system keeps it up to date automatically — so when a new Finance hire appears, they join instantly and nobody forgets to add them.

**Why it matters:** smart, self-updating groups are how real companies avoid the classic security hole of people keeping access long after they have changed roles.

---

## Day 4 — Handing out *limited* master keys (the "least privilege" day)

This is the heart of the job. Instead of giving the Store Manager a master key to the whole building, I gave her a key that opens **only the Store rooms**. Each department got its own "administrative unit" (a box containing just that team), and each department head became an admin of **only their own box.**

**Why it matters:** if the Store Manager's account is ever hacked, the attacker can only reach Store accounts — not Finance, not IT. This "least privilege" idea (give the smallest access that still gets the job done) is the number-one principle in modern security, and it is precisely the job I am aiming for.

I also learned about a stricter version — a "restricted" box that *even the master key cannot open* — used to protect VIP accounts like executives or emergency admin logins.

---

## Day 5 — Letting people reset their own passwords (the messy day)

The goal: let employees reset their own forgotten password instead of phoning IT — after proving who they are with a code sent to their phone or email. It saves companies real money, because password resets are one of the most common helpdesk calls.

This is the day everything fought back, and honestly it taught me the most.

**What went wrong, in order:**
1. First reset attempt: **"Contact your administrator."** The user was not being counted as "allowed."
2. I tried to use security questions — they never appeared. **Microsoft has retired security questions** from modern setups.
3. I tried phone/text — that option was missing too, because **text messages (SMS) were switched off** in the security policy.
4. The system kept pushing the **Microsoft Authenticator app and "passkeys."** I registered those, but the reset *still* failed with **"you haven't registered for password reset."**

**The key realisation:** a **passkey or the Authenticator app is a way to *sign in* — not a way to *reset* a password.** Those are two different things. A password reset needs a *reset-friendly* method such as **email or text**.

**How I fixed it:**
- Switched on **Email** as the reset method.
- Widened the pilot so the test user was definitely included, and waited for the settings to take effect (they do not apply instantly).
- Registered an email on a clean test user (**Sofia**), then ran the reset — she received an emailed code, set a new password, and saw **"Your password has been reset."** Screenshots of every step are in the `docs/screenshots/` folder.

**Why this mess is actually good for my portfolio:** anyone can follow a tutorial when it works. Being able to say *"modern Microsoft identity is passwordless-first; sign-in methods and reset methods are different things; here is how I diagnosed and worked around it"* is exactly the real-world problem-solving an employer wants to see.

---

## My mistakes, collected (lessons learned)

1. **New accounts are throttled** — premium trials can take a day to switch on. Patience, not force.
2. **Always name the tenant** in automation, or it logs into the wrong account.
3. **Use the search bar**, not the menus — Microsoft moves things constantly.
4. **Automate repetitive work** — a script beats clicking the same form 15 times.
5. **Least privilege everywhere** — give the smallest key that does the job.
6. **Sign-in methods are not reset methods** — passkeys and apps are for logging in; email and phone are for resetting.
7. **Settings take time to apply** — "it's broken" is often "it hasn't propagated yet."

---

## What this project proves about me

By the end of the first week I had built a company's identity system from scratch, created and licensed its staff with code, organised them with self-updating groups, delegated admin rights safely using least privilege, and set up self-service password reset — including diagnosing and fixing real failures along the way. Every step is logged, screenshotted, and explained.

In plain terms: **I can be trusted to hold a company's keys, decide who gets which ones, and keep the whole thing tidy, documented, and secure — even when the tools do not cooperate.**
