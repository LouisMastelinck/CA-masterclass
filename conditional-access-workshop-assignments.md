# Microsoft Entra Conditional Access Workshop – Assignments

## Overview

In this workshop, you will work hands-on with Microsoft Entra Conditional Access, authentication methods, SSPR, passkeys, compliant devices, authentication strengths, and PIM step-up scenarios. The exercises align with current Microsoft Entra capabilities and with observed Graph beta behavior for the time-based Conditional Access scenario.[cite:32][cite:46][cite:68][cite:70]

Your goal is not only to build each configuration, but also to test the outcome and explain why access was allowed or blocked.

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

### Assignment

Configure your tenant authentication method policy so that you start from a known baseline.

Set the following authentication methods:
- Passkeys (FIDO2): enable for all users.
- SMS: enable for all users.
- Microsoft Authenticator: enable for all users.
- Temporary Access Pass: enable for all users.
- Voice call: disable.
- Hardware OATH tokens: disable.

When you are done, verify that only the enabled methods are available for new registration and sign-in use.

## Exercise 2 – Require MFA for Batman only

### Assignment

Create a Conditional Access policy that requires MFA for `batman` only.

Your policy must:
- Include `batman`.
- Exclude your break-glass account.
- Require MFA.
- Target all cloud apps.

After you create the policy, run these explicit test scenarios and fill in your experience:

Scenario 1 - Batman to office.com
- Test: Sign in as `batman` at `https://portal.office.com`.
- What was the experience? (fill in): ________________________________

Scenario 2 - Batman to portal.azure.com
- Test: Sign in as `batman` at `https://portal.azure.com`.
- What was the experience? (fill in): ________________________________

Scenario 3 - Break-glass to office.com
- Test: Sign in as break-glass at `https://portal.office.com`.
- What was the experience? (fill in): ________________________________

Scenario 4 - Break-glass to portal.azure.com
- Test: Sign in as break-glass at `https://portal.azure.com`.
- What was the experience? (fill in): ________________________________

When you finish, compare your observations against policy scope and exclusions.

## Exercise 3 – SSPR with one method

### Assignment

Configure SSPR so that users need two authentication methods to reset their password.

Create a group named `SSPR-Enabled`, add `batman` to that group, and scope SSPR to this group.

Then sign in as `batman` and register enough methods to satisfy a two-method reset requirement (for example SMS and Microsoft Authenticator).

When you finish, confirm that two registered methods are required to meet the SSPR requirement.

## Exercise 4 – Register SMS, then block SMS for Batman

### Assignment

Show that a registered authentication method is not the same as an allowed sign-in method.

Your task is to:
- Let `batman` register SMS first.
- Change the tenant policy so SMS is no longer allowed.
- Sign out and sign in again as `batman`.
- Record what happens.

At the end, explain the difference between a registered method and an allowed sign-in method.

## Exercise 4A – Discover and disable the administrator SSPR policy

### Assignment

Investigate why an administrator account behaves differently from a normal user in SSPR, and then disable that administrator-specific behavior for this lab. Microsoft documents administrator reset policy differences for privileged accounts, and disabling admin SSPR means those admins can no longer reset via SSPR even if a user policy exists.[cite:70][cite:71][cite:75][cite:80]

Your task is to:
- Test SSPR with a normal user.
- Test SSPR with an administrator account.
- Find out why the behavior is different.
- Disable administrator SSPR.
- Test again.

Use these questions to guide your investigation:
- Why does the admin account behave differently from the normal user?[cite:70]
- Is there a separate administrator reset policy?[cite:70][cite:80]
- Can this be disabled?[cite:20][cite:24]

## Exercise 5 – Block Superman only from the current WAN IP

### Assignment

Create a location-based Conditional Access policy that blocks `superman` only from your current public IP address.

Your task is to:
- Determine your current public WAN IP.
- Create a named location using `x.x.x.x/32`.
- Block `superman` from signing in from that location only.
- Allow sign-in from all other locations.

When you finish, test from the current network and explain why `/32` is used.

## Exercise 6 – Two ways to require compliant Windows devices

### Assignment

Create two different Conditional Access policy designs that both result in access being granted only from compliant Windows devices.

In a trial tenant, you might not have a compliant device available for positive testing. Validate your result by using the Conditional Access block message and sign-in logs.

When you finish, explain why two different policy designs can still lead to the same access decision.

## Exercise 7 – No compliant or managed device, no sync

### Assignment

Prevent Office 365 synchronization on unmanaged or noncompliant devices.

Your task is to:
- Create a CA policy targeting Office 365.
- Do not allow sync unless the device is compliant or managed.
- Validate the result with Outlook mobile or Outlook on Windows.

When you finish, compare the behavior on a compliant device and a noncompliant or unmanaged device.

## Exercise 8 – Enable and register passkeys

### Assignment

Enable passkeys for all users and register a passkey through the modern Entra flow.

Your task is to:
- Enable Passkeys (FIDO2) for all users.
- Review the passkey configuration settings.
- Register a passkey using `https://aka.ms/mysecurityinfo`.

When you finish, verify that the passkey appears in Security info and explain why it is stronger than SMS.

## Exercise 8A – Split passkey types by user group

### Assignment

Configure passkey access so different user groups can use different passkey types.

Your task is to:
- Create one group that is allowed to use only **device-bound passkeys**.
- Create one group that is allowed to use **all passkey types** (device-bound and synced).
- Configure passkey profiles in Microsoft Entra Authentication methods and assign each profile to the correct group.
- Validate the registration experience for each group.

Suggested test mapping:
- `superman` -> device-bound only
- `batman` -> all passkey types

When you finish, explain why privileged users are often restricted to device-bound passkeys while standard users can be allowed synced passkeys.

## Exercise 9 – Custom authentication strength

### Assignment

Create a custom authentication strength that allows only selected phishing-resistant and bootstrap methods.

Your task is to:
- Go to **Protection** > **Conditional Access** > **Authentication strengths**.
- Create a new custom authentication strength named `CustomAuthStrength-Admins`.
- Allow only these methods:
	- **Windows Hello for Business**
	- **Temporary Access Pass (one-time use)**
	- **Temporary Access Pass (multi-use)**
	- **Passkey (FIDO2)**
- Save the authentication strength.

When you finish, confirm the custom strength is available to select in Conditional Access grant controls.

## Exercise 10 – Require passkey for Exchange Administrators

### Assignment

Require strong phishing-resistant authentication for a privileged role.

Your task is to:
- Assign `superman` the Exchange Administrator role.
- Register a passkey or FIDO2 key for `superman`.
- Create a CA policy so Exchange Administrators must use FIDO2 authentication.
- Scope **Target resources** to **All resources (formerly All cloud apps)**.

When you finish, test a weaker method and explain why it is not enough.

## Exercise 11 – Authentication context for PIM elevation

### Assignment

Configure a step-up control so that activating the Security Administrator role through PIM requires reauthentication.

Your task is to:
- Configure an authentication context.
- Link it to a Conditional Access policy.
- Apply it to PIM role activation for Security Administrator.

When you finish, describe the difference between standard sign-in protection and PIM step-up protection.

## Exercise 12 – Time-based Conditional Access

### Assignment

Build a time-based Conditional Access policy and learn how to edit the policy JSON through Microsoft Graph beta. Community research shows the new **Time** condition currently works through Graph beta for user and group-based policies, while the portal does not expose it cleanly and other policy types are not consistently working.[cite:32][cite:35][cite:36][cite:46][cite:68]

Scenario:

`superman` may access a sensitive app only during office hours. Outside the approved time window, access must be blocked.[cite:32]

Your task is to:
- Create a base Conditional Access policy in the portal.
- Use **Office 365** as the test app under **Target resources**.
- Use **Block access** under **Grant controls** for the base policy.
- Retrieve the JSON for that policy.
- Add a `time` condition to the JSON.
- Update the policy through Graph beta.
- Test the sign-in result.

When you finish, you should be able to explain:
- How you retrieved the JSON.
- Which section you edited.
- Which values define the time window.
- Why this is difficult to manage through the portal alone.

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
