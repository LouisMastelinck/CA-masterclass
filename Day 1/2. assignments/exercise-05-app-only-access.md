# Exercise 5 Test application consent

"Use a short-lived secret" is only advice. An **application policy** makes it a rule for every app in the tenant. Set the rule first, then build `Mail Reader` and run into it.

## Assignment

Your task is to:
- In **Entra ID → Enterprise apps → Application policies**, turn on **Restrict max password lifetime** for all applications, with a maximum of **7 days**.
- Register `Mail Reader` as a single-tenant app with no delegated permissions.
- Add Microsoft Graph **application** `Mail.Read` and grant admin consent.
- Add a client secret with the default expiry. Note what happens, then create a secret that fits the rule.
- Use PowerShell 7 and the supplied helper to request an app token and test both mailboxes. These commands are for PowerShell, not the Azure CLI.

### Run the mailbox test

In **Azure Cloud Shell**, select **PowerShell**. Cloud Shell can't access the course folder on your computer, so upload the single file `mail-test.ps1` from `Day 1/1. Lab Creation` using **Manage files → Upload**. It uploads into your home directory. Load it and stop if the file is missing:

```powershell
$helperPath = Join-Path $HOME 'mail-test.ps1'
if (-not (Test-Path $helperPath)) { throw "Upload mail-test.ps1 to $HOME first." }
. $helperPath
```

In local PowerShell 7, open the course folder containing `1. Lab Creation` and load the helper with `. './1. Lab Creation/mail-test.ps1'`.

Once the helper is loaded, replace the placeholders and run:

```powershell
$tenantId = '<tenant-id>'
$clientId = '<mail-reader-client-id>'
$domain = '<training-domain>'
$token = Request-MailToken -TenantId $tenantId -ClientId $clientId
Test-MailboxAccess -Token $token -Mailbox "ethan.reed@$domain"
Test-MailboxAccess -Token $token -Mailbox "sara.jenkins@$domain"
```

| | Your prediction | Result |
|---|---|---|
| Client secret with the default expiry | ______ | ______ |

Ethan's mailbox — HTTP status: ____________________

Sara's mailbox — HTTP status: ____________________

Which user signed in for these mailbox requests? ____________________

1. Why can the app read Sara's mail when Ethan could not in Graph Explorer?
2. Another app in the tenant got a two-year secret last year. Does the new rule affect it?
3. **Block password addition** stops all new secrets. How does an app prove who it is then?
4. A deployment pipeline must keep adding secrets while you move it to certificates. How do you let it, without switching the rule off?

Leave the rule on. Your secret lasts long enough for exercises 6 and 7.

[Solution](<../3. solutions/exercise-05-app-only-access-solution.md>)
