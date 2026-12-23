# Himlen AB Identity Lab — A Plain-English Build Journal

*What I built, why it matters, and the mistakes I made (and fixed) along the way — written so anyone can follow, even without an IT background.*

---

## The big picture, with no jargon

Picture a company's computer systems as a **big building full of locked rooms**. Payroll is in one room, customer data in another, the break room is open to everyone. Every employee needs into *some* rooms but not others. Somebody has to decide **who gets which keys, how people prove they really are who they say they are, and what happens when someone loses a key.**

That "somebody" is an **Identity and Access Management (IAM) engineer**. This project is me doing exactly that job — building the digital locks, keys, and rules for a pretend 50-person Swedish retailer I named **Himlen AB**, using the same cloud identity system real companies use: **Microsoft Entra ID**.

It is all built in a safe practice environment with made-up employees, so nothing real was ever at risk. The point is to *prove I can do the job* — and to document it the way a professional would.

---

## Meet Himlen AB

A small retailer with about 15 staff across five teams: **IT** (who run the systems and hold the most powerful keys), **Finance**, **Store**, **HR**, and two external **Contractors** who should only ever have temporary, limited access. Real companies look exactly like this, which is what makes the security decisions realistic instead of random.

---

## WEEK 1 — Who exists, and what they can be

### Day 0 — Setting up the workshop
I rented the "building" (created a Microsoft Entra **tenant**), switched on the premium toolset (a trial of **Entra ID P2**), installed a way to do work with code (Microsoft Graph PowerShell), and created a public **GitHub** page to track everything.
- **Mistake:** the P2 trial wouldn't switch on. **Lesson:** new accounts are throttled for a day or two to stop fraud — patience, not force.
- **Mistake:** the code tool logged into my *personal* account. **Lesson:** always tell the tool which company to use.

### Day 1 — Getting oriented
Confirmed I was the top administrator and toured the building. **Lesson:** Microsoft keeps moving the menus, so I learned to use the search bar instead.

### Day 2 — Hiring the staff
Created all 15 employees with a **script** instead of 15 manual forms. **Why it matters:** turning a repetitive chore into a one-click script is what makes a real engineer, not a tutorial-follower.

### Day 3 — Sorting people into teams
Made security groups — some hand-written, some **smart/dynamic** lists that fill themselves from a rule (e.g. "anyone in Finance"). Smart lists stop people keeping access they no longer need.

### Day 4 — Handing out *limited* master keys
Gave each department head a key that opens **only their own team's rooms** — "least privilege." If a Store Manager's account is hacked, the attacker can't reach Finance or IT. This is the number-one principle in modern security.

### Day 5 — Letting people reset their own passwords
Set up self-service password reset so staff don't have to call IT. This day fought back hard — Microsoft now pushes passwordless sign-in and hides the old options — but I diagnosed it and got a real reset working. **Key lesson:** a *sign-in* method (like a passkey) is not the same as a *reset* method (like email).

### Days 6–7 — Documenting and drawing it
Wrote up the licensing and automation, then drew a single **architecture diagram** of the whole setup. Week 1 complete: the identity foundation built, automated, and documented.

---

## WEEK 2 — The rules that actually enforce security

Week 1 built *who exists and what they can be*. Week 2 built **the rules that decide, at every single sign-in, whether to let someone in** — Microsoft's engine for this is **Conditional Access**, and it is the heart of the job I'm aiming for.

Before touching any rule, I built a safety hatch: a **break-glass account** — an emergency admin that every policy deliberately *ignores*. Conditional Access is powerful enough to lock everyone out of the company (including me), so you always keep one account that can't be locked out. I'd end up needing it, too.

Then I built the three policies almost every organization starts with:
- **Require MFA for everyone** — a second proof of identity on every login. I tested it by signing in as a normal employee and watching the system force them to set up MFA.
- **Block legacy authentication** — old mail protocols that can't do MFA are how most password-spray attacks sneak in. Blocking them closes that door.
- **Block access from outside Sweden** — the company only operates in Sweden, so sign-ins from other countries are simply refused.

I also piloted a *stricter* rule — **phishing-resistant MFA for admins** — but set it to "report-only," which watches and logs what *would* happen without actually enforcing it. That's how you safely roll out a tough policy before everyone is ready for it.

Week 2 is also where I made — and fixed — my most instructive mistakes. **Twice** I built a "block" rule too broadly and accidentally locked a normal user out of signing in entirely. Both times the fix taught the same lesson: a block rule must be **scoped tightly** — to the right apps, the right locations, the right direction — or it blocks everything. Catching and fixing those live, with the break-glass account as my safety net, is exactly the real-world judgement the job needs. Finally, I exported every policy to a file so the whole configuration is documented **"as code"** — something an auditor or a new teammate could read in minutes.

---

## WEEK 3 - Risky sign-ins, apps and visitors

I added rules that react to suspicious logins, then tested them by signing in through the Tor anonymity network. The sign-in was blocked for coming from abroad and also flagged as risky, so I investigated it and cleared it.

Next came apps: I registered one, set up single sign-on for another (configured on the Microsoft side), and limited which apps users can give access to. Finally I invited a guest, kept guests out of the admin pages, and wrote a script that finds forgotten guest accounts.

---

## My mistakes, collected (lessons learned)

1. **New accounts are throttled** — premium trials can take a day to switch on.
2. **Always name the tenant** in automation — and use the *right* one (Himmel vs Himlen caught me out).
3. **Use the search bar**, not the menus — Microsoft moves things.
4. **Automate repetitive work** — a script beats clicking the same form 15 times.
5. **Least privilege everywhere** — give the smallest key that does the job.
6. **Sign-in methods are not reset methods.**
7. **Build the safety net (break-glass) before the dangerous tools (Conditional Access).**
8. **A "block" rule with no tight scope blocks everything** — scope it to the exact apps, locations, and direction.
9. **Pilot strict rules in "report-only"** before enforcing them.
10. **Little technical gotchas matter** — quote your IDs, and use the right version of your tools.

*(The full day-by-day troubleshooting log lives in `docs/LESSONS-LEARNED.md`.)*

---

## What this project proves about me

In two weeks I built a company's identity system from scratch, automated the repetitive parts with code, delegated admin rights safely, set up self-service password reset, and stood up a full set of Zero Trust access policies — **and** I diagnosed and fixed real failures at every stage, with a safety net in place for when a policy went too far.

In plain terms: **I can be trusted to hold a company's keys, decide who gets which ones, enforce the rules that keep attackers out, and keep the whole thing tidy, documented, and recoverable — even when the tools don't cooperate.**
