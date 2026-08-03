# Exercise 16 - Protect Conditional Access changes with protected actions

## Solution

Implement protected actions in this order to avoid enforcement issues:

1. Go to **Identity** > **Roles & admins**.
2. Open **Conditional Access Administrator** and assign `batman` to this role.
3. Go to **Protection** > **Conditional Access** > **Authentication context**.
4. Create and publish a new context:
   - Name: `PA-CA-PolicyMgmt-StepUp`
   - Description: `Step-up required before Conditional Access policy changes`
5. Go to **Protection** > **Conditional Access** > **Policies** and create `CA - Protected Actions - CA Policy Management`.
6. Under **Users**, include `batman` and exclude your break-glass account.
7. Under **Target resources**, choose **Authentication context** and select `PA-CA-PolicyMgmt-StepUp`.
8. Under **Grant**, choose **Grant access** and require your lab step-up control (for example **Require multifactor authentication**).
9. Enable the policy.

Add protected actions:

10. Go to **Identity** > **Roles & admins** > **Protected actions**.
11. Select **Add protected actions**.
12. Choose authentication context `PA-CA-PolicyMgmt-StepUp`.
13. Select permissions for Conditional Access policy management:
   - `microsoft.directory/conditionalAccessPolicies/create`
   - `microsoft.directory/conditionalAccessPolicies/basic/update`
   - `microsoft.directory/conditionalAccessPolicies/delete`
14. Select **Add** and then **Save**.

Validate behavior:

15. Sign in as `batman` and open **Protection** > **Conditional Access** > **Policies**.
16. Open an existing policy and observe that editing is restricted until reauthentication is completed.
17. Select the reauthenticate prompt, complete the required challenge, then edit and save a harmless change.
18. Confirm the operation succeeds only after the step-up requirement is satisfied.

Expected outcome:

- Protected actions are bound to authentication context `PA-CA-PolicyMgmt-StepUp`.
- Conditional Access policy creation/update/delete actions require step-up at action time.
- `batman` can complete the operation after satisfying the reauthentication requirement.
