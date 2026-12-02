# Exercise 1 Try the defaults, then block them

Open the [Entra admin center](https://entra.microsoft.com) in separate browser profiles for Ethan and admin. Use the training tenant in both.

## Try it as Ethan

| Action | Where to click | What to check |
|---|---|---|
| Register an app | **Entra ID → App registrations → New registration**. Name it **Ethan Before**, select accounts in this directory only, then **Register**. | The app overview shows a client ID. |
| Create a group | **Entra ID → Groups → All groups → New group**. Choose **Security**, name it **Ethan Before**, choose **Assigned** membership, then **Create**. | Search **All groups** for the name. |
| Invite a guest | **Entra ID → Users → All users → New user → Invite external user**. Enter the first test guest's email and display name. Select **Review + invite → Invite**. | Search **All users** for the guest. |
| Read Sara's profile | **Entra ID → Users → All users → Sara → Properties**. Find **Job title**. | The prepared value is **Sales Representative**. |

## Block three actions as admin

Record the original value before changing each setting.

| Where to click | Setting | Select |
|---|---|---|
| **Entra ID → Users → User settings** | **Users can register applications** | **No → Save** |
| **Entra ID → Users → User settings** | **Users can create security groups** | **No → Save**. The same control is available under **Groups → General**, labelled **Users can create security groups in Microsoft Entra admin centers, API or PowerShell**. |
| **Entra ID → External Identities → External collaboration settings → Guest invite settings** | Who can invite guests | Choose the option for **specific admin roles**, then **Save**. |

Reopen each page and confirm the saved value.

## Test again

1. Sign out and back in as **Ethan**. Repeat the four actions above using **Ethan After** for the new app and group and the second test guest address.
2. Expect app registration, group creation, and the invitation to be unavailable or denied. Sara's job title should still be visible. None of the three settings changes what a member can read about colleagues.
3. Repeat the first three actions as **admin**. Register **Admin Test**, create the **Finance Access** security group, and invite the second guest. All three should succeed.

## Check the other defaults as admin

| Where to click | What to do | How to verify |
|---|---|---|
| **Entra ID → Users → User settings** | Set **Restrict non-admin users from creating tenants** to **Yes → Save**. | Reopen **User settings** and confirm **Yes**. |
| **Entra ID → External Identities → External collaboration settings → Guest user access** | Select the **most restrictive** option, which limits guests to their own directory objects. Select **Save**. | Refresh and confirm the same option is selected. |
| On the same page, **Collaboration restrictions** | Read the selected invitation rule. | Record **any domain**, **allow list**, or **block list**. If a list is selected, check **Target domains**. Leave the rule as found. |

Keep **Finance Access** for the later AU exercise. Remove the temporary apps, group, and guests created by this exercise when finished. Restore the recorded settings when the training tenant is reset.

Microsoft Learn covers the [user settings](https://learn.microsoft.com/en-us/entra/fundamentals/how-to-manage-user-profile-info), [security group control](https://learn.microsoft.com/en-us/graph/api/resources/defaultuserrolepermissions?view=graph-rest-1.0), [guest settings](https://learn.microsoft.com/en-us/entra/external-id/external-collaboration-settings-configure), and [invitation domains](https://learn.microsoft.com/en-us/entra/external-id/allow-deny-list).
