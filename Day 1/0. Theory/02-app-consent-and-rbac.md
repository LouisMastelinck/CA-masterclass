# App consent and application RBAC

The **permission type** tells you who the app acts as. **Consent** tells you who approved that access.

| Microsoft Graph permission | Who can approve it? | Try it in the lab |
|---|---|---|
| Delegated | A user can approve for themselves if the permission and tenant settings allow it. An admin can approve for everyone. | Ethan signs in to Graph Explorer. With delegated `Mail.Read`, it reads Ethan's mail. A request for Sara's mail is denied. |
| Application | An authorized admin grants consent. | Mail Reader signs in with its own credential. With application `Mail.Read` granted across the tenant, it reads both mailboxes while Ethan and Sara are signed out. |

In exercise 4, an admin approves delegated `User.Read` for a partner's multitenant Profile Viewer. Consent creates a service principal in the admin's tenant; the app registration stays in the partner's home tenant. When Ethan uses the app, it reads Ethan's profile. The permission stays delegated after admin approval.

An app registration describes the app. Its service principal, shown under Enterprise applications, is its account in your tenant. They share a client ID but have different object IDs.

An application permission such as `Mail.Read` can give access to every mailbox. Exchange application RBAC can instead grant a mailbox operation for a selected set of users, such as members of an Administrative Unit.

**The permissions add together.** Giving an app a limited RBAC role does not narrow an existing tenant-wide Entra grant. Remove the broad grant if you want only the RBAC access.

Test the app with its own token:
- Ethan is inside the AU: mailbox request should succeed.
- Sara is outside the AU: mailbox request should fail once broad consent is removed and changes take effect.

`Test-ServicePrincipalAuthorization` checks Exchange RBAC only. Real Graph calls also reveal other access paths. Graph Explorer cannot replace this app-only test because it uses its own delegated sign-in.

Sources: [permission types](https://learn.microsoft.com/en-us/entra/identity-platform/permissions-consent-overview), [Exchange application RBAC](https://learn.microsoft.com/en-us/exchange/permissions-exo/application-rbac), [Graph Explorer tokens](https://learn.microsoft.com/en-us/troubleshoot/entra/entra-id/app-integration/application-delegated-permission-access-tokens-identity-platform).
