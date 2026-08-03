# Exercise 2 - Require MFA for Batman only

## Solution

Use this exact policy build and validation flow:

1. Go to **Protection** > **Conditional Access** > **Policies** and select **New policy**.
2. Name the policy `CA - Require MFA - Batman`.
3. Under **Users**, include `batman` and exclude your break-glass account.
4. Under **Target resources**, select **All resources (formerly All cloud apps)**.
5. Under **Grant**, select **Grant access** and **Require multifactor authentication**.
6. Enable the policy.

Validate behavior:

7. Scenario 1 - Batman to office.com:
	- Sign in as `batman` at `https://portal.office.com`.
	- Expected: MFA prompt appears because `batman` is in scope of `CA - Require MFA - Batman`.
8. Scenario 2 - Batman to portal.azure.com:
	- Sign in as `batman` at `https://portal.azure.com`.
	- Expected: MFA prompt appears for the same policy reason.
9. Scenario 3 - Break-glass to office.com:
	- Sign in as break-glass at `https://portal.office.com`.
	- Expected: This CA policy does not apply because break-glass is excluded.
10. Scenario 4 - Break-glass to portal.azure.com:
	- Sign in as break-glass at `https://portal.azure.com`.
	- Expected: Your CA policy is excluded, but MFA can still be required by Microsoft's mandatory MFA for Azure management sign-ins.
11. Compare sign-in log details with scope/exclusions to confirm what was enforced by your policy versus Microsoft-managed controls.

Expected outcome:

- `batman` is challenged with MFA on both portals due to your CA policy.
- Break-glass is excluded from your CA policy, but can still face Microsoft-managed MFA requirements on Azure management portals.


