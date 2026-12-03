# Exercise 3 Test delegated consent

## Part A Configure consent settings

1. In the isolated training tenant, sign in to the Microsoft Entra admin center as the lab **Global Administrator**. Open **Identity → Applications → Enterprise apps → Consent and permissions → User consent settings**. Record the original **User consent for applications** setting, select **Do not allow user consent**, and save. Then open **Entra ID → Enterprise apps → Consent and permissions → Admin consent settings**. Record the original setting, set **Users can request admin consent to apps they are unable to consent to** to **Yes**, and select **Global Administrator** under **Roles (Preview)** as a reviewer. Keep request email notifications and expiration reminders enabled, set request expiry to **30 days**, and save. It can take up to an hour for the workflow to become active.
2. Before testing, reopen **Admin consent settings** and confirm **Users can request admin consent to apps they are unable to consent to** is **Yes** and **Global Administrator** is listed as a reviewer.

## Part B Inspect Sessionize sign-in

In a private browser window, open [Sessionize's sign-in page](https://sessionize.com/create-account), select **Microsoft**, and use **Ethan's training account**, not a work or personal account. If a consent or approval prompt appears, inspect the app publisher and requested permissions. Do not accept or submit a request. The exact prompt and permissions depend on the app and tenant; do not assume they include `Mail.Read`.

Sessionize is an external service. If access was already granted, signing in can share profile details or create an account without a separate consent prompt. If no prompt appears, stop and record the result; it doesn't prove what permissions were granted.

## Optional: Request delegated Mail.Read with Graph Explorer

1. Open [Graph Explorer](https://developer.microsoft.com/en-us/graph/graph-explorer), sign in as **Ethan**, and run `GET https://graph.microsoft.com/v1.0/me`. Check Ethan's user principal name in **Response preview**.
2. Run `GET https://graph.microsoft.com/v1.0/me/messages?$top=1&$select=subject`. Under **Modify permissions**, find **Mail.Read** and select **Consent**. When **Need admin approval** appears, select **Request approval**. In the **Approval required** dialog, enter a short justification to enable **Request approval**, then submit. This sends a request for review; it does not grant consent. If **Request approval** isn't shown, verify the workflow setting and allow up to an hour for it to become active. You can also find permissions under **profile avatar → Consent to permissions**.

   ![Graph Explorer's approval-required prompt and justification field](images/exercise-03-approval-required.png)

3. Switch to the account you used to create the training tenant (the lab Global Administrator selected as reviewer), then open **Entra ID → Enterprise apps → Activity → Admin consent requests**. The request is available under **My Pending** or **All (Preview)**. In **All (Preview)**, select **Graph Explorer**, then choose **Review permissions and consent** in the **Details** pane. Check the requested permission and requester, then approve by granting admin consent.

   ![Admin consent requests page with the Graph Explorer request selected](images/exercise-03-admin-consent-request-review.png)

4. Sign back in to Graph Explorer as Ethan and run the two message requests below. Replace `<domain>` with Sara's training domain and record each HTTP status.

| Request URL | Expected |
|---|---|
| `https://graph.microsoft.com/v1.0/me/messages?$top=1&$select=subject` | **200** and an entry from Ethan's mailbox |
| `https://graph.microsoft.com/v1.0/users/sara.jenkins@<domain>/messages?$top=1&$select=subject` | **403** because Ethan has no access to Sara's mailbox |

After approval, the request for Ethan's messages should return **200**, as in this example:

![Successful Graph Explorer request returning a message from Ethan's mailbox](images/exercise-03-approved-mail-read.png)

With the same delegated `Mail.Read` permission, Ethan's request for Sara's mailbox returns **403 Forbidden**:

![Graph Explorer 403 response when Ethan tries to read Sara's mailbox](images/exercise-03-sara-mail-forbidden.png)

Graph Explorer uses Ethan's delegated permission. The approval grants the app permission to act for signed-in users; it doesn't grant app-only access to every mailbox. A **401** means sign-in needs attention. A **404** calls for checking the address and mailbox.

Leave both consent settings in place for the remaining exercises. Restore the recorded values during course cleanup if the tenant will be reused.

[Graph Explorer controls](https://learn.microsoft.com/en-us/graph/graph-explorer/graph-explorer-features) · [Configure the admin consent workflow](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/configure-admin-consent-workflow) · [Review admin consent requests](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/review-admin-consent-requests) · [List messages](https://learn.microsoft.com/en-us/graph/api/user-list-messages?view=graph-rest-1.0)
