# Exercise 9 - No compliant or managed device, no sync

## Solution

Implement the sync protection policy with this flow:

1. Confirm test users have required licensing for Conditional Access and device compliance evaluation.
2. Create policy `CA - O365 Sync - Require Managed or Compliant`.
3. Include target test users and exclude break-glass.
4. Under **Target resources**, select **Office 365**.
5. Under **Conditions** > **Client apps**, include mobile apps and desktop clients used for sync.
6. Under **Grant**, require device compliance or management state according to your lab design.
7. Enable the policy.

Validate behavior:

8. Add the account to Outlook on a noncompliant or unmanaged device and observe sync failure.
9. Repeat on a compliant/managed device and confirm sync succeeds.
10. Review sign-in logs to confirm the policy decided the result.

Expected outcome:

- Office 365 sync is blocked when device trust requirements are not met.
- Sync works when the device satisfies the configured compliance/management requirement.


