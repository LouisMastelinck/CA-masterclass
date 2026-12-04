# Exercise 12 - Authentication context for PIM elevation

## Solution

Use your lab admin account to configure step-up protection, then test PIM elevation as `superman`:

1. Go to **Entra ID** > **Conditional Access** > **Authentication context**.
2. Create a new authentication context:
	- Name: `PIM-StepUp-SecAdmin`
	- Description: `Step-up required for Security Administrator role activation`
	- Publish the context so it can be selected in Conditional Access.
3. Go to **Entra ID** > **Conditional Access** > **Policies** and create a policy named `CA - PIM Activation - Security Administrator`.
4. Under **Users**, include `superman` and exclude your break-glass account.
5. Under **Target resources**, choose **Authentication context** and select `PIM-StepUp-SecAdmin`.
6. Under **Grant**, select **Grant access** and require the control your lab uses for step-up (for example **Require multifactor authentication** or a stronger **authentication strength**).
7. Under **Session**, select **Sign-in frequency**, then select **Every time**.
8. Enable the policy.

Bind the context to PIM role activation:

9. Go to **Identity Governance** > **Privileged Identity Management** > **Microsoft Entra roles**.
10. Open **Roles**, select **Security Administrator**, then open **Role settings**.
11. In activation settings, require Conditional Access authentication context and select `PIM-StepUp-SecAdmin`.
12. Save the role settings.
	- If `superman` is not already eligible, return to **Security Administrator**, select **Add assignments**, select `superman`, then choose **Next** > **Eligible** > **Assign**.
	- Confirm `superman` is not already actively assigned **Security Administrator** before testing activation.

Validate behavior:

13. Sign in as `superman`.
14. Start role activation for **Security Administrator** in PIM.
15. Confirm you are prompted for the configured step-up control during activation.
16. Complete the challenge and verify activation succeeds.
17. Review sign-in logs and confirm the Conditional Access policy `CA - PIM Activation - Security Administrator` was applied.

**Note:** A recent authentication can satisfy the policy without another prompt. Microsoft documents a five-minute tolerance for **Every time**, and a ten-minute window after PIM reauthentication for activating another eligible role. Wait before testing if you just authenticated or activated another role. See [session lifetime policies](https://learn.microsoft.com/en-us/entra/identity/conditional-access/howto-conditional-access-session-lifetime) and [PIM role settings](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/pim-how-to-change-default-settings).

Why this matters:

- Normal sign-in policies protect entry to apps and sessions.
- PIM step-up with authentication context adds a second checkpoint specifically at privileged role activation time.
- This reduces risk from users who are signed in but should still prove stronger assurance before elevation.


