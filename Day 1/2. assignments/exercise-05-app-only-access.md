# Exercise 5 Test application consent

"Use a short-lived secret" is only advice. An **application policy** makes it a rule for every app in the tenant. Set the rule first, then build `Mail Reader` and run into it.

## Assignment

Your task is to:
- In **Entra ID → Enterprise apps → Application policies**, turn on **Restrict max password lifetime** for all applications, with a maximum of **7 days**.
- Register `Mail Reader` as a single-tenant app with no delegated permissions.
- Add Microsoft Graph **application** `Mail.Read` and grant admin consent.
- Add a client secret with the default expiry. Note what happens, then create a secret that fits the rule.
- Use PowerShell 7 and the supplied helper to request an app token and test both mailboxes.

### Run the mailbox test

In **Azure Cloud Shell**, select **PowerShell** and upload `mail-test.ps1` from `Day 1/1. Lab Creation` using **Manage files → Upload**. Replace the placeholders and paste the whole block. The first line loads the helper and produces no output; the remaining lines request the token and test both mailboxes.

```powershell
. ./mail-test.ps1
$tenantId = '<tenant-id>'
$clientId = '<mail-reader-client-id>'
$domain = '<training-domain>'
$token = Request-MailToken -TenantId $tenantId -ClientId $clientId
Test-MailboxAccess -Token $token -Mailbox "ethan.reed@$domain"
Test-MailboxAccess -Token $token -Mailbox "sara.jenkins@$domain"
```

For local PowerShell 7, open the course folder containing `1. Lab Creation` and replace the first line with `. './1. Lab Creation/mail-test.ps1'`.

| | Your prediction | Result |
|---|---|---|
| Client secret with the default expiry | ______ | ______ |

Ethan's mailbox — HTTP status: ____________________

Sara's mailbox — HTTP status: ____________________

Which user signed in for these mailbox requests? ____________________

1. Why can the app read Sara's mail, while a delegated Graph Explorer request as Ethan cannot?
2. Another app in the tenant got a two-year secret last year. Does the new rule affect it?
3. **Block password addition** stops all new secrets. How does an app prove who it is then?
4. A deployment pipeline must keep adding secrets while you move it to certificates. How do you let it, without switching the rule off?

Leave the rule on. Your secret lasts long enough for exercises 6 and 7.

[Solution](<../3. solutions/exercise-05-app-only-access-solution.md>)
