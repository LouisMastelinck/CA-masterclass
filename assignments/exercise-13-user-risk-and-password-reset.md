# Exercise 13 – User risk and password reset requirement

## Assignment

In this exercise, you will create a Conditional Access policy that requires password reset when a user is detected as compromised.

Your tasks:
- Create a Conditional Access policy targeting **User risk**.
- Set the policy to require password change when user risk is **Medium or High**.
- Manually mark `batman` as a compromised user (simulating a detected risk event).
- Sign in as `batman` and validate that the policy requires a password change.
- Confirm the sign-in logs show the policy was applied.

**Key concepts:**
- **Require password change** forces password-based users to change their password after MFA to remediate risk
- When triggered, the policy automatically **revokes the user's session** and prompts them to re-authenticate
- Users self-remediate by completing the required action (password change) — admins do not manually dismiss the risk

Important:
- You must have at least **Security Administrator** role to mark users as compromised.
- Only mark lab test accounts like `batman` as compromised, never your own account or production accounts.
- After testing, confirm that the policy works by observing the password change requirement.

### What you need to do

1. Create a base Conditional Access policy named `CA - User Risk - Require Password Change`.
2. Under **Users**, include `batman` and exclude your break-glass account.
3. Under **Target resources**, select **All resources (formerly All cloud apps)**.
4. Under **Conditions** > **User risk**, include **Medium and above** or **High only** (depending on your preference).
5. Under **Access controls** > **Grant**, select **Grant access** and **Require risk remediation** (this is Microsoft's recommended adaptive approach that handles both password-based and passwordless users).
6. Enable the policy (start in report-only if your instructor asks).
7. Mark `batman` as a compromised user using **Graph Explorer** with the POST endpoint `/identityProtection/riskyUsers/confirmCompromised` (v1.0, not beta), or through **Protection** > **Identity Protection** > **Risky users** if available in your portal.
8. Wait a moment for the risk signal to propagate.
9. Attempt to sign in as `batman`.
10. Confirm that you are forced to change the password.
11. Review the sign-in logs to see the policy decision and the user risk level that triggered it.
12. After password change completes, verify that the next sign-in no longer triggers the policy (risk has been remediated).
