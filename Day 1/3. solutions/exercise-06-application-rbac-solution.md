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

- **1. Confirm the connection and tenant.** Run:

   ```powershell
   Get-ConnectionInformation | Format-List UserPrincipalName, TenantID, Organization
   ```

   Check that `UserPrincipalName` is the intended lab admin and `TenantID` matches **Entra ID → Overview** for this lab. `Organization` may be blank on an interactive connection; that alone does not indicate a wrong tenant. If the account or tenant is wrong, disconnect and sign in to the correct account.
- **2. Confirm the required roles are active.** The connected account needs an active **Exchange Administrator** role in Entra and Exchange authorization to assign the Application RBAC role—by membership in **Organization Management** or an equivalent delegating role assignment. If the Entra role was just activated or assigned, reconnect after it is active.
- **3. Restore and verify the IDs.** A new PowerShell session clears variables. `$spId` must be the Mail Reader enterprise application's **Object ID**; `$auId` must be the **App Mailboxes** administrative unit's Object ID. Assign them again if needed, then confirm the AU resolves:

   ```powershell
   $spId = '<mail-reader-enterprise-app-object-id>'
   $auId = '<app-mailboxes-object-id>'
   Get-AdministrativeUnit -Identity $auId | Format-List DisplayName, Id
   ```

   The result should show **App Mailboxes**. If an error says `-App` or `-RecipientAdministrativeUnitScope` is null or empty, stop and restore the corresponding variable before retrying.
- **4. Check the customization state.** Run:

   ```powershell
   Get-OrganizationConfig | Format-List IsDehydrated
   ```

   `True` means customization has not been enabled; run `Enable-OrganizationCustomization` once, then check again. `False` means it has already been enabled. Do not keep rerunning the enable command: Microsoft documents it as a one-time organization setting.
- **5. Retry once in a fresh Exchange connection.** If `IsDehydrated` is `False` and the account, roles, and IDs are correct, disconnect and reconnect to Exchange Online, then rerun `New-ManagementRoleAssignment`. The customization error alone does not prove that customization is disabled. Microsoft documents no 24-hour propagation guarantee for this error, and its Application RBAC guide does not identify trial tenants as unsupported. If it still fails, record the exact output and use a known-working lab or instructor demonstration.

Do not revoke the broad Entra `Mail.Read` grant in exercise 7 until the scoped Exchange assignment is confirmed. Otherwise, the app may lose access to **both** mailboxes.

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
