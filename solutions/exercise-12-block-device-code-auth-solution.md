# Exercise 12 – Block device code authentication

## Solution

Use this path to complete and validate the control:

1. In a terminal, clear old sessions and test baseline device code sign-in:

```powershell
az logout
az login --use-device-code
```

2. Complete the browser prompt and confirm Azure CLI sign-in succeeds.
3. Go to **Protection** > **Conditional Access** > **Policies**.
4. Create a policy named `CA - Block Device Code Flow`.
5. Under **Users**, include your lab test users and exclude your break-glass account.
6. Under **Target resources**, select **All resources (formerly All cloud apps)**.
7. Under **Conditions** > **Authentication flows**, select **Device code flow**.
8. Under **Access controls** > **Grant**, select **Block access**.
9. Enable the policy (or use report-only first, then enable after validation).
10. Retest Azure CLI device code sign-in:

```powershell
az logout
az login --use-device-code
```

11. Confirm the sign-in is blocked.
12. In sign-in logs, verify the blocked event and confirm `CA - Block Device Code Flow` is listed as the enforcing policy.

Optional partner validation (approved lab only):
- If your instructor permits it, repeat the device code test with a consenting partner using their own approved lab account.
- Confirm the same policy blocks the flow for that account when it is in scope.

Expected outcome:
- Device code authentication is blocked for users in scope.
- Interactive sign-ins that do not use device code flow are evaluated separately by your other policies.
