# Conditional Access - Policy Report

_Generated 2026-12-15 from the live tenant via Microsoft Graph._

| Policy | State | Include | Exclude | Grant |
|---|---|---|---|---|
| CA01 - Require MFA for all users | enabled | All | 2c44a159-6af4-4e06-8eaa-79b573736b08, 31944053-04b8-4fd1-92c1-918944981f53 | mfa + strength:  |
| CA02 - Block legacy authentication | enabled | All | 2c44a159-6af4-4e06-8eaa-79b573736b08, 31944053-04b8-4fd1-92c1-918944981f53 | block + strength:  |
| CA03 - Block access from outside allowed countries | enabled | All | 2c44a159-6af4-4e06-8eaa-79b573736b08, 31944053-04b8-4fd1-92c1-918944981f53 | block + strength:  |
| CA04 - Require phishing-resistant MFA for admins | enabledForReportingButNotEnforced | 62e90394-69f5-4237-9190-012177145e10 | 2c44a159-6af4-4e06-8eaa-79b573736b08 |  + strength: Phishing-resistant MFA |
