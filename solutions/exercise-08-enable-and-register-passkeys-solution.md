# Exercise 8 – Enable and register passkeys

## Solution

Complete the passkey enablement and registration flow like this:

1. Go to **Protection** > **Authentication methods** > **Policies** > **Passkey (FIDO2)**.
2. Enable Passkey (FIDO2) for **All users**.
3. Review method settings (for example attestation or key restrictions used in your tenant baseline).
4. On a supported device, confirm Microsoft Authenticator and OS are updated for passkey support.
5. Open [Security info](https://aka.ms/mysecurityinfo) as the test user.
6. Select **Add sign-in method** > **Passkey** > **Add**.
7. Complete the challenge and save the passkey (for example in Authenticator or platform credential store).
8. Finish verification and return to **Security info**.

Validate behavior:

9. Confirm a passkey entry is present in **Security info**.
10. Perform a sign-in using passkey and confirm it succeeds.
11. Record why this is stronger than SMS: passkeys are phishing-resistant and tied to cryptographic challenge-response rather than OTP replay.
