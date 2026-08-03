# Exercise 11 - Require passkey for Exchange Administrators

## Solution

Use this path to implement and verify the control:

1. Assign `superman` the **Exchange Administrator** role:
	- Go to **Identity** > **Roles and admins**.
	- Open **Exchange Administrator**.
	- Select **Add assignments**.
	- Search for and select `superman`, then choose **Add**.
	- Confirm that `superman` appears under active assignments for the role.
2. Do not pre-check **Security info** for passkey registration in this lab. Let sign-in and policy enforcement drive registration behavior.
3. Go to **Protection** > **Conditional Access** > **Policies** and create a policy named `CA - Exchange Admins - Require Passkey`.
4. Under **Users**, include **Directory roles** and select **Exchange Administrator**.
5. Exclude your break-glass account.
6. Under **Target resources**, select **All resources (formerly All cloud apps)**.
7. Under **Grant**, select **Grant access** and **Require authentication strength**.
8. Select an authentication strength that allows only phishing-resistant methods (for example passkey/FIDO2).
9. Enable the policy.

Validate behavior:

10. Sign in as `superman` to an Exchange-related admin workflow.
11. If prompted to register a phishing-resistant method, complete registration, then sign in again.
12. Confirm that passkey/FIDO2 is accepted and the sign-in succeeds.
13. Repeat sign-in with a weaker method (for example SMS or standard password plus weaker MFA where applicable).
14. Confirm that sign-in is blocked or challenged because the method does not satisfy the required authentication strength.

Why weaker methods fail:

- This policy enforces an **authentication strength**, not just "any MFA".
- Authentication strength evaluates the exact method used at sign-in.
- Methods outside the configured strength (for example non-phishing-resistant options) are rejected even if they are valid MFA methods.

Expected outcome:

- Exchange Administrators can complete sign-in only with approved phishing-resistant methods.
- Weaker methods are denied by Conditional Access because they do not meet the configured authentication strength requirements.


