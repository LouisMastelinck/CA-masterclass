# Microsoft Entra Conditional Access Workshop – Solutions

## Exercise 1 – Authentication methods baseline

### Solution

Use this baseline configuration path:

1. Open **Microsoft Entra admin center**.
2. Go to **Protection** > **Authentication methods** > **Policies**.
3. Open **Passkey (FIDO2)** and set it to **Enable**, scoped to **All users**.
4. Open **SMS** and set it to **Enable**, scoped to **All users**.
5. Open **Microsoft Authenticator** and set it to **Enable**, scoped to **All users**.
6. Open **Temporary Access Pass** and set it to **Enable**, scoped to **All users**.
7. Open **Voice call** and set it to **Disable**.
8. Open **Hardware OATH tokens** and set it to **Disable**.
9. Save each method configuration and return to the policy overview.

Validate the baseline:

10. Confirm enabled methods: Passkey (FIDO2), SMS, Microsoft Authenticator, Temporary Access Pass.
11. Confirm disabled methods: Voice call, Hardware OATH tokens.
12. Record this as your tenant authentication baseline for the remaining exercises.

## Exercise 2 – Require MFA for Batman only

### Solution

Use this exact policy build and validation flow:

1. Go to **Protection** > **Conditional Access** > **Policies** and select **New policy**.
2. Name the policy `CA - Require MFA - Batman`.
3. Under **Users**, include `batman` and exclude your break-glass account.
4. Under **Target resources**, select **All resources (formerly All cloud apps)**.
5. Under **Grant**, select **Grant access** and **Require multifactor authentication**.
6. Enable the policy.

Validate behavior:

7. Scenario 1 - Batman to office.com:
  - Sign in as `batman` at `https://portal.office.com`.
  - Expected: MFA prompt appears because `batman` is in scope of `CA - Require MFA - Batman`.
8. Scenario 2 - Batman to portal.azure.com:
  - Sign in as `batman` at `https://portal.azure.com`.
  - Expected: MFA prompt appears for the same policy reason.
9. Scenario 3 - Break-glass to office.com:
  - Sign in as break-glass at `https://portal.office.com`.
  - Expected: This CA policy does not apply because break-glass is excluded.
10. Scenario 4 - Break-glass to portal.azure.com:
  - Sign in as break-glass at `https://portal.azure.com`.
  - Expected: Your CA policy is excluded, but MFA can still be required by Microsoft's mandatory MFA for Azure management sign-ins.
11. Compare sign-in log details with scope/exclusions to confirm what was enforced by your policy versus Microsoft-managed controls.

Expected outcome:

- `batman` is challenged with MFA on both portals due to your CA policy.
- Break-glass is excluded from your CA policy, but can still face Microsoft-managed MFA requirements on Azure management portals.

## Exercise 3 – SSPR with one method

### Solution

Use this setup and verification flow:

1. Create a security group named `SSPR-Enabled`.
2. Add `batman` to `SSPR-Enabled`.
3. Go to **Protection** > **Password reset**.
4. In **Properties**, enable self-service password reset for the intended scope and target group `SSPR-Enabled`.
5. In **Authentication methods**, set **Number of methods required to reset** to **2**.
6. Save the configuration.
7. Sign in as `batman`.
8. If prompted to register authentication info, register enough methods to satisfy the two-method requirement (for example SMS and Microsoft Authenticator).
9. If not prompted, open **Security info** and confirm at least two eligible methods are already registered.
10. Validate that `batman` needs two methods to complete password reset in line with your tenant setting.

Expected outcome:

- SSPR is enabled for the intended scope.
- Scope is limited to the `SSPR-Enabled` group.
- Two methods are required for reset.
- `batman` has at least two registered methods that satisfy the reset requirement.

## Exercise 4 – Register SMS, then block SMS for Batman

### Solution

Work through the behavior change like this:

1. Confirm Exercise 3 is complete and `batman` has SMS registered in **Security info**.
2. Go to **Protection** > **Authentication methods** > **Policies** > **SMS**.
3. Disable SMS for the user scope that contains `batman` (or remove that scope from SMS assignment).
4. Save the configuration.
5. Sign out `batman` and start a fresh sign-in to an app where MFA is required.
6. When prompted for MFA, verify SMS is no longer offered as an allowed method.
7. Open **Security info** for `batman` and confirm the phone number registration may still be present.

Expected outcome:

- SMS registration data can remain visible in profile/security info.
- SMS is no longer accepted by policy as an authentication method for sign-in.
- Method registration and method allowance are separate controls.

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

Create and validate the location-based block like this:

1. Determine your current public WAN IP address (for example from a trusted "what is my IP" service).
2. Go to **Protection** > **Conditional Access** > **Named locations**.
3. Create a named location `Current-WAN-IP` with your address in CIDR format `x.x.x.x/32`.
4. Go to **Policies** and create `CA - Block Superman from Current IP`.
5. Under **Users**, include `superman` (exclude break-glass if needed by your lab standard).
6. Under **Target resources**, select **All resources (formerly All cloud apps)**.
7. Under **Conditions** > **Locations**, include `Current-WAN-IP`.
8. Under **Grant**, select **Block access**.
9. Enable the policy.

Validate behavior:

10. Attempt sign-in as `superman` from the current network and confirm access is blocked.
11. If available, test from a different network and confirm the location condition behavior changes as expected.
12. Record why `/32` matters: it targets one exact public IP.

## Exercise 6 – Two ways to require compliant Windows devices

### Solution

Build both designs and compare outcomes:

Design A - direct compliant-device requirement

1. Create policy `CA - Windows - Require Compliant Device`.
2. Include the intended users and exclude break-glass.
3. Under **Target resources**, select **All resources (formerly All cloud apps)**.
4. Under **Conditions** > **Device platforms**, include **Windows**.
5. Under **Grant**, select **Grant access** + **Require device to be marked as compliant**.
6. Enable the policy.

Design B - equivalent control with different construction

7. Create policy `CA - Block Noncompliant Windows` with the same user scope.
8. Under **Target resources**, select **All resources (formerly All cloud apps)**.
9. Under **Conditions** > **Device platforms**, include **Windows**.
10. Under **Conditions** > **Filter for devices**, set **Configure** to **Yes**, **Devices matching the rule** to **Include filtered devices**, and use rule `device.isCompliant -ne True`.
11. Under **Grant**, select **Block access**.
12. Enable the policy.

Validate and compare:

13. Test sign-in from your lab device and trigger the policy.
14. Confirm the Conditional Access block message indicates device trust/compliance requirements were not met (commonly `AADSTS53003` with policy-enforced block details).
15. Review sign-in logs and confirm the policy result and applied controls.
16. Compare logs for both policy designs and record your conclusion.

Expected outcome:

- In a trial tenant where compliant-device testing is limited, students can still prove policy behavior from the block message and sign-in log evidence.
- Different Conditional Access constructions can enforce the same effective security control.

## Exercise 7 – No compliant or managed device, no sync

### Solution

Implement the sync protection policy with this flow:

1. Confirm test users have required licensing for Conditional Access and device compliance evaluation.
2. Create policy `CA - O365 Sync - Require Managed or Compliant`.
3. Include target test users and exclude break-glass.
4. Under **Target resources**, select **Office 365**.
5. Under **Conditions** > **Client apps**, include mobile apps and desktop clients used for sync.
6. Under **Grant**, require device compliance or management state according to your lab design.
7. Enable the policy.

Validate behavior:

8. Add the account to Outlook on a noncompliant or unmanaged device and observe sync failure.
9. Repeat on a compliant/managed device and confirm sync succeeds.
10. Review sign-in logs to confirm the policy decided the result.

Expected outcome:

- Office 365 sync is blocked when device trust requirements are not met.
- Sync works when the device satisfies the configured compliance/management requirement.

## Exercise 8 – Enable and register passkeys

### Solution

Complete the passkey enablement and registration flow like this:

1. Go to **Protection** > **Authentication methods** > **Policies** > **Passkey (FIDO2)**.
2. Enable Passkey (FIDO2) for **All users**.
3. Review method settings (for example attestation or key restrictions used in your tenant baseline).
4. On a supported device, confirm Microsoft Authenticator and OS are updated for passkey support.
5. Open [Security info](https://aka.ms/mysecurityinfo) as the test user.
6. Select **Add sign-in method** > **Passkey** > **Add**.
7. Complete the challenge and save the passkey (for example in Authenticator or platform credential store).
8. Finish verification and return to **Security info**.

Validate behavior:

9. Confirm a passkey entry is present in **Security info**.
10. Perform a sign-in using passkey and confirm it succeeds.
11. Record why this is stronger than SMS: passkeys are phishing-resistant and tied to cryptographic challenge-response rather than OTP replay.

## Exercise 8A – Split passkey types by user group

### Solution

Use passkey profiles to separate who can use which passkey type:

1. Go to **Protection** > **Authentication methods** > **Policies** > **Passkey (FIDO2)** > **Configure**.
2. Make sure passkey profiles are enabled in your tenant.
3. Create two security groups:
  - `Passkey-DeviceBound-Only`
  - `Passkey-All-Types`
4. Add `superman` to `Passkey-DeviceBound-Only`.
5. Add `batman` to `Passkey-All-Types`.
6. Confirm users are not overlapping between these groups for this lab.

Create profile A (device-bound only):

7. In Passkey (FIDO2) configuration, add profile `DeviceBoundOnly-Profile`.
8. Set **Passkey type** to **Device-bound** only.
9. Set **Enforce attestation** to **Yes** for this profile.
10. Assign this profile to group `Passkey-DeviceBound-Only`.
11. Save the profile.

Create profile B (all passkey types):

12. Add profile `AllTypes-Profile`.
13. Set **Passkey type** to include **Device-bound** and **Synced**.
14. Set **Enforce attestation** to **No** for this profile.
15. Assign this profile to group `Passkey-All-Types`.
16. Save the profile.
17. Note that this profile is similar to the typical default passkey experience in many tenants: users can use both device-bound and synced passkeys.

Attestation nuance for this exercise:

- **Synced passkeys do not support attestation** in Microsoft Entra.
- If attestation is enforced on a profile that allows synced passkeys, synced registration can fail.
- Use attestation-enforced profiles for device-bound scenarios, and non-attested profiles where synced passkeys are allowed.

Validate behavior:

18. Sign in as `superman` at [Security info](https://aka.ms/mysecurityinfo) and start passkey registration.
19. Confirm `superman` is limited to device-bound registration options according to policy.
20. Sign in as `batman` and start passkey registration.
21. Confirm `batman` can register from broader passkey options (device-bound and synced providers, based on platform support).
22. Check **Sign-in logs** and **Authentication methods** events to confirm policy and method behavior.

Expected outcome:

- `superman` can register/use only device-bound passkeys.
- `batman` can register/use both device-bound and synced passkeys.
- The split is enforced by passkey profiles mapped to different groups, not by separate Conditional Access policies.
- Attestation settings align with passkey type support: enforced for device-bound profile, not enforced for profile that includes synced passkeys.

## Exercise 9 – Custom authentication strength

### Solution

Create the custom authentication strength like this:

1. Open **Microsoft Entra admin center**.
2. Go to **Protection** > **Conditional Access** > **Authentication strengths**.
3. Select **New authentication strength**.
4. Name it `CustomAuthStrength-Admins`.
5. In allowed methods, select only:
  - **Windows Hello for Business**
  - **Temporary Access Pass (one-time use)**
  - **Temporary Access Pass (multi-use)**
  - **Passkey (FIDO2)**
6. Remove other methods if they are preselected.
7. Save the custom authentication strength.

Validate creation:

8. Reopen **Authentication strengths** and confirm `CustomAuthStrength-Admins` is listed.
9. Open any Conditional Access policy (or start a new one), go to **Grant** > **Require authentication strength**, and confirm `CustomAuthStrength-Admins` appears in the selector.
10. Do not enable a production-facing policy until you confirm test users have at least one of the allowed methods.

Expected outcome:

- A custom authentication strength exists with only these allowed methods:
  - Windows Hello for Business
  - TAP (one-time use)
  - TAP (multi-use)
  - Passkey (FIDO2)
- The custom strength is selectable in Conditional Access grant controls.

## Exercise 10 – Require passkey for Exchange Administrators

### Solution

Use this path to implement and verify the control:

1. Assign `superman` the **Exchange Administrator** role:
  - Go to **Identity** > **Roles and admins**.
  - Open **Exchange Administrator**.
  - Select **Add assignments**.
  - Search for and select `superman`, then choose **Add**.
  - Confirm that `superman` appears under active assignments for the role.
2. Confirm that `superman` has a registered **passkey** or **FIDO2 security key** in **Security info**.
3. Go to **Protection** > **Conditional Access** > **Policies** and create a policy named `CA - Exchange Admins - Require Passkey`.
4. Under **Users**, include **Directory roles** and select **Exchange Administrator**.
5. Exclude your break-glass account.
6. Under **Target resources**, select **All resources (formerly All cloud apps)**.
7. Under **Grant**, select **Grant access** and **Require authentication strength**.
8. Select an authentication strength that allows only phishing-resistant methods (for example passkey/FIDO2).
9. Enable the policy.

Validate behavior:

10. Sign in as `superman` to an Exchange-related admin workflow.
11. Confirm that passkey/FIDO2 is accepted and the sign-in succeeds.
12. Repeat sign-in with a weaker method (for example SMS or standard password plus weaker MFA where applicable).
13. Confirm that sign-in is blocked or challenged because the method does not satisfy the required authentication strength.

Why weaker methods fail:

- This policy enforces an **authentication strength**, not just "any MFA".
- Authentication strength evaluates the exact method used at sign-in.
- Methods outside the configured strength (for example non-phishing-resistant options) are rejected even if they are valid MFA methods.

Expected outcome:

- Exchange Administrators can complete sign-in only with approved phishing-resistant methods.
- Weaker methods are denied by Conditional Access because they do not meet the configured authentication strength requirements.

## Exercise 11 – Authentication context for PIM elevation

### Solution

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

## Exercise 12 – Time-based Conditional Access

### Solution

Work through the full lab like this:

1. Open **Microsoft Entra admin center**.
2. Go to **Protection** > **Conditional Access** > **Policies**.
3. Create a policy named `CA - Time Window - Superman`.
4. Include `superman`.
5. Under **Target resources**, select **Office 365** as the test app for this lab.
6. Under **Grant**, select **Block access**.
7. Enable the policy.

Note on grant control behavior:
- In this lab design, the policy uses **Block access** and the `time` condition controls when that block is applied.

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
