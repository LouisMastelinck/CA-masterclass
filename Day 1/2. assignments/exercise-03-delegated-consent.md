# Exercise 3 Test delegated consent

## Part A Block self-consent and enable approval requests

In the isolated training tenant, use the lab admin (Global Administrator) to:

1. Open **Identity → Applications → Enterprise apps → Consent and permissions → User consent settings**. Record the original **User consent for applications** setting, select **Do not allow user consent**, and save.
2. Open **Entra ID → Enterprise apps → Consent and permissions → Admin consent settings**. Record the original setting and enable **Users can request admin consent to apps they are unable to consent to**. Under **Who can review admin consent requests**, select **Global Administrator** under **Roles (Preview)**. Leave request email notifications and expiration reminders enabled, and set the request expiry to **30 days**. Save. The workflow can take up to an hour to become active.

   ![Admin consent request settings with the Global Administrator role selected as a reviewer](images/exercise-03-admin-consent-reviewers.png)

## Part B Request delegated Mail.Read

Use Graph Explorer as Ethan to see how delegated permissions work.

1. Read Ethan's profile with `GET /v1.0/me`.
2. Request delegated `Mail.Read` for Graph Explorer. When **Need admin approval** appears, select **Request approval**, enter a short justification, and submit the request. If **Request approval** isn't shown, verify the workflow setting and allow up to an hour for it to become active.
3. As the lab admin (a Global Administrator), review the Graph Explorer request and grant consent.
4. Sign in to Graph Explorer as Ethan again, read his messages, and try reading Sara's. Ethan must have no mailbox delegation.

Scenario 1 — `GET /v1.0/me/messages?$top=1&$select=subject`:
- Status and result: ____________________

Scenario 2 — `GET /v1.0/users/sara.jenkins@<domain>/messages?$top=1&$select=subject`:
- Status and result: ____________________

Did approving `Mail.Read` let Ethan read everyone's mailbox? Explain why.

Leave both settings in place for the remaining exercises. Restore the recorded values during course cleanup if the tenant will be reused.

[Solution](<../3. solutions/exercise-03-delegated-consent-solution.md>)
