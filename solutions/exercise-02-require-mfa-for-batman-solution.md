# Exercise 2 – Require MFA for Batman only

## Solution

Use this exact policy build and validation flow:

1. Go to **Protection** > **Conditional Access** > **Policies** and select **New policy**.
2. Name the policy `CA - Require MFA - Batman`.
3. Under **Users**, include `batman` and exclude your break-glass account.
4. Under **Target resources**, select **All resources (formerly All cloud apps)**.
5. Under **Grant**, select **Grant access** and **Require multifactor authentication**.
6. Enable the policy.

Validate behavior:

7. Sign in as `batman` on `portal.office.com` and confirm MFA is required.
8. Sign in as `batman` on `portal.azure.com` and confirm MFA is required there too.
9. Sign in as the break-glass account on `portal.office.com` and confirm this CA policy is not applied.
10. Sign in as the break-glass account on `portal.azure.com` and note the result.
11. If break-glass is still prompted for MFA on `portal.azure.com`, this is expected due to Microsoft's mandatory MFA for Azure management sign-ins, which is independent of your tenant CA exclusion.

Expected outcome:

- `batman` is challenged with MFA on both portals due to your CA policy.
- Break-glass is excluded from your CA policy, but can still face Microsoft-managed MFA requirements on Azure management portals.
