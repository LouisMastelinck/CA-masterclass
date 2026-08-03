# Exercise 4a - Discover and disable the administrator SSPR policy

## Solution

This exercise is a configuration-only task.

In this workshop trial tenant, admin SSPR behavior isn't a reliable measurement target, so do not use end-user testing as validation. The goal is only to disable admin SSPR and confirm the tenant setting value.

Follow this path:

1. Review Microsoft Entra SSPR guidance for **administrator reset policy differences**.[cite:70]
2. Connect to Microsoft Graph PowerShell:

```powershell
Connect-MgGraph -Scopes "Policy.ReadWrite.Authorization"
```

3. Check the current admin SSPR setting:

```powershell
Get-MgPolicyAuthorizationPolicy | Select-Object AllowedToUseSspr
```

4. Disable admin SSPR:

```powershell
$params = @{
    allowedToUseSSPR = $false
}
Update-MgPolicyAuthorizationPolicy -BodyParameter $params
```

5. Wait for propagation. Microsoft guidance notes this can take up to 60 minutes.[cite:20][cite:80]
6. Run the read command again and confirm `AllowedToUseSspr` is `False`.

Conclusion for this lab:
- Success criteria is the policy value change in Graph, not behavioral testing.
- In this trial tenant, admin SSPR behavior can be exception-based and not reliably measurable via sign-in/reset experience.

