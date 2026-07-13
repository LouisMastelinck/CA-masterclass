# Microsoft Entra Conditional Access Workshop – Solutions

## Exercise 1 – Authentication methods baseline

### Solution

Complete the exercise like this:

1. Open **Microsoft Entra admin center**.
2. Go to **Protection** > **Authentication methods** > **Policies**.
3. Open each authentication method one by one.
4. Enable **Passkeys (FIDO2)**, **SMS**, **Microsoft Authenticator**, and **Temporary Access Pass** for **All users**.
5. Disable **Voice call** and **Hardware OATH tokens**.
6. Save your changes.
7. Review the policy overview and confirm that each method matches the required state.

## Exercise 2 – Require MFA for Batman only

### Solution

Build the policy like this:

1. Go to **Protection** > **Conditional Access** > **Policies**.
2. Create a new policy named `CA - Require MFA - Batman`.
3. Under **Users**, include `batman` and exclude your break-glass account.
4. Under **Target resources**, select **All cloud apps**.
5. Under **Grant**, select **Grant access** and **Require multifactor authentication**.
6. Enable the policy.
7. Sign in as `batman` and confirm that MFA is required.
8. Sign in as the break-glass account and confirm that the policy does not apply.

## Exercise 3 – SSPR with one method

### Solution

Use these steps:

1. Go to **Protection** > **Password reset**.
2. Enable SSPR for the intended scope.
3. Set **Number of methods required to reset** to **1**.
4. Save the configuration.
5. Sign in as `batman` and open **Security info**.
6. Register a phone number for SMS.
7. Verify that `batman` now has one registered method and that the tenant setting requires only one method.

## Exercise 4 – Register SMS, then block SMS for Batman

### Solution

Work through the scenario like this:

1. Make sure Exercise 3 is complete and that `batman` has an SMS method registered.
2. Go back to **Authentication methods** > **Policies**.
3. Disable SMS or remove its assignment for the relevant user scope.
4. Save the change.
5. Sign out as `batman`.
6. Sign back in as `batman` to a cloud app protected by MFA.
7. Confirm that the phone number is still visible in **Security info**.
8. Confirm that SMS can no longer be used as a valid MFA method for sign-in.
9. Write down your conclusion: registration data can still exist even when the method is no longer allowed for authentication.

## Exercise 4A – Discover and disable the administrator SSPR policy

### Solution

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
10. Confirm your conclusion: excluding admins from the normal user SSPR scope is not always enough because privileged accounts can be governed by separate administrator reset behavior.[cite:71]

## Exercise 5 – Block Superman only from the current WAN IP

### Solution

Create the solution like this:

1. Determine your current public IP address in a browser.
2. In Entra admin center, go to **Protection** > **Conditional Access** > **Named locations**.
3. Create a named location that contains your single public IP in CIDR format as `x.x.x.x/32`.
4. Create a new CA policy named `CA - Block Superman from Current IP`.
5. Under **Users**, include `superman`.
6. Under **Target resources**, select **All cloud apps**.
7. Under **Conditions** > **Locations**, include the named location you created.
8. Under **Access controls**, choose **Block access**.
9. Enable the policy.
10. Test sign-in as `superman` from the current network and confirm that access is blocked.
11. Record that `/32` is used to represent exactly one public IP address.

## Exercise 6 – Two ways to require compliant Windows devices

### Solution

Build both designs and compare them:

1. Create the first policy named `CA - Windows - Require Compliant Device`.
2. Include the intended users.
3. Target **All cloud apps** or your selected app set.
4. Under **Conditions** > **Device platforms**, include **Windows**.
5. Under **Grant**, select **Grant access** and **Require device to be marked as compliant**.
6. Enable the policy.

Create a second design:

1. Create a second policy named `CA - Block Noncompliant Windows`.
2. Include the same users.
3. Target the same cloud apps.
4. Under **Conditions** > **Device platforms**, include **Windows**.
5. Build the logic so that noncompliant Windows devices cannot satisfy the grant requirements.
6. Enable the policy.
7. Test both designs and confirm that only compliant Windows devices succeed.
8. Document your conclusion: different CA constructions can still produce the same effective control outcome.

## Exercise 7 – No compliant or managed device, no sync

### Solution

Implement the policy like this:

1. Make sure the test user has the required license.
2. Create a new CA policy named `CA - O365 Sync - Require Managed or Compliant`.
3. Include the target test users.
4. Under **Target resources**, select **Office 365**.
5. Under **Grant**, require device compliance or the management state used in your lab.
6. Enable the policy.
7. Add the account to Outlook and observe the sync behavior.
8. Confirm that Office 365 sync is blocked on devices that do not meet the configured device trust requirement.
9. Compare the outcome on a compliant device versus a noncompliant or unmanaged device.

## Exercise 8 – Enable and register passkeys

### Solution

Complete the registration flow like this:

1. Go to **Authentication methods** > **Policies** > **Passkeys (FIDO2)**.
2. Enable the method for **All users**.
3. Review configuration options such as attestation behavior.
4. On a supported mobile device, confirm that Microsoft Authenticator is updated and that passkey-related settings are enabled.
5. Browse to [Security info](https://aka.ms/mysecurityinfo).
6. Select **Add sign-in method** > **Passkey** > **Add**.
7. Complete the sign-in challenge and store the passkey using Microsoft Authenticator.
8. Finish the browser verification.
9. Confirm that the passkey now appears in **Security info**.
10. Record that a passkey is stronger than SMS because it provides phishing-resistant authentication.

## Exercise 9 – Require passkey for Exchange Administrators

### Solution

Build the control like this:

1. Assign `superman` the **Exchange Administrator** role.
2. Make sure `superman` has a registered passkey or FIDO2 security key.
3. Create or use an authentication strength that requires passkey or FIDO2 methods.
4. Create a new CA policy targeting users with the **Exchange Administrator** role.
5. Select the required cloud apps or privileged workflows.
6. Under **Grant**, require the selected authentication strength that enforces FIDO2 or passkey usage.
7. Enable the policy and test sign-in.
8. Try a weaker method and confirm that it does not satisfy the configured authentication strength.

## Exercise 10 – Authentication context for PIM elevation

### Solution

Set up the step-up flow like this:

1. Go to **Protection** > **Conditional Access** > **Authentication context**.
2. Create a new authentication context for privileged role activation.
3. Create a CA policy targeting that authentication context and require the desired control.
4. Open **Privileged Identity Management** role settings for **Security Administrator**.
5. Configure the role activation settings to use the authentication context you created.
6. Test activation with an eligible account.
7. Confirm that reauthentication is triggered when the role is activated through PIM.
8. Record your explanation of how PIM step-up differs from normal sign-in protection.

## Exercise 11 – Time-based Conditional Access

### Solution

Work through the full lab like this:

1. Open **Microsoft Entra admin center**.
2. Go to **Protection** > **Conditional Access** > **Policies**.
3. Create a policy named `CA - Time Window - Superman`.
4. Include `superman`.
5. Target one test application.
6. Leave the policy disabled or in report-only mode for now.

Get the policy ID:

- Open the policy and copy the object ID if it is visible.
- Or query Graph for the policy by name.

Example REST query:

```http
GET https://graph.microsoft.com/beta/identity/conditionalAccess/policies?$filter=displayName eq 'CA - Time Window - Superman'
```

Graph supports retrieving Conditional Access policies and their properties through the API.[cite:46][cite:68][cite:82]

Retrieve the JSON:

Option A – PowerShell

```powershell
Connect-MgGraph -Scopes "Policy.Read.All","Policy.ReadWrite.ConditionalAccess"
Select-MgProfile beta
Get-MgBetaIdentityConditionalAccessPolicy -ConditionalAccessPolicyId <policyId> | ConvertTo-Json -Depth 15
```

Option B – REST

```http
GET https://graph.microsoft.com/beta/identity/conditionalAccess/policies/<policyId>
```

Graph documents that Conditional Access policies can be read and updated programmatically, and Graph PowerShell exposes cmdlets for retrieving and updating them.[cite:46][cite:47][cite:60][cite:68][cite:81]

Review the JSON and focus on these sections:
- `displayName`
- `state`
- `conditions`
- `grantControls`
- `sessionControls`

The part you need to edit is **`conditions`**.[cite:46]

Add this snippet inside the `conditions` block:

```json
"time": {
  "includeTimes": [
    {
      "days": ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"],
      "startTime": "08:00",
      "endTime": "18:00",
      "timeZone": "Romance Standard Time"
    }
  ],
  "excludeTimes": []
}
```

Your edited policy should look similar to this simplified example:

```json
{
  "displayName": "CA - Time Window - Superman",
  "state": "enabled",
  "conditions": {
    "users": {
      "includeUsers": ["<superman-object-id>"]
    },
    "applications": {
      "includeApplications": ["<app-id>"]
    },
    "time": {
      "includeTimes": [
        {
          "days": ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"],
          "startTime": "08:00",
          "endTime": "18:00",
          "timeZone": "Romance Standard Time"
        }
      ],
      "excludeTimes": []
    }
  },
  "grantControls": {
    "operator": "OR",
    "builtInControls": ["block"]
  }
}
```

This structure is based on current observed Graph beta behavior and community testing, so treat it as lab guidance rather than a mature, fully documented portal feature.[cite:32][cite:35][cite:36]

Update the policy:

Option A – PowerShell

```powershell
$policy = Get-MgBetaIdentityConditionalAccessPolicy -ConditionalAccessPolicyId <policyId>
$policy.conditions.time = @{
    includeTimes = @(
        @{
            days = @("Monday","Tuesday","Wednesday","Thursday","Friday")
            startTime = "08:00"
            endTime = "18:00"
            timeZone = "Romance Standard Time"
        }
    )
    excludeTimes = @()
}

Update-MgBetaIdentityConditionalAccessPolicy -ConditionalAccessPolicyId <policyId> -BodyParameter $policy
```

Option B – REST

```http
PATCH https://graph.microsoft.com/beta/identity/conditionalAccess/policies/<policyId>
Content-Type: application/json

{
  "conditions": {
    "time": {
      "includeTimes": [
        {
          "days": ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"],
          "startTime": "08:00",
          "endTime": "18:00",
          "timeZone": "Romance Standard Time"
        }
      ],
      "excludeTimes": []
    }
  }
}
```

Microsoft Graph supports updating an existing Conditional Access policy through the API and through Graph PowerShell update cmdlets.[cite:46][cite:60][cite:68]

Validate the result:

1. Open the policy again in the portal.
2. Notice that the portal does not provide a clean editor for the time condition.[cite:32]
3. Retrieve the JSON again.
4. Confirm that the `time` block now exists.
5. Sign in as `superman` during the allowed time window and record the result.
6. Test outside the allowed time window, or temporarily change the hours during the lab.
7. Confirm that the result changes based on the configured time condition.[cite:32]
8. Review the sign-in logs.

## Solution summary

| Exercise | Core outcome | Key concept |
|---------|--------------|-------------|
| 1 | Authentication method baseline configured | Tenant-wide authentication method policy |
| 2 | Batman must do MFA, BG excluded | Safe CA scoping and exclusions |
| 3 | One SSPR method required | SSPR registration requirements |
| 4 | Registered SMS remains visible but cannot be used for MFA after disablement | Registration versus allowed sign-in method |
| 4A | You discover and disable admin-specific SSPR behavior | Administrator reset policy differences |
| 5 | Superman blocked only from one public IP | Named locations and `/32` ranges |
| 6 | Only compliant Windows devices succeed through two policy designs | Device compliance grant logic |
| 7 | Office 365 sync blocked on unmanaged or noncompliant devices | App access tied to device posture |
| 8 | Passkey registration succeeds | Modern phishing-resistant method enablement |
| 9 | Exchange Admin must use FIDO2 or passkey | Authentication strengths for privileged roles |
| 10 | PIM elevation triggers reauthentication | Authentication context step-up for role activation |
| 11 | Time-based access restriction enforced through Graph beta | Preview-only time condition and JSON editing |
