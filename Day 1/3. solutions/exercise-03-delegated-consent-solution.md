# Exercise 3 Test delegated consent

1. Open [Graph Explorer](https://developer.microsoft.com/en-us/graph/graph-explorer). Select the profile icon → **Sign in** and choose **Ethan** in the training tenant.
2. Select **GET**. In the request box enter `https://graph.microsoft.com/v1.0/me` and select **Run query**. In **Response preview**, check Ethan's user principal name.
3. Enter the first mailbox URL below. Open **Modify permissions**, find **Mail.Read**, and select **Consent → Accept**. If it already shows consent, continue. If Ethan sees **Need admin approval**, ask the lab admin to grant Graph Explorer the delegated `Mail.Read` permission in the training tenant, then sign in again as Ethan. The exercise doesn't assume the optional admin consent workflow is enabled and doesn't require changing tenant-wide user-consent settings. You can also find the permission under **profile icon → Consent to permissions**.
4. Run each URL using **GET → Run query**. Replace `<domain>` with Sara's training domain. Record the HTTP status after each request.

| Request URL | Expected |
|---|---|
| `https://graph.microsoft.com/v1.0/me/messages?$top=1&$select=subject` | **200** and an entry from Ethan's mailbox |
| `https://graph.microsoft.com/v1.0/users/sara.jenkins@<domain>/messages?$top=1&$select=subject` | **403** because Ethan has no access to Sara's mailbox |

Graph Explorer uses Ethan's delegated permission. A **401** means sign-in needs attention. A **404** calls for checking the address and mailbox.

[Graph Explorer controls](https://learn.microsoft.com/en-us/graph/graph-explorer/graph-explorer-features) · [List messages](https://learn.microsoft.com/en-us/graph/api/user-list-messages?view=graph-rest-1.0)
