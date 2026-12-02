# Exercise 6 Add application RBAC

1. As lab admin, open **Entra ID → Roles & admins → Admin units → Add**. Enter **App Mailboxes**, leave **Restricted management administrative unit** at **No**, then select **Review + create → Create**.
2. Open **App Mailboxes → Users → Add member**. Search for **Ethan**, select the user, then **Select**. Refresh **Users** and confirm only Ethan appears. In **Overview** or **Properties**, copy the administrative unit's **Object ID**.
3. In the PowerShell session from exercise 5, enter the two object IDs below. For the service principal, use **Enterprise applications → Mail Reader → Overview → Object ID**. Sign in to Exchange as the prepared Exchange admin.

```powershell
Connect-ExchangeOnline -UserPrincipalName "admin@$domain"
$spId = '<mail-reader-enterprise-app-object-id>'
$auId = '<app-mailboxes-object-id>'
New-ServicePrincipal -AppId $clientId -ObjectId $spId -DisplayName 'Mail Reader'
New-ManagementRoleAssignment -Name 'Mail Reader Read' -App $spId -Role 'Application Mail.Read' -RecipientAdministrativeUnitScope $auId
```

4. Run both tests for each mailbox. The first command asks Exchange whether its role covers that mailbox. The second makes a real Graph request as Mail Reader.

```powershell
foreach ($mailbox in "ethan.reed@$domain", "sara.jenkins@$domain") {
    Test-ServicePrincipalAuthorization -Identity $spId -Resource $mailbox
    Test-MailboxAccess -Token $token -Mailbox $mailbox
}
```

| Mailbox | Exchange: InScope for Application Mail.Read | Graph |
|---|---|---|
| Ethan | True | 200 |
| Sara | False | 200 |

Sara's **200** comes from the tenant-wide Entra grant. Keep both grants until exercise 7.

[Exchange application RBAC](https://learn.microsoft.com/en-us/exchange/permissions-exo/application-rbac) · [Add AU members](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/admin-units-members-add)
