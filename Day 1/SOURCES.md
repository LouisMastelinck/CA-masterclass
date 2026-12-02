# Sources and Maester mapping

Technical documentation checked 29 November 2026. Maester supplies ideas for settings to teach; Microsoft's documentation explains their behavior.

| Exercises | Microsoft documentation |
|---|---|
| 1: Try, block, retry | [Default permissions](https://learn.microsoft.com/en-us/entra/fundamentals/users-default-permissions), [App registration](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/delegate-app-roles), [Guest settings](https://learn.microsoft.com/en-us/entra/external-id/external-collaboration-settings-configure) |
| 2: Group licensing | [Assign licenses to a group](https://learn.microsoft.com/en-us/entra/identity/users/licensing-groups-assign), [Group licensing basics](https://learn.microsoft.com/en-us/entra/fundamentals/concept-group-based-licensing) |
| 3: Delegated consent | [Permission types](https://learn.microsoft.com/en-us/entra/identity-platform/permissions-consent-overview), [Configure user consent](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/configure-user-consent), [Configure admin consent workflow](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/configure-admin-consent-workflow), [Review admin consent requests](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/review-admin-consent-requests), [List messages](https://learn.microsoft.com/en-us/graph/api/user-list-messages?view=graph-rest-1.0) |
| 4: Multitenant app consent | [App objects and service principals](https://learn.microsoft.com/en-us/entra/identity-platform/app-objects-and-service-principals), [Admin consent URL](https://learn.microsoft.com/en-us/entra/identity-platform/v2-admin-consent), [Convert to multitenant](https://learn.microsoft.com/en-us/entra/identity-platform/howto-convert-app-to-be-multi-tenant) |
| 5: App-only access and application policies | [Client credentials](https://learn.microsoft.com/en-us/entra/identity-platform/v2-oauth2-client-creds-grant-flow), [Application policies](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/configure-app-management-policies), [Enforce secret standards](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/tutorial-enforce-secret-standards) |
| 6–7: Scoped app RBAC | [Exchange application RBAC](https://learn.microsoft.com/en-us/exchange/permissions-exo/application-rbac), [Revoke grants](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/manage-application-permissions) |
| 8–9: Administrative units | [AU overview](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/administrative-units), [Assign scoped roles](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/admin-units-assign-roles) |
| 10: Restricted AU | [Restricted management](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/admin-units-restricted-management) |
| 11: PIM roles | [Assign roles](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/pim-how-to-add-role-to-user), [Role settings](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/pim-how-to-change-default-settings) |
| 12: Admin groups | [Role-assignable groups](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/groups-concept) |
| 13: PIM groups | [PIM for Groups](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/concept-pim-for-groups), [Group settings](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/groups-role-settings), [Member assignments](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/groups-assign-member-owner) |
| 14: Partner access | See the additional references below |
| 15: Layered PIM | [Make a group eligible for a role](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/groups-concept), [Activate twice: group, then role](https://learn.microsoft.com/en-us/azure/role-based-access-control/role-assignments-eligible-activate), [Activate a role](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/pim-how-to-activate-role) |
| 16: Dynamic groups | [Dynamic membership rules](https://learn.microsoft.com/en-us/entra/identity/users/groups-dynamic-membership), [MemberOf Next and Transitive Reports To](https://learn.microsoft.com/en-us/entra/identity/users/groups-dynamic-rule-advanced), [Deprecated memberOf preview](https://learn.microsoft.com/en-us/entra/identity/users/groups-dynamic-rule-member-of) |

Maester inspiration for exercise 1:

- App registration: [CISA.MS.AAD.5.1](https://maester.dev/docs/tests/CISA.MS.AAD.5.1/).
- Security-group creation: [MT.1069](https://maester.dev/docs/tests/MT.1069/).
- Tenant creation: [MT.1068](https://maester.dev/docs/tests/MT.1068/).
- Guest settings: [EIDSCA.AP04](https://maester.dev/docs/tests/EIDSCA.AP04/), [EIDSCA.AP07](https://maester.dev/docs/tests/EIDSCA.AP07/).
- Member profile visibility: EIDSCA.AP14. [Microsoft default user permissions](https://learn.microsoft.com/en-us/entra/fundamentals/users-default-permissions).
- Guest invitation domains: the lab inspects the invitation domain list. CISA.MS.AAD.8.3 also discusses cross-tenant inbound access, a separate policy. [Microsoft collaboration restrictions](https://learn.microsoft.com/en-us/entra/external-id/allow-deny-list).

Additional references:

- Exercise 14: [Partner B2B settings](https://learn.microsoft.com/en-us/entra/external-id/cross-tenant-access-settings-b2b-collaboration), [External access packages](https://learn.microsoft.com/en-us/entra/id-governance/entitlement-management-external-users), [Access reviews](https://learn.microsoft.com/en-us/entra/id-governance/entitlement-management-access-reviews-create), [MFA trust](https://learn.microsoft.com/en-us/entra/external-id/authentication-conditional-access), [Authentication strengths for external users](https://learn.microsoft.com/en-us/entra/identity/authentication/concept-authentication-strength-external-users).

- [Application RBAC article and AU example](https://www.appgovscore.com/blog/how-to-use-role-based-access-control-for-applications-entra).
- [Delegated and application access tokens, including Graph Explorer](https://learn.microsoft.com/en-us/troubleshoot/entra/entra-id/app-integration/application-delegated-permission-access-tokens-identity-platform).
- [Graph PowerShell with a custom client ID](https://learn.microsoft.com/en-us/powershell/microsoftgraph/authentication-commands?view=graph-powershell-1.0).
- [PIM licensing](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/licensing-fundamentals).

Keep the Maester module and test definitions at the version rehearsed for class. Check test IDs and expected settings against that version.
