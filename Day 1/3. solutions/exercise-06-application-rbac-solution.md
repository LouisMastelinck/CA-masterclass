# Exercise 6 Add application RBAC

1. As lab admin, open **Entra ID → Roles & admins → Admin units → Add**. Enter **App Mailboxes**, leave **Restricted management administrative unit** at **No**, then select **Review + create → Create**.
2. Open **App Mailboxes → Users → Add member**. Search for **Ethan**, select the user, then **Select**. Refresh **Users** and confirm only Ethan appears. In **Overview** or **Properties**, copy the administrative unit's **Object ID**.
3. In the PowerShell session from exercise 5, connect to Exchange Online and sign in as the prepared Exchange admin when prompted. Enter the two object IDs below. For the service principal, use **Enterprise applications → Mail Reader → Overview → Object ID**.

```powershell
Connect-ExchangeOnline
$spId = '<mail-reader-enterprise-app-object-id>'
$auId = '<app-mailboxes-object-id>'
New-ServicePrincipal -AppId $clientId -ObjectId $spId -DisplayName 'Mail Reader'
New-ManagementRoleAssignment -Name 'Mail Reader Read' -App $spId -Role 'Application Mail.Read' -RecipientAdministrativeUnitScope $auId
```

**What these commands do:**

| Command | Purpose |
|---|---|
| `Connect-ExchangeOnline` | Connects to Exchange Online. |
| `$spId = ...` | Stores the Mail Reader **Object ID** from **Enterprise applications**. This identifies the existing Entra service principal, not the app registration's Object ID. |
| `$auId = ...` | Stores the **App Mailboxes** administrative unit's Object ID. |
| `New-ServicePrincipal` | Creates an Exchange-side reference to the existing Entra service principal. It does **not** create another app or another Entra service principal. `$clientId` is the Application (client) ID; `$spId` is the enterprise application's Object ID. |
| `New-ManagementRoleAssignment` | Assigns Exchange's **Application Mail.Read** role to the app, scoped to mailboxes in **App Mailboxes**. |

Think of it as: **existing app → Exchange reference → scoped permission**. This Exchange assignment does not limit a separate tenant-wide Entra grant; exercise 7 removes that broad grant.

If `New-ServicePrincipal` reports that the object ID is already used, the Exchange service principal already exists; continue without recreating it.

**If the role assignment asks for `Enable-OrganizationCustomization`:**

- Check the connected account and tenant with `Get-ConnectionInformation | Format-List UserPrincipalName, TenantID, Organization`. Compare `TenantID` with the tenant ID in **Entra ID → Overview**. `Organization` can be blank for an interactive connection; that alone does not mean the tenant is wrong. If the tenant is wrong, disconnect and reconnect with the correct tenant account.
- Check `Get-OrganizationConfig | Format-List IsDehydrated`. If it is `True`, run `Enable-OrganizationCustomization` once, then retry the assignment. If it is `False`, customization is already enabled; do not keep rerunning the command.
- If customization is enabled but the assignment still fails, allow time and retry in a fresh Exchange session. Propagation is a possible cause, not a confirmed diagnosis. Reports of waiting up to 24 hours are unverified community guidance, not a Microsoft-documented guarantee.
- If enabling customization returns an error, investigate that error. Also verify the signed-in account has an active Exchange Administrator role and the required Exchange delegating role assignment.

You can revoke the broad Entra `Mail.Read` grant in exercise 7 while waiting, but the app may lose access to **both** mailboxes until the scoped Exchange assignment exists and takes effect. Do not expect the exercise 7 access results before then.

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

Example Exchange RBAC results: Ethan is in scope and Sara is outside the scope. The administrative unit object ID varies by tenant.

![Exchange authorization test for Ethan showing InScope True](images/exercise-06-ethan-in-scope.png)

![Exchange authorization test for Sara showing InScope False](images/exercise-06-sara-out-of-scope.png)

Sara's **200** comes from the tenant-wide Entra grant. Keep both grants until exercise 7.

[Exchange application RBAC](https://learn.microsoft.com/en-us/exchange/permissions-exo/application-rbac) · [Organization customization](https://learn.microsoft.com/en-us/powershell/module/exchangepowershell/enable-organizationcustomization?view=exchange-ps) · [Connection information](https://learn.microsoft.com/en-us/powershell/module/exchangepowershell/get-connectioninformation?view=exchange-ps) · [Add AU members](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/admin-units-members-add)
