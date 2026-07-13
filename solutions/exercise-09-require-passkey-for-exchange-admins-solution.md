# Exercise 9 – Require passkey for Exchange Administrators

## Solution

Build the control like this:

1. Assign `superman` the **Exchange Administrator** role.
2. Make sure `superman` has a registered passkey or FIDO2 security key.
3. Create or use an authentication strength that requires passkey or FIDO2 methods.
4. Create a new CA policy targeting users with the **Exchange Administrator** role.
5. Select the required cloud apps or privileged workflows.
6. Under **Grant**, require the selected authentication strength that enforces FIDO2 or passkey usage.
7. Enable the policy and test sign-in.
8. Try a weaker method and confirm that it does not satisfy the configured authentication strength.
