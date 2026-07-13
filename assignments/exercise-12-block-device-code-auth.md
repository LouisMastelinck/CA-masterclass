# Exercise 12 – Block device code authentication

## Assignment

In this exercise, you will validate Azure CLI sign-in with device code flow and then block that flow with Conditional Access.

Your tasks:
- Use Azure CLI and sign in with device code flow.
- Create a Conditional Access policy that blocks **Device code flow**.
- Retest and confirm sign-in is blocked.
- Validate the result in sign-in logs.

Important:
- Use your own lab account.
- If you test with a neighbor, only do so with explicit consent and only with approved lab accounts.

### What you need to do

1. Open a terminal and run:

```powershell
az logout
az login --use-device-code
```

2. Complete sign-in in the browser using your lab account.
3. Confirm sign-in succeeds.
4. In Microsoft Entra admin center, create a Conditional Access policy named `CA - Block Device Code Flow`.
5. Under **Users**, include your test users (and exclude your break-glass account).
6. Under **Target resources**, include **All resources (formerly All cloud apps)**.
7. Under **Conditions** > **Authentication flows**, include **Device code flow**.
8. Under **Grant**, choose **Block access**.
9. Enable the policy (start in report-only if your instructor asks).
10. Run again:

```powershell
az logout
az login --use-device-code
```

11. Confirm sign-in is blocked.
12. Open sign-in logs and identify the policy decision that blocked device code flow.

### Optional validation with a lab partner

If your instructor allows partner testing, generate a device code from your own terminal and let your partner attempt sign-in with their own approved lab account. Confirm the policy blocks that attempt as well.
