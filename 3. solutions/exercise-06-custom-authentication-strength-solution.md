# Exercise 6 - Custom authentication strength

## Solution

Create the custom authentication strength like this:

1. Open **Microsoft Entra admin center**.
2. Go to **Protection** > **Conditional Access** > **Authentication strengths**.
3. Select **New authentication strength**.
4. Name it `CustomAuthStrength-Admins`.
5. In allowed methods, select only:
   - **Windows Hello for Business**
   - **Temporary Access Pass (one-time use)**
   - **Temporary Access Pass (multi-use)**
   - **Passkey (FIDO2)**
6. Remove other methods if they are preselected.
7. Save the custom authentication strength.

Validate creation:

8. Reopen **Authentication strengths** and confirm `CustomAuthStrength-Admins` is listed.
9. Create a test Conditional Access policy named `CA - EX06 - Require CustomAuthStrength - WonderWoman`.
10. In that policy, under **Users**, include `wonderwoman` and exclude your break-glass account.
11. Under **Target resources**, select a test app scope for this lab (for example **Office 365**).
12. Under **Grant**, select **Grant access** and **Require authentication strength**, then choose `CustomAuthStrength-Admins`.
13. Enable the policy.
14. Start with `wonderwoman` having no allowed method registered, attempt sign-in, and record the result (expected: sign-in is blocked because policy requirements cannot be met).
15. As an admin, issue a Temporary Access Pass (TAP) to `wonderwoman`, sign in with TAP, then register one allowed method.
16. Test sign-in again and record the changed result.
17. Do not enable a production-facing policy until you confirm impacted users have at least one allowed method or a bootstrap path.

Expected outcome:

- A custom authentication strength exists with only these allowed methods:
  - Windows Hello for Business
  - TAP (one-time use)
  - TAP (multi-use)
  - Passkey (FIDO2)
- The custom strength is selectable in Conditional Access grant controls.
- The policy `CA - EX06 - Require CustomAuthStrength - WonderWoman` is configured and enforced for lab testing.
- If no allowed method is registered, `wonderwoman` is blocked from sign-in under this policy.
- After TAP is issued and an allowed method is registered, `wonderwoman` can satisfy policy requirements and sign in.


