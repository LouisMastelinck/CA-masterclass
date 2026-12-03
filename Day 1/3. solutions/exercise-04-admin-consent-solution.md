# Exercise 4 Consent to another tenant's app

## Part A Publish a multitenant app

1. As **lab admin**, open **Entra ID → App registrations → New registration**. Under **Name**, enter `Profile Viewer - <your first name>`, so your partner recognises it. Under **Supported account types**, choose **Multiple Entra ID tenants**, then select **Allow all tenants**. Under **Redirect URI**, choose **Web**, enter `http://localhost/consent`, then select **Register**.
2. Under **API permissions**, check for Microsoft Graph **User.Read** (Delegated). If it's missing, select **Add a permission → Microsoft Graph → Delegated permissions**, search for `User.Read`, and add it. Then select **Grant admin consent for <your tenant>** and confirm with **Yes**. The **Status** column changes to a green check, **Granted for <your tenant>**. This approves `User.Read` in your home tenant only. Your partner's tenant still needs its own consent through the link.
3. On **Overview**, copy the **Application (client) ID**. Note the **Object ID** too. That ID belongs to the registration, not to the app in other tenants.
4. Copy the URL below and replace only `PASTE-APPLICATION-CLIENT-ID-HERE` with the **Application (client) ID** from your app's **Overview**. Do not use the app registration's **Object ID**. Keep the other URL parts unchanged; they specify that any work or school tenant may consent, that the app requests delegated `User.Read`, and that the browser returns to the registered `http://localhost/consent` address. Post the completed, single-line URL in the chat.

```text
https://login.microsoftonline.com/organizations/v2.0/adminconsent?client_id=PASTE-APPLICATION-CLIENT-ID-HERE&scope=https%3A%2F%2Fgraph.microsoft.com%2FUser.Read&redirect_uri=http%3A%2F%2Flocalhost%2Fconsent
```

For example, if the Application (client) ID were `22222222-2222-4222-8222-222222222222`, replace the placeholder so the URL begins `...?client_id=22222222-2222-4222-8222-222222222222&scope=...`.

| Part | What it means |
|---|---|
| `organizations` in the path | Any work or school tenant. The grant lands in the tenant of the admin who signs in |
| `client_id` | The Application (client) ID of your Profile Viewer |
| `scope` | The requested permission, `https://graph.microsoft.com/User.Read` |
| `redirect_uri` | The registered return address, `http://localhost/consent` |

The `scope` and `redirect_uri` values are URL-encoded: `:` appears as `%3A` and `/` as `%2F`. Leave them encoded; don't add spaces or line breaks to the URL.

## Part B Consent to your partner's app

5. Open an **InPrivate** window, paste your partner's link and sign in as **your own** lab admin. The prompt shows your partner's app name, marks the publisher as **unverified**, and asks to read the signed-in user's profile. Select **Accept** to consent on behalf of your organization.
6. The browser goes to `http://localhost/consent` and shows a connection error, because nothing runs there. The address bar shows `admin_consent=True&tenant=<your tenant ID>&scope=…`. The tenant is **yours**, the one that granted the consent.
7. In **your** tenant, open **Enterprise applications**, set **Application type** to **All applications** and search for your partner's app. It is there now. Consent created it.
   - Its **Application ID** is the same as on your partner's Overview. Its **Object ID** is different: it is a new object in your directory.
   - **Permissions → Admin consent** lists Microsoft Graph **User.Read**, type **Delegated**.
8. **App registrations → All applications** doesn't list your partner's app. That's the point of the check: the registration stays in your partner's tenant. Your tenant only gets the enterprise app.

| | Result |
|---|---|
| `tenant=` in the address bar after Accept | Your own tenant ID: the tenant that granted consent |
| Its Application (client) ID | The same as your partner's. One app, one client ID everywhere |
| Its Object ID | Different. Each tenant has its own service principal object |
| Permission type under **Admin consent** | Delegated `User.Read` |
| Partner's app under **App registrations** in your tenant | Not there. The registration lives in the home tenant only |

## Answers

1. In your partner's tenant, the **home tenant**. Only the publisher can change its name, redirect URIs, secrets and requested permissions.
2. Two, or more if others consented too: one in your partner's home tenant, created when they registered it, and one in every tenant that consented.
3. No. Your grant covers only `User.Read`. A new permission needs a new consent from an admin in your tenant. The publisher can still change the redirect URI or add a secret without asking you, which is why you review who publishes an app before you consent.
4. The link has to work for every partner. With `organizations`, the admin's sign-in decides the tenant. A tenant ID in the path only works for that one tenant.

**Troubleshooting**

| Symptom | Cause |
|---|---|
| AADSTS50020 | The publisher's app is not configured for all tenants. The publisher sets **Supported account types** to **Multiple Entra ID tenants** and selects **Allow all tenants** |
| No **Accept** button, or **Need admin approval** | You signed in with an account that isn't an admin, often your own work account. Use InPrivate and your lab admin |
| `tenant=` in the address bar isn't your lab tenant | You consented in the wrong tenant, for example your work tenant. Delete the enterprise app there, or ask its admin to |
| AADSTS50011 | The redirect URI in the link doesn't match the registration exactly |
| AADSTS700016 | Wrong client ID, or the app was deleted |
| Localhost refused to connect | Expected. Read the address bar |

[App registrations and enterprise applications](https://learn.microsoft.com/en-us/entra/identity-platform/app-objects-and-service-principals) · [Admin consent URL](https://learn.microsoft.com/en-us/entra/identity-platform/v2-admin-consent) · [Convert a single-tenant app to multitenant](https://learn.microsoft.com/en-us/entra/identity-platform/howto-convert-app-to-be-multi-tenant)
