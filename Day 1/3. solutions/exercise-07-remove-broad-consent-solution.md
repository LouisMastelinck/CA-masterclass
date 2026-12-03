# Exercise 7 Prove the RBAC limit

1. As lab admin, open **Entra ID → Enterprise applications → All applications → Mail Reader → Permissions → Admin consent**. Find **Microsoft Graph / Mail.Read**, type **Application**. On that row select **… → Revoke permission** and confirm. Refresh and check the grant has disappeared.
2. Open **Entra ID → App registrations → All applications → Mail Reader → API permissions**. On **Mail.Read** select **… → Remove permission** and confirm. Step 1 revoked access. This step removes it from the list the app requests.
3. In the PowerShell session from exercise 6, request a fresh token. Enter the same secret value. Leave **Mail Reader Read** assigned in Exchange.

```powershell
$token = Request-MailToken -TenantId $tenantId -ClientId $clientId
foreach ($mailbox in "ethan.reed@$domain", "sara.jenkins@$domain") {
    Test-ServicePrincipalAuthorization -Identity $spId -Resource $mailbox
    Test-MailboxAccess -Token $token -Mailbox $mailbox
}
```

| Mailbox | Exchange: InScope | Graph after the change takes effect |
|---|---|---|
| Ethan | True | 200 / Allowed |
| Sara | False | 403 / Denied |

Example result after the change takes effect (the domain and administrative unit ID are anonymized):

![Exchange RBAC and Graph results showing Ethan allowed and Sara denied](images/exercise-07-scoped-mail-results.png)

If Sara still returns **200**, confirm the broad grant is gone and check for another mail role. Exchange can cache access for 30 minutes to 2 hours. Continue with exercise 8 and repeat step 3 later. A **401** or **404** leaves the test inconclusive.

[Revoke an admin grant](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/manage-application-permissions) · [Exchange permissions and caching](https://learn.microsoft.com/en-us/exchange/permissions-exo/application-rbac)
