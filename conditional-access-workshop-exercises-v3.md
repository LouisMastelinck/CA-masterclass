# Microsoft Entra Conditional Access Workshop – Exercise Sheet

> Split student-facing versions:
> - [Assignments](conditional-access-workshop-assignments.md)
> - [Solutions](conditional-access-workshop-solutions.md)

## Overview

This workshop gives you hands-on exercises for Microsoft Entra Conditional Access, authentication methods, SSPR, passkeys, compliant devices, authentication strengths, and PIM step-up scenarios. The exercises align with current Microsoft Entra capabilities and with observed Graph beta behavior for the time-based Conditional Access scenario.[cite:32][cite:46][cite:68][cite:70]

You will build policies, test sign-in behavior, and explain why access was allowed or blocked. In several exercises, the important part is not only building the policy, but also discovering why the result is different from what you first expected.

## Before you start

Make sure your lab environment includes:
- A Global Administrator account for setup.
- A break-glass account that you exclude from risky Conditional Access policies.
- Test user `batman`.
- Test user `superman`.
- A Windows device that can become compliant.
- A mobile device with Microsoft Authenticator.
- Outlook mobile or Outlook for Windows for sync testing.
- PowerShell 7 with Microsoft Graph modules, or Graph Explorer / REST tooling for the time-based policy exercise.[cite:47][cite:57][cite:60]

## Exercise 1 – Authentication methods baseline

### Goal

Configure the tenant authentication method policy so you start from a known baseline.

### Task

Set the following authentication methods:
- Passkeys (FIDO2): enable for all users.
- SMS: enable for all users.
- Microsoft Authenticator: enable for all users.
- Temporary Access Pass: enable for all users.
- Voice call: disable.
- Hardware OATH tokens: disable.

### Steps

1. Open **Microsoft Entra admin center**.
2. Go to **Protection** > **Authentication methods** > **Policies**.
3. Open each method and configure the assignments.
4. Enable Passkeys (FIDO2), SMS, Microsoft Authenticator, and Temporary Access Pass for **All users**.
5. Disable Voice call and Hardware OATH tokens.
6. Save the changes.

### Expected result

Only the enabled methods are available for new registration and sign-in use.

### Solution check

Open the authentication methods policy and verify each method matches the requested state.

## Exercise 2 – Require MFA for Batman only

### Goal

Create a Conditional Access policy that requires MFA for `batman` only while excluding your break-glass account.

### Task

- Include `batman`.
- Exclude your BG account.
- Require MFA.
- Target all cloud apps.

### Steps

1. Go to **Protection** > **Conditional Access** > **Policies**.
2. Create a new policy named `CA - Require MFA - Batman`.
3. Under **Users**, include `batman` and exclude the BG account.
4. Under **Target resources**, select **All cloud apps**.
5. Under **Grant**, select **Grant access** and **Require multifactor authentication**.
6. Enable the policy.

### Expected result

When `batman` signs in, MFA is required. Your BG account is not affected.

### Solution check

Test both accounts and compare the difference.

## Exercise 3 – SSPR with one method

### Goal

Configure SSPR so users need two authentication methods to reset their password.

### Task

- Configure SSPR to require 2 methods.
- Create a group named `SSPR-Enabled` and add `batman` to it.
- Let `batman` register a phone number as SMS.

### Steps

1. Create a security group named `SSPR-Enabled`.
2. Add `batman` to `SSPR-Enabled`.
3. Go to **Protection** > **Password reset**.
4. Enable SSPR for the intended scope and target group `SSPR-Enabled`.
5. Set **Number of methods required to reset** to **2**.
6. Save the configuration.
7. Sign in as `batman` and go to **Security info**.
8. Register a phone number for SMS.

### Expected result

`batman` must have at least two registered methods to satisfy the SSPR requirement, because he is in the `SSPR-Enabled` scope.

### Solution check

Verify that `batman` has two methods registered and the SSPR configuration shows two required methods.

## Exercise 4 – Register SMS, then block SMS for Batman

### Goal

Show that a registered method is not the same as an allowed authentication method for sign-in.

### Task

- First let `batman` register SMS.
- Then change the tenant policy so SMS is no longer allowed.
- Sign out and sign in again as `batman`.
- Write down what happens.

### Steps

1. Make sure Exercise 3 is complete and `batman` has an SMS method registered.
2. Return to **Authentication methods** > **Policies**.
3. Disable SMS or remove its assignment for the relevant user scope.
4. Save the configuration.
5. Sign out `batman`.
6. Sign back in as `batman` to a cloud app protected by MFA.

### Expected result

The phone number can still exist in Security info, but SMS can no longer be used as a valid MFA method after the tenant policy disables it.

### Solution check

Explain the difference between **registered method** and **allowed sign-in method**.

## Exercise 4A – Discover and disable the administrator SSPR policy

### Goal

Discover that administrator accounts have separate SSPR behavior and disable that behavior for this lab. Microsoft documents administrator reset policy differences for privileged accounts, and disabling admin SSPR means those admins can no longer reset via SSPR even if a user policy exists.[cite:70][cite:71][cite:75][cite:80]

### Task

- Test SSPR with a normal user.
- Test SSPR with an administrator account.
- Find out why the behavior is different.
- Disable administrator SSPR.
- Test again.

### Hints

Do not jump straight to the answer. First ask yourself:
- Why does the admin account behave differently from the normal user?[cite:70]
- Is there a separate administrator reset policy?[cite:70][cite:80]
- Can this be disabled?[cite:20][cite:24]

### Steps

1. Open the SSPR experience with a normal user account.
2. Repeat the same test with an account that has an administrator role.
3. Compare the behavior and document the difference.[cite:70]
4. Review the Microsoft Entra SSPR policy guidance for **administrator reset policy differences**.[cite:70]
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

### Expected result

You discover that privileged accounts are handled differently for SSPR, and after disabling admin SSPR, the admin account can no longer use that reset path.[cite:70][cite:75][cite:80]

### Solution check

Explain why excluding admins from the normal user SSPR scope may still not be enough on its own.[cite:71]

## Exercise 5 – Block Superman only from the current WAN IP

### Goal

Create a location-based Conditional Access policy that blocks `superman` only from your current public IP address.

### Task

- Determine your current public WAN IP.
- Create a named location using `x.x.x.x/32`.
- Block `superman` from signing in from that location only.
- Allow sign-in from all other locations.

### Steps

1. Determine your current public IP address from a browser.
2. In Entra admin center, go to **Protection** > **Conditional Access** > **Named locations**.
3. Create a named location containing the single public IP in CIDR format `x.x.x.x/32`.
4. Create a new CA policy named `CA - Block Superman from Current IP`.
5. Under **Users**, include `superman`.
6. Under **Target resources**, select **All cloud apps**.
7. Under **Conditions** > **Locations**, include the named location you created.
8. Under **Access controls**, choose **Block access**.
9. Enable the policy.

### Expected result

`superman` is blocked only from that one public IP.

### Solution check

Test from the current network and then explain why `/32` is used.

## Exercise 6 – Two ways to require compliant Windows devices

### Goal

Build two separate CA policies that produce the same practical result: only compliant Windows devices are allowed.

### Task

Create two different policy designs that both result in access being granted only from compliant Windows devices.

### Steps – Option A

1. Create a policy named `CA - Windows - Require Compliant Device`.
2. Include the intended users.
3. Target **All cloud apps** or a selected app set.
4. Under **Conditions** > **Device platforms**, include **Windows**.
5. Under **Grant**, select **Grant access** and **Require device to be marked as compliant**.
6. Enable the policy.

### Steps – Option B

1. Create a second policy named `CA - Block Noncompliant Windows`.
2. Include the same users.
3. Under **Target resources**, select **All resources (formerly All cloud apps)**.
4. Under **Conditions** > **Device platforms**, include **Windows**.
5. Under **Conditions** > **Filter for devices**, set **Configure** to **Yes**, **Devices matching the rule** to **Include filtered devices**, and use rule `device.isCompliant -ne True`.
6. Under **Grant**, select **Block access**.
7. Enable the policy.
8. Validate the result from the Conditional Access block message and sign-in logs (trial tenants might not have a compliant device available for positive testing). A common indicator is `AADSTS53003`.

### Expected result

Both policy designs produce the same effective outcome, and in trial tenants this can be proven through block message and sign-in log evidence.

### Solution check

Explain why different CA designs can still lead to the same access decision.

## Exercise 7 – No compliant or managed device, no sync

### Goal

Prevent Office 365 synchronization on unmanaged or noncompliant devices.

### Task

- Create a CA policy targeting Office 365.
- Do not allow sync unless the device is compliant or managed.
- Validate with Outlook mobile or Outlook on Windows.

### Steps

1. Make sure the test user has the required license.
2. Create a new CA policy named `CA - O365 Sync - Require Managed or Compliant`.
3. Include the target test users.
4. Under **Target resources**, select **Office 365**.
5. Under **Grant**, require device compliance or the management state your lab uses.
6. Enable the policy.
7. Add the account to Outlook and observe sync behavior.

### Expected result

Office 365 sync is blocked on devices that do not meet the configured device trust requirement.

### Solution check

Compare behavior on a compliant device versus a noncompliant or unmanaged device.

## Exercise 8 – Enable and register passkeys

### Goal

Enable passkeys for all users and register a passkey through the modern Entra flow.

### Task

- Enable Passkeys (FIDO2) for all users.
- Review the passkey configuration settings.
- Register a passkey using `https://aka.ms/mysecurityinfo`.

### Steps

1. Go to **Authentication methods** > **Policies** > **Passkeys (FIDO2)**.
2. Enable the method for **All users**.
3. Review configuration options such as attestation behavior.
4. On a supported mobile device, confirm Microsoft Authenticator is updated and passkey-related settings are enabled.
5. Browse to [Security info](https://aka.ms/mysecurityinfo).
6. Select **Add sign-in method** > **Passkey** > **Add**.
7. Complete the sign-in challenge and store the passkey using Microsoft Authenticator.
8. Finish the browser verification.

### Expected result

The passkey appears in Security info and can be used later as a strong sign-in method.

### Solution check

Verify the passkey registration exists and explain why it is stronger than SMS.

## Exercise 8A – Split passkey types by user group

### Goal

Configure passkey access so one group can use only device-bound passkeys while another group can use both device-bound and synced passkeys.

### Task

- Create one group for device-bound passkeys only.
- Create one group for all passkey types.
- Configure passkey profiles and assign them to the right groups.
- Validate behavior with test users.

### Steps

1. Go to **Protection** > **Authentication methods** > **Policies** > **Passkey (FIDO2)** > **Configure**.
2. Make sure passkey profiles are enabled.
3. Create groups `Passkey-DeviceBound-Only` and `Passkey-All-Types`.
4. Add `superman` to `Passkey-DeviceBound-Only`.
5. Add `batman` to `Passkey-All-Types`.
6. Create profile `DeviceBoundOnly-Profile` and set **Passkey type** to **Device-bound** only.
7. Assign `DeviceBoundOnly-Profile` to `Passkey-DeviceBound-Only`.
8. Create profile `AllTypes-Profile` and set **Passkey type** to **Device-bound** and **Synced**.
9. Assign `AllTypes-Profile` to `Passkey-All-Types`.
10. Validate registration behavior at [Security info](https://aka.ms/mysecurityinfo) for both users.

### Expected result

- `superman` is limited to device-bound passkey options.
- `batman` can use device-bound and synced passkey options.

### Solution check

Explain why admins and privileged users are often restricted to device-bound passkeys while standard users can use synced passkeys.

## Exercise 9 – Custom authentication strength

### Goal

Create a custom authentication strength that allows only selected methods for stronger and controlled sign-in.

### Task

- Create a custom authentication strength.
- Allow only Windows Hello for Business, TAP (one-time use), TAP (multi-use), and Passkey (FIDO2).
- Confirm it is available in Conditional Access grant controls.

### Steps

1. Go to **Protection** > **Conditional Access** > **Authentication strengths**.
2. Select **New authentication strength**.
3. Name it `CustomAuthStrength-Admins`.
4. Select only these methods:
  - **Windows Hello for Business**
  - **Temporary Access Pass (one-time use)**
  - **Temporary Access Pass (multi-use)**
  - **Passkey (FIDO2)**
5. Remove any other selected methods.
6. Save the custom authentication strength.
7. Open a Conditional Access policy and verify this custom strength appears under **Grant** > **Require authentication strength**.

### Expected result

The custom authentication strength is created and can be selected in Conditional Access policies.

### Solution check

List the exact methods included and explain why other methods were excluded.

## Exercise 10 – Require passkey for Exchange Administrators

### Goal

Require strong phishing-resistant authentication for a privileged role.

### Task

- Assign `superman` the Exchange Administrator role.
- Register a passkey or FIDO2 key for `superman`.
- Create a CA policy so Exchange Administrators must use FIDO2 authentication.

### Steps

1. Assign `superman` the **Exchange Administrator** role.
2. Make sure `superman` has a registered passkey or FIDO2 security key.
3. Create or use an authentication strength that requires passkey/FIDO2 methods.
4. Create a new CA policy targeting users with the **Exchange Administrator** role.
5. Under **Target resources**, select **All resources (formerly All cloud apps)**.
6. Under **Grant**, require the selected authentication strength that enforces FIDO2 or passkey usage.
7. Enable the policy and test sign-in.

### Expected result

Users in scope for the targeted privileged role must satisfy the configured phishing-resistant authentication strength.

### Solution check

Test a weaker method and explain why it is not enough.

## Exercise 11 – Authentication context for PIM elevation

### Goal

Configure a step-up control so that activating the Security Administrator role through PIM requires reauthentication.

### Task

- Configure an authentication context.
- Link it to a Conditional Access policy.
- Apply it to PIM role activation for Security Administrator.

### Steps

1. Go to **Protection** > **Conditional Access** > **Authentication context**.
2. Create a new authentication context for privileged role activation.
3. Create a CA policy targeting that authentication context and require the desired control.
4. Open **Privileged Identity Management** role settings for **Security Administrator**.
5. Configure the role activation settings to use the authentication context you created.
6. Test activation with an eligible account.

### Expected result

When the role is activated through PIM, reauthentication is triggered.

### Solution check

Describe the difference between standard sign-in protection and PIM step-up protection.

## Exercise 12 – Time-based Conditional Access

### Goal

Build a time-based Conditional Access policy and learn how to edit the policy JSON through Microsoft Graph beta. Community research shows the new **Time** condition currently works through Graph beta for user and group-based policies, while the portal does not expose it cleanly and other policy types are not consistently working.[cite:32][cite:35][cite:36][cite:46][cite:68]

### Scenario

`superman` may access a sensitive app only during office hours. Outside the approved time window, access must be blocked.[cite:32]

### Task

- Create a base Conditional Access policy in the portal.
- Use **Office 365** as the test app under **Target resources**.
- Use **Block access** under **Grant controls** for the base policy.
- Retrieve the JSON for that policy.
- Add a `time` condition to the JSON.
- Update the policy through Graph beta.
- Test the sign-in result.

### Step 1 – Create the base policy

1. Open **Microsoft Entra admin center**.
2. Go to **Protection** > **Conditional Access** > **Policies**.
3. Create a policy named `CA - Time Window - Superman`.
4. Include `superman`.
5. Under **Target resources**, select **Office 365** as the test app for this lab.
6. Under **Grant**, select **Block access**.
7. Enable the policy.

### Step 2 – Get the policy ID

You need the policy ID so you can retrieve and update it.

You can get it in several ways:
- Open the policy and copy the object ID if visible.
- Query Graph for the policy by name.

Example REST query:

```http
GET https://graph.microsoft.com/beta/identity/conditionalAccess/policies?$filter=displayName eq 'CA - Time Window - Superman'
```

Graph supports retrieving Conditional Access policies and their properties through the API.[cite:46][cite:68][cite:82]

### Step 3 – Retrieve the JSON

You now need the full JSON so you can see the structure before editing it.

#### Option A – PowerShell

```powershell
Connect-MgGraph -Scopes "Policy.Read.All","Policy.ReadWrite.ConditionalAccess"
Select-MgProfile beta
Get-MgBetaIdentityConditionalAccessPolicy -ConditionalAccessPolicyId <policyId> | ConvertTo-Json -Depth 15
```

#### Option B – REST

```http
GET https://graph.microsoft.com/beta/identity/conditionalAccess/policies/<policyId>
```

Graph documents that Conditional Access policies can be read and updated programmatically, and Graph PowerShell exposes cmdlets for retrieving and updating them.[cite:46][cite:47][cite:60][cite:68][cite:81]

### Step 4 – Understand what you are editing

When you look at the JSON, focus on these sections:
- `displayName`
- `state`
- `conditions`
- `grantControls`
- `sessionControls`

The section you need to change is **`conditions`**.[cite:46]

### Step 5 – Add the time block

Do **not** try to guess the structure. Use the workshop snippet below and add it inside the `conditions` block.

Use this snippet:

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

### Step 6 – Update the policy

#### Option A – PowerShell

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

#### Option B – REST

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

### Step 7 – Validate the result

1. Open the policy again in the portal.
2. Notice that the portal does not give you a clean editor for the time condition.[cite:32]
3. Retrieve the JSON again.
4. Confirm that the `time` block now exists.
5. Explain why this feature is difficult to manage through the GUI alone.

### Step 8 – Test the behavior

1. Sign in as `superman` during the allowed time window.
2. Confirm the expected sign-in result.
3. Test outside the allowed time window, or temporarily change the hours during the lab.
4. Confirm that the result changes based on the configured time condition.[cite:32]
5. Review the sign-in logs.

### Expected result

You can explain how to retrieve the policy JSON, where the `time` block belongs, how to update the policy, and how the sign-in behavior changes outside the allowed time window.

### Solution check

You should be able to answer all of these:
- How did you get the JSON?
- Which section did you edit?
- What values define the time window?
- Why is this not manageable in the portal alone?

## Troubleshooting checklist

Use this checklist when your result is not what you expected:
- Verify the user is in scope and not excluded.
- Confirm the targeted cloud app matches the test scenario.
- Check sign-in logs to see which policy applied.
- Confirm device compliance state where device-based controls are used.
- Confirm registered authentication methods are also still allowed by policy.
- Confirm named locations use the correct public IP and CIDR format.
- Confirm you have the correct license level.
- For the time-based lab, always retrieve the JSON again after the update and confirm the `time` block exists.[cite:46][cite:60][cite:68]

## Instructor answer key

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
