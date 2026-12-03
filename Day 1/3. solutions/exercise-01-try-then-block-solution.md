# Exercise 1 Try the defaults, then block them

Open the [Entra admin center](https://entra.microsoft.com) in separate browser profiles for Ethan and admin. Use the training tenant in both.

## Try it as Ethan

| Action | Where to click | What to check |
|---|---|---|
| Register an app | **Entra ID → App registrations → New registration**. Name it **Ethan Before**, select accounts in this directory only, then **Register**. | The app overview shows a client ID. |
| Create a security group | **Entra ID → Groups → All groups → New group**. Choose **Security**, name it **Ethan Before**, choose **Assigned** membership, then **Create**. | Search **All groups** for the name. |
| Create a Microsoft 365 group | On **New group**, choose **Microsoft 365**, name it **Ethan M365 Before**, choose **Assigned** membership, then **Create**. | Search **All groups** for the name. If creation is already unavailable, record that result. |
| Invite a guest | **Entra ID → Users → All users → New user → Invite external user**. Enter the first test guest's email and display name. Select **Review + invite → Invite**. | Search **All users** for the guest. |
| Read Sara's profile | **Entra ID → Users → All users → Sara → Properties**. Find **Job title**. | The prepared value is **Sales Representative**. |

## Block these actions as admin

Record the original value before changing each setting.

| Where to click | Setting | Select |
|---|---|---|
| **Entra ID → Users → User settings** | **Users can register applications** | **No → Save** |
| **Entra ID → Users → User settings** | **Users can create security groups** | **No → Save**. The same control is available under **Groups → General**, labelled **Users can create security groups in Microsoft Entra admin centers, API or PowerShell**. |
| **Entra ID → Groups → Settings → General** | **Users can create Microsoft 365 groups in Azure portals, API or PowerShell** | **No → Save**. This is separate from the security-group setting. |
| **Entra ID → External Identities → External collaboration settings → Guest invite settings** | Who can invite guests | Choose the option for **specific admin roles**, then **Save**. |

Reopen each page and confirm the saved value.

> [!NOTE]
> Changes may not take effect immediately. Allow 15–30 minutes before retesting; Microsoft says the group creation settings can take up to 15 minutes to apply.

## Test again

1. Sign out and back in as **Ethan**. Repeat the actions above using **Ethan After** for the new app and security group, **Ethan M365 After** for the Microsoft 365 group, and the second test guest address.
2. Expect app registration, both group types, and the invitation to be unavailable or denied. If Microsoft 365 group creation already failed before the change, record the test as inconclusive rather than proof of the change. Sara's job title should still be visible; these settings do not change what a member can read about colleagues.
3. As **admin**, register **Admin Test**, create the **Finance Access** security group, and invite the second guest. All three should succeed.

## Check the other defaults as admin

| Where to click | What to do | How to verify |
|---|---|---|
| **Entra ID → Users → User settings** | Set **Restrict non-admin users from creating tenants** to **Yes → Save**. | Reopen **User settings** and confirm **Yes**. |
| **Entra ID → External Identities → External collaboration settings → Guest user access** | Select the **most restrictive** option, which limits guests to their own directory objects. Select **Save**. | Refresh and confirm the same option is selected. |
| On the same page, **Collaboration restrictions** | Read the selected invitation rule. | Record **any domain**, **allow list**, or **block list**. If a list is selected, check **Target domains**. Leave the rule as found. |

Keep **Finance Access**; Exercise 9 uses it.

Microsoft Learn covers the [user settings](https://learn.microsoft.com/en-us/entra/fundamentals/how-to-manage-user-profile-info), [group creation settings](https://learn.microsoft.com/en-us/entra/identity/users/groups-self-service-management#group-settings), [guest settings](https://learn.microsoft.com/en-us/entra/external-id/external-collaboration-settings-configure), and [invitation domains](https://learn.microsoft.com/en-us/entra/external-id/allow-deny-list).
