# Exercise 4 - Register SMS, then block SMS for Batman

## Solution

Work through the behavior change like this:

1. Confirm Exercise 3 is complete and `batman` has SMS registered in **Security info**.
2. Go to **Protection** > **Authentication methods** > **Policies** > **SMS**.
3. Disable SMS for the user scope that contains `batman` (or remove that scope from SMS assignment).
4. Save the configuration.
5. Sign out `batman` and start a fresh sign-in to an app where MFA is required.
6. When prompted for MFA, verify SMS is no longer offered as an allowed method.
7. Open **Security info** for `batman` and confirm the phone number registration may still be present.

Expected outcome:

- SMS registration data can remain visible in profile/security info.
- SMS is no longer accepted by policy as an authentication method for sign-in.
- Method registration and method allowance are separate controls.

