# Exercise 2 – Require MFA for Batman only

## Solution

Build the policy like this:

1. Go to **Protection** > **Conditional Access** > **Policies**.
2. Create a new policy named `CA - Require MFA - Batman`.
3. Under **Users**, include `batman` and exclude your break-glass account.
4. Under **Target resources**, select **All cloud apps**.
5. Under **Grant**, select **Grant access** and **Require multifactor authentication**.
6. Enable the policy.
7. Sign in as `batman` on `portal.office.com` and confirm that MFA is required.
8. Sign in as `batman` on `portal.azure.com` and confirm that MFA is required there as well.
9. Sign in as the break-glass account on `portal.office.com` and confirm that this Conditional Access policy does not apply.
10. Sign in as the break-glass account on `portal.azure.com` and note the result carefully.
11. If the break-glass account is prompted for MFA on `portal.azure.com`, this is expected. Microsoft now enforces mandatory MFA for Azure management sign-ins, including the Azure portal and Microsoft Entra admin center, and this requirement also applies to break-glass accounts even when they are excluded from your own Conditional Access policy.
