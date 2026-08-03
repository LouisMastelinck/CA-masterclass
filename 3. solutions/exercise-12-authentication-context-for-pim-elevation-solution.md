# Exercise 12 - Authentication context for PIM elevation

## Solution

Use this path to implement and verify step-up protection for PIM elevation:

1. Go to **Protection** > **Conditional Access** > **Authentication context**.
2. Create a new authentication context:
	- Name: `PIM-StepUp-SecAdmin`
	- Description: `Step-up required for Security Administrator role activation`
	- Publish the context so it can be selected in Conditional Access.
3. Go to **Protection** > **Conditional Access** > **Policies** and create a policy named `CA - PIM Activation - Security Administrator`.
4. Under **Users**, include your eligible test user and exclude your break-glass account.
5. Under **Target resources**, choose **Authentication context** and select `PIM-StepUp-SecAdmin`.
6. Under **Grant**, select **Grant access** and require the control your lab uses for step-up (for example **Require multifactor authentication** or a stronger **authentication strength**).
7. Enable the policy.

Bind the context to PIM role activation:

8. Go to **Identity Governance** > **Privileged Identity Management** > **Microsoft Entra roles**.
9. Open **Roles**, select **Security Administrator**, then open **Role settings**.
10. In activation settings, require Conditional Access authentication context and select `PIM-StepUp-SecAdmin`.
11. Save the role settings.

Validate behavior:

12. Sign in as the eligible test user.
13. Start role activation for **Security Administrator** in PIM.
14. Confirm you are prompted for the configured step-up control during activation.
15. Complete the challenge and verify activation succeeds.
16. Review sign-in logs and confirm the Conditional Access policy `CA - PIM Activation - Security Administrator` was applied.

Why this matters:

- Normal sign-in policies protect entry to apps and sessions.
- PIM step-up with authentication context adds a second checkpoint specifically at privileged role activation time.
- This reduces risk from users who are signed in but should still prove stronger assurance before elevation.


