# Exercise 5 Test application consent

1. As lab admin, open **Entra ID → Enterprise apps → Application policies** and select **Restrict max password lifetime**. Set the status to **On**, **Applies to: All applications**, maximum lifetime **7 days**, then **Save**. Setting it needs Global Administrator, or Security Administrator together with Application Administrator. Application policies are free: no Workload ID Premium needed.
2. Open **Entra ID → App registrations → New registration**. Enter **Mail Reader**, choose accounts in this directory only, and select **Register**. In **Overview**, copy **Application (client) ID** and **Directory (tenant) ID**.
3. Open **API permissions**. On the delegated **User.Read** row, select **… → Remove permission** and confirm. Choose **Add a permission → Microsoft Graph → Application permissions**. Search for **Mail.Read**, select that exact permission, then **Add permissions**. Select **Grant admin consent for [training tenant] → Yes**. Refresh. Check the **Mail.Read** row shows **Application** and **Granted**.
4. Open **Certificates & secrets → Client secrets → New client secret**. Enter **Mailbox lab**, keep the default expiry (**180 days**), and select **Add**. Entra refuses the secret and points to the tenant policy. Open **New client secret** again, choose **Custom**, set the end date within 7 days, and select **Add**. Copy the **Value** while it is visible. Keep it private for the token prompt.
5. Load the helper in PowerShell 7:
   - **Azure Cloud Shell:** Select **PowerShell**. Cloud Shell can't access the course folder on your computer, so upload the single file `mail-test.ps1` from `Day 1/1. Lab Creation` using **Manage files → Upload**. It places the file in `$HOME`. Confirm it is there, then load it:

     ```powershell
     $helperPath = Join-Path $HOME 'mail-test.ps1'
     if (-not (Test-Path $helperPath)) { throw "Upload mail-test.ps1 to $HOME first." }
     . $helperPath
     ```

   - **Local PowerShell:** Open the course folder containing `1. Lab Creation`, then run:

     ```powershell
     . './1. Lab Creation/mail-test.ps1'
     ```

   Replace the three placeholders below. Enter the secret value when prompted. The Az version warning in Cloud Shell is unrelated; this helper does not use Az modules.

```powershell
$tenantId = '<tenant-id>'
$clientId = '<mail-reader-client-id>'
$domain = '<training-domain>'
$token = Request-MailToken -TenantId $tenantId -ClientId $clientId
Test-MailboxAccess -Token $token -Mailbox "ethan.reed@$domain"
Test-MailboxAccess -Token $token -Mailbox "sara.jenkins@$domain"
```

| | Result |
|---|---|
| Client secret with the default expiry | Refused: 180 days is longer than the 7-day maximum |
| Ethan's mailbox | 200 / Allowed |
| Sara's mailbox | 200 / Allowed |
| Who signed in | Nobody. Mail Reader used its own identity |

Check the exact error text in rehearsal, and whether the expiry list already hides the longer options.

**Check:** Both mailbox rows show **200 / Allowed**. Keep this PowerShell session, the app, and the secret for exercises 6–7. Leave the policy on: the 7-day secret outlasts the course day.

## Answers

1. `Mail.Read` as an **application** permission lets the app read every mailbox in the tenant. No user signs in, so there is no overlap with a user's own access to limit it. Ethan's delegated access in Graph Explorer only reached Ethan's own mail.
2. No. Application policies check a secret when it's **added**. Existing secrets keep working until they expire. Find and remove long-lived secrets yourself.
3. With a certificate, where only the app holds the private key, or with a federated credential, where it trusts a token from another identity provider such as GitHub Actions. Neither leaves a shared secret in a script or config file.
4. Set **Applies to** to **All applications with exclusions** and add the pipeline's service principal under **Excluded callers**. **Excluded apps** is different: it exempts the app being changed, not who changes it.

[Client credentials](https://learn.microsoft.com/en-us/entra/identity-platform/v2-oauth2-client-creds-grant-flow) · [Application policies](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/configure-app-management-policies) · [Enforce secret and certificate standards](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/tutorial-enforce-secret-standards) · [Manage Azure Cloud Shell files](https://learn.microsoft.com/en-us/azure/cloud-shell/use-the-shell-window) · [List messages](https://learn.microsoft.com/en-us/graph/api/user-list-messages?view=graph-rest-1.0)
