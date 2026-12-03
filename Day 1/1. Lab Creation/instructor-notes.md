# Instructor notes

Explain the idea, let learners try, then discuss the result using the solution.

## Preparation

Use the isolated training tenant and accounts in [setup](setup.md). Prepare the permissive starting settings for exercise 1 before class. Save the original values.

Admin needs Global Administrator or Privileged Role Administrator for role setup and Graph application consent. Use Global Administrator for the consent portal exercises. Exchange setup also needs the Exchange role assignments required by the RBAC commands.

For exercise 3, don't preconfigure consent settings or pregrant Graph Explorer's delegated `Mail.Read`; learners disable user consent and enable the admin consent request workflow themselves. The workflow can take up to an hour to become active. Leave both settings in place for the remaining exercises; restore the recorded values during course cleanup if reusing the tenant.

Keep Ethan free of admin roles. Keep Sara free of admin roles and mailbox delegation. Keep Ivan's permissions limited to the current exercise; earlier roles could make a denial test pass incorrectly.

## Expected results

| Exercise | What learners should prove |
|---|---|
| 1 | App registration, both group creation types, and guest invitations become blocked for Ethan. Reading Sara's job title still works. Admin can still register an app, create a security group, and invite a guest. If Microsoft 365 group creation already failed before the change, the after test is inconclusive. Learners also check tenant creation, guest visibility, and invitation domains. |
| 2 | Ethan and Sara get their Exchange license through `Mailbox Users` and mailbox provisioning starts. The Finance Team assignment licenses its three members as inherited. Frank loses the license on leaving the group. In the screenshot, the All Employees attempt shows an insufficient-license warning, 20 of 25 available seats, and 26 displayed members. Record it as blocked; Microsoft docs establish the nested-group limitation, but this attempt doesn't demonstrate licensing behavior or explain the picker warning. Before Exercise 16, ensure Frank is back in Finance Team; its MemberOf test expects the original membership. |
| 3 | Learners block user consent and enable the admin consent request workflow. Ethan submits a delegated `Mail.Read` request, the admin reviewer approves it, Graph Explorer reads Ethan's mailbox, and Sara's is denied. |
| 4 | Pairs swap consent links. After Accept, the address bar shows `tenant=` with the consenting tenant. The partner's app appears under Enterprise applications only, with the same client ID and a different object ID, and Admin consent lists delegated User.Read. Post a fallback link from your own multitenant app for anyone without a partner. AADSTS50020 means the publisher kept the app single-tenant. A wrong browser account doesn't give 50020 with an `organizations` link: it consents in that account's tenant or asks for admin approval, so insist on InPrivate and check `tenant=` after Accept. |
| 5 | The 7-day secret policy refuses the default 180-day secret; a custom secret within 7 days works and the app reads both mailboxes. The policy is tenant-wide, so in a shared tenant one learner (or you) turns it on and the rest just hit it. Leave it on for the day; it goes in course cleanup. |
| 6 | RBAC reports Ethan in scope and Sara outside; the broad Entra grant still allows both real requests. |
| 7 | With the broad grant removed and a fresh token, Ethan succeeds and Sara is denied. |
| 8 | Ivan edits Ethan in Finance but cannot edit Sara outside. |
| 9 | Managing a group in an AU does not grant access to its members' user accounts. |
| 10 | Global Administrator edits Olivia before protection, is blocked afterward, and the explicitly scoped admin succeeds. |
| 11 | Ivan resets Sara's password only while its approved role is active. |
| 12 | Active membership grants the group's admin role; removing membership removes access after propagation. |
| 13 | Approved PIM membership grants access temporarily; deactivation removes it after propagation. |
| 14 | Sam submits, gets approval, and joins Project Readers. Remove the assignment and verify membership disappears. Close self-service requests and have Sam retry the same link. Sam can sign in, but no second self-service request reaches the host. Part B: with MFA trust off, the host asks Sam to register MFA; with trust on, Sam does MFA at home and the host accepts the claim. |
| 15 | Activating Tier-1 Ops membership, with no approval, immediately allows Sara's password reset through the group's active Helpdesk Administrator role. User Administrator becomes visible as eligible only after that, and the job-title change works only after approval. Learners conclude that the approval belongs on member activation. In part B, Ivan becomes an owner and adds themselves as a member. They get the role with no PIM activation, and only the Entra audit log records it. |
| 16 | `Dyn Finance` holds the three Finance users and refuses manual members. Larry joins after his department changes. `Dyn Managers Central` holds five managers. In part B, a MemberOf rule on `All Employees` stays empty because it holds only nested groups. The seven teams give 19 users, and a dynamic group is refused as a source. |

## Timing and troubleshooting

Microsoft documents an Exchange permission cache of **30 minutes to 2 hours**. The RBAC test command bypasses it; Graph requests do not. Prepare a working scoped app as a backup demonstration. Continue with AU and PIM exercises while waiting, then retest. A new token does not clear Exchange's cache. Sara's continued access is not a pass.

For exercise 1, Microsoft says group creation settings can take up to 15 minutes to take effect.

For PIM, existing MFA may satisfy the activation requirement. Check current membership or role status and use a fresh sign-in when testing removal. Allow at least five minutes before judging PIM group-membership removal.

Exercise 2 licenses Ethan and Sara live. The license lands within minutes, but Exchange mailbox provisioning can take from minutes to a few hours. Rehearse the timing in your tenant. If you can't absorb a stall, license Ethan and Sara through the `Mailbox Users` group the day before class and let learners verify the inheritance instead of assigning it; part B is unaffected. Mailboxes must work before exercise 3.

For exercise 14 part B, wait a few minutes after saving trust settings and use a new private window for each sign-in as Sam. Rehearse once to see the exact sign-in log wording for a home-tenant MFA claim.

Exercise 15 changes the tenant-wide **User Administrator** role settings. Record the original values and restore them during course cleanup if reusing the tenant. After membership activation, the inherited eligible role can take a few minutes to appear under **My roles**. Rehearse moment 6 in particular: check how quickly an active User Administrator activation ends after membership is deactivated in your tenant, and tell learners what you saw. Also rehearse part B: confirm that an owner of the role-assignable group can add themselves as a member in your tenant. Remove the test owner straight afterwards.

Exercise 16 part B needs Microsoft Entra ID Governance, which Microsoft 365 E5 doesn't include. Start an ID Governance trial in the tenant before class, or demonstrate part B yourself. MemberOf Next groups are processed once when created and then twice a day, so learners see the first result but not later changes. Rehearse step 13 to see whether a dynamic source group is refused at save or shows a processing error.

## Cleanup

Turn off any application policies (Enterprise apps → Application policies) and the Exercise 14 Conditional Access policy. Remove app grants, Exchange role assignments and service-principal references, lab apps, AU role assignments, group license assignments, and PIM assignments. Remove Olivia from the restricted AU before deleting it. Remove the Exercise 14 access package, catalog, connected organization, and lab-created guest. Remove test users, groups, and other guests when no longer needed. Restore recorded exercise 1 settings, consent, guest lifecycle, partner access and trust, and PIM role settings if reusing the tenant.

For Graph Explorer, remove only grants added for this class. Preserve unrelated grants and apps.

Rehearse in the intended tenant before teaching. Local syntax checks cannot verify mailbox provisioning, cloud behavior, or permission propagation.

Sources: [Exchange application RBAC](https://learn.microsoft.com/en-us/exchange/permissions-exo/application-rbac), [PIM for Groups](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/concept-pim-for-groups).
