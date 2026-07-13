# Exercise 13 – User risk and password reset requirement

## Solution

Use this path to implement and test the user risk control:

1. Go to **Protection** > **Conditional Access** > **Policies**.
2. Create a policy named `CA - User Risk - Require Password Change`.
3. Under **Users**, include `batman` and exclude your break-glass account.
4. Under **Target resources**, select **All resources (formerly All cloud apps)**.
5. Under **Conditions**, locate and select **User risk**.
6. Include **Medium and above** or **High** (configure according to your organization's risk tolerance).
7. Under **Access controls** > **Grant**, select **Grant access** and **Require risk remediation** (Microsoft's recommended adaptive approach).
8. Enable the policy (or use report-only mode first to validate behavior).

**About Require risk remediation (adaptive approach):**

This exercise uses **Require risk remediation**, which is Microsoft's recommended adaptive grant control. It automatically adjusts the remediation flow based on the user's authentication method and the type of risk detected:

- **Password-based users** (like batman with "Admin confirmed user compromised"): Prompted for secure password change → Sessions revoked → Sign in again with new password
- **Passwordless users** (with risks like anomalous token or impossible travel): Sessions revoked → Prompted to sign in again (no password change needed)

Both flows automatically revoke the user's session, force reauthentication with "Require authentication strength" and "Sign-in frequency - Every time" (automatically applied), and remediate the risk upon successful completion.

Trigger the user risk using Graph Explorer:

9. Open [Graph Explorer](https://developer.microsoft.com/en-us/graph/graph-explorer).
10. Sign in with an account that has at least **Security Administrator** role.
11. Set the HTTP method to **POST**.
12. Construct the URL: `https://graph.microsoft.com/v1.0/identityProtection/riskyUsers/confirmCompromised`.
13. In the **Request body**, add the user ID of `batman`:

```json
{
  "userIds": [
    "{batman-user-id}"
  ]
}
```

14. Click **Run query**.
15. Confirm the response is successful (204 No Content).
16. Wait a moment for the risk signal to propagate to the Conditional Access engine.

Validate the policy:

13. Sign in as `batman` using a browser or the Azure portal.
14. Confirm that instead of normal sign-in, you are prompted with a password change requirement.
15. Complete the password change flow.
16. After password change, the sign-in should complete.

Review the logs:

17. Go to **Protection** > **Identity Protection** > **Sign-in risk** or the regular **Sign-in logs**.
18. Look for the sign-in attempt from `batman`.
19. In the **Conditional Access** tab, confirm that `CA - User Risk - Require Password Change` was applied.
20. Verify the user risk level shown in the sign-in record was Medium or High.

Understand risk remediation:

21. When a user risk policy with the **Require risk remediation** control is triggered:
    - Microsoft Entra ID Protection evaluates the risk level and type of threat
    - The user's active session is revoked (they are logged out)
    - The system automatically applies "Require authentication strength" and "Sign-in frequency - Every time"
    - For password-based users (like batman with "Admin confirmed user compromised"): Secure password change after MFA
    - For passwordless users (with risks not involving password compromise): Re-authentication with their passwordless method
22. The user risk is **not** manually dismissed by an admin via Graph API.
23. Instead, by completing the required remediation action (password change for batman), the risk is automatically cleared.
24. After the remediation action is complete, the risk state automatically moves to **remediated**.
25. Confirm that the next sign-in attempt by `batman` no longer triggers the policy (the risk has been cleared).

Expected outcome:
- A user marked as compromised must change their password to complete sign-in (required by CA policy).
- The policy is evaluated based on detected user risk signals.
- After the user completes the required action (password change), the risk is automatically remediated.
- Subsequent sign-ins no longer trigger the policy.
