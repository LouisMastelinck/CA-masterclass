# Exercise 3 Test delegated consent

1. Open [Graph Explorer](https://developer.microsoft.com/en-us/graph/graph-explorer). Select the profile icon → **Sign in** and choose **Ethan** in the training tenant.
2. Select **GET**. In the request box enter `https://graph.microsoft.com/v1.0/me` and select **Run query**. In **Response preview**, check Ethan's user principal name.
3. Enter the first mailbox URL below. Open **Modify permissions**, find **Mail.Read**, and select **Consent → Accept**. If it already shows consent, continue. If Ethan sees **Need admin approval** as in the screenshot, select **Have an admin account? Sign in with that account**. Sign in as the lab admin and grant Graph Explorer delegated `Mail.Read` in the training tenant, then sign in again as Ethan. This is direct admin consent; the screen doesn't offer a user-submitted approval request. The optional admin consent request workflow is separate and isn't required. You can also find the permission under **profile icon → Consent to permissions**.
4. Run each URL using **GET → Run query**. Replace `<domain>` with Sara's training domain. Record the HTTP status after each request.

| Request URL | Expected |
|---|---|
| `https://graph.microsoft.com/v1.0/me/messages?$top=1&$select=subject` | **200** and an entry from Ethan's mailbox |
| `https://graph.microsoft.com/v1.0/users/sara.jenkins@<domain>/messages?$top=1&$select=subject` | **403** because Ethan has no access to Sara's mailbox |

Graph Explorer uses Ethan's delegated permission. A **401** means sign-in needs attention. A **404** calls for checking the address and mailbox.

[Graph Explorer controls](https://learn.microsoft.com/en-us/graph/graph-explorer/graph-explorer-features) · [Admin consent workflow](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/configure-admin-consent-workflow) · [List messages](https://learn.microsoft.com/en-us/graph/api/user-list-messages?view=graph-rest-1.0)
