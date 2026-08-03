# Exercise 1 - Authentication methods baseline

## Solution

Use this baseline configuration path:

1. Open **Microsoft Entra admin center**.
2. Go to **Protection** > **Authentication methods** > **Policies**.
3. Open **Passkey (FIDO2)** and set it to **Enable**, scoped to **All users**.
4. Open **SMS** and set it to **Enable**, scoped to **All users**.
5. Open **Microsoft Authenticator** and set it to **Enable**, scoped to **All users**.
6. Open **Temporary Access Pass** and set it to **Enable**, scoped to **All users**.
7. Open **Voice call** and set it to **Disable**.
8. Open **Hardware OATH tokens** and set it to **Disable**.
9. Save each method configuration and return to the policy overview.

Validate the baseline:

10. Confirm enabled methods: Passkey (FIDO2), SMS, Microsoft Authenticator, Temporary Access Pass.
11. Confirm disabled methods: Voice call, Hardware OATH tokens.
12. Record this as your tenant authentication baseline for the remaining exercises.

