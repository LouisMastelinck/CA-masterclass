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
9. Open any Conditional Access policy (or start a new one), go to **Grant** > **Require authentication strength**, and confirm `CustomAuthStrength-Admins` appears in the selector.
10. Do not enable a production-facing policy until you confirm test users have at least one of the allowed methods.

Expected outcome:

- A custom authentication strength exists with only these allowed methods:
  - Windows Hello for Business
  - TAP (one-time use)
  - TAP (multi-use)
  - Passkey (FIDO2)
- The custom strength is selectable in Conditional Access grant controls.


