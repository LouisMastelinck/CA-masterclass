# Exercise 4 – Register SMS, then block SMS for Batman

## Solution

Work through the scenario like this:

1. Make sure Exercise 3 is complete and that `batman` has an SMS method registered.
2. Go back to **Authentication methods** > **Policies**.
3. Disable SMS or remove its assignment for the relevant user scope.
4. Save the change.
5. Sign out as `batman`.
6. Sign back in as `batman` to a cloud app protected by MFA.
7. Confirm that the phone number is still visible in **Security info**.
8. Confirm that SMS can no longer be used as a valid MFA method for sign-in.
9. Write down your conclusion: registration data can still exist even when the method is no longer allowed for authentication.
