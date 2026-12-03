# Exercise 4 Consent to another tenant's app

An **app registration** is the app's definition. It sets who can sign in, the return address (redirect URI), and the permissions it asks for. It exists only in the publisher's **home tenant**.

An **enterprise application** (*service principal*) is the app's identity in one tenant. A multitenant app gets one in every tenant whose admin consents. That is where users are assigned and permissions are granted.

**Delegated** permissions let the app act for a signed-in user. **Application** permissions let it act on its own.

Work in pairs. You publish an app, and your partner consents to it in their tenant. Then swap. No partner? Use the instructor's app link from the chat.

## Part A Publish a multitenant app

1. As lab admin, register `Profile Viewer - <your first name>` as a **multitenant** app. Under **Supported account types**, choose **Multiple Entra ID tenants**, then select **Allow all tenants**. This lets your partner's admin sign in from their tenant. Under **Redirect URI**, choose **Web** and enter `http://localhost/consent`.
2. Under **API permissions**, keep only Microsoft Graph → **Delegated** → `User.Read`. Select **Grant admin consent for <your tenant>** so `User.Read` is approved in your own tenant.
3. On **Overview**, copy the **Application (client) ID**. Note the **Object ID** too.
4. Build the consent link:
   1. Copy the full URL below.
   2. In your app's **Overview**, copy **Application (client) ID** (not **Object ID**).
   3. Replace only `PASTE-APPLICATION-CLIENT-ID-HERE` in the URL with that client ID. Keep the rest of the URL unchanged, and make sure there are no spaces or line breaks.
   4. Check that the part after `client_id=` is your client ID, then post the complete URL in the chat for your partner.

```text
https://login.microsoftonline.com/organizations/v2.0/adminconsent?client_id=PASTE-APPLICATION-CLIENT-ID-HERE&scope=https%3A%2F%2Fgraph.microsoft.com%2FUser.Read&redirect_uri=http%3A%2F%2Flocalhost%2Fconsent
```

Do not replace `organizations`, the `scope`, or the `redirect_uri`. The `scope` and `redirect_uri` values are URL-encoded already.

## Part B Consent to your partner's app

5. Open an **InPrivate** window and sign in to your partner's link as **your own** lab admin. Read the prompt: who publishes the app, and what does it ask for? Select **Accept**.
6. The browser lands on a localhost error page. Read the address bar instead.
7. In **your** tenant, open **Enterprise applications** and find your partner's app. Compare its IDs with the ones your partner sees, and check **Permissions → Admin consent**.
8. Now search **App registrations → All applications** for your partner's app. Can you find it?

| | Your prediction | Result |
|---|---|---|
| `tenant=` in the address bar after Accept | ______ | ______ |
| Its Application (client) ID compared with your partner's | ______ | ______ |
| Its Object ID compared with your partner's | ______ | ______ |
| Permission type under **Admin consent** | ______ | ______ |
| Partner's app under **App registrations** in your tenant | ______ | ______ |

1. Where does the app registration of your partner's app live?
2. How many service principals does your partner's app have now?
3. Your partner adds `Mail.Read` to their registration tomorrow. Does your tenant grant it automatically?
4. Why does the link say `organizations` instead of a tenant ID?

[Solution](<../3. solutions/exercise-04-admin-consent-solution.md>)
