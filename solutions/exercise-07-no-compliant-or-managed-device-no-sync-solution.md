# Exercise 7 – No compliant or managed device, no sync

## Solution

Implement the policy like this:

1. Make sure the test user has the required license.
2. Create a new CA policy named `CA - O365 Sync - Require Managed or Compliant`.
3. Include the target test users.
4. Under **Target resources**, select **Office 365**.
5. Under **Grant**, require device compliance or the management state used in your lab.
6. Enable the policy.
7. Add the account to Outlook and observe the sync behavior.
8. Confirm that Office 365 sync is blocked on devices that do not meet the configured device trust requirement.
9. Compare the outcome on a compliant device versus a noncompliant or unmanaged device.
