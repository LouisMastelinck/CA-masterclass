# Exercise 4A – Discover and disable the administrator SSPR policy

## Solution

Follow this investigation path:

1. Open the SSPR experience with a normal user account.
2. Repeat the same test with an account that has an administrator role.
3. Compare the behavior and document the difference.[cite:70]
4. Review the Microsoft Entra SSPR guidance for **administrator reset policy differences**.[cite:70]
5. Connect to Microsoft Graph PowerShell:

```powershell
Connect-MgGraph -Scopes "Policy.ReadWrite.Authorization"
```

6. Check the current admin SSPR setting:

```powershell
Get-MgPolicyAuthorizationPolicy | Select-Object AllowedToUseSspr
```

7. Disable admin SSPR:

```powershell
$params = @{
    allowedToUseSSPR = $false
}
Update-MgPolicyAuthorizationPolicy -BodyParameter $params
```

8. Wait for propagation. Microsoft guidance and community references note this can take up to 60 minutes.[cite:20][cite:80]
9. Retest the administrator account.
10. If you want to validate the behavior more clearly, you might need to delete the registered MFA method from the administrator account, sign out, and sign in again. This helps you confirm whether the administrator SSPR registration behavior is still active.
11. Confirm your conclusion: excluding admins from the normal user SSPR scope is not always enough because privileged accounts can be governed by separate administrator reset behavior.[cite:71]
