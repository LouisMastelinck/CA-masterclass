# Entra hands on exercises

Short assignments with separate solutions, following the CA masterclass format. Start with the [lab setup](<1. Lab Creation/setup.md>).

| Exercise | Task | Time |
|---|---|---|
| [1](<2. assignments/exercise-01-try-then-block.md>) | Try the defaults, block them, then retry | 35 min |
| [2](<2. assignments/exercise-02-group-licensing.md>) | Let groups hand out licenses, including the lab mailboxes | 30 min |
| [3](<2. assignments/exercise-03-delegated-consent.md>) | Enable admin approval and test delegated consent | 15 min + up to 1 hr propagation |
| [4](<2. assignments/exercise-04-admin-consent.md>) | Consent to another tenant's multitenant app | 30 min |
| [5](<2. assignments/exercise-05-app-only-access.md>) | Cap secret lifetimes, then test an app with broad mailbox access | 25 min |
| [6](<2. assignments/exercise-06-application-rbac.md>) | Give the app an AU-scoped RBAC role | 25 min |
| [7](<2. assignments/exercise-07-remove-broad-consent.md>) | Remove broad consent and prove the limit | 20 min |
| [8](<2. assignments/exercise-08-finance-administration.md>) | Limit Ivan to Finance users | 15 min |
| [9](<2. assignments/exercise-09-groups-in-an-au.md>) | Test what adding a group to an AU does | 10 min |
| [10](<2. assignments/exercise-10-restricted-au.md>) | Protect an account with a restricted AU | 15 min |
| [11](<2. assignments/exercise-11-pim-role.md>) | Activate an admin role with PIM | 25 min |
| [12](<2. assignments/exercise-12-admin-group.md>) | Give an admin role to a group | 15 min |
| [13](<2. assignments/exercise-13-pim-group.md>) | Activate group membership through PIM | 25 min |
| [14](<2. assignments/exercise-14-partner-access.md>) | Give a B2B partner access through a package, then test MFA trust | 65 min |
| [15](<2. assignments/exercise-15-layered-pim.md>) | Layered PIM: active and eligible roles, then the owner bypass | 45 min |
| [16](<2. assignments/exercise-16-dynamic-groups.md>) | Let a rule pick the members: dynamic groups and MemberOf | 30 min |

Allow 7 hours 5 minutes for exercises, plus explanations, breaks, and service delays. See the [instructor notes](<1. Lab Creation/instructor-notes.md>).

Read each short theory note before its exercises:

- [Entra settings](<0. Theory/01-entra-settings.md>)
- [App consent and RBAC](<0. Theory/02-app-consent-and-rbac.md>)
- [Administrative units](<0. Theory/03-administrative-units.md>)
- [PIM and admin groups](<0. Theory/04-pim-and-admin-groups.md>)
- [How a partner gets access](<0. Theory/05-partner-access.md>)

The settings exercise does not change Conditional Access or the built-in **Security defaults** feature. App RBAC limits supported Exchange Online operations, following [the AU example](https://www.appgovscore.com/blog/how-to-use-role-based-access-control-for-applications-entra).

Microsoft documentation and Maester checks are linked in [sources](SOURCES.md).
