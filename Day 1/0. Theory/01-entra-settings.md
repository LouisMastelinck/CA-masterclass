# Entra settings

Users may be allowed to create apps, groups, or guest invitations without an admin role. Check these settings before deciding who should manage them.

Use one before-and-after exercise:
- Try creating an app, a security group, a Microsoft 365 group, and a guest invitation as Ethan.
- Block these actions as admin.
- Sign in again as Ethan and repeat the tests.
- Verify that admin can still do them.

For tenant creation and guest directory visibility, check the saved settings only. Do not create another tenant.

Ethan can also look up Sara's job title. Members normally see basic profile details for colleagues. Repeat that lookup after blocking those actions to see which access Ethan keeps.

Guest settings answer three separate questions. Who can invite a guest? Which domains can receive invitations? What can a guest see in the directory once they join? [Microsoft Learn on invitation domains](https://learn.microsoft.com/en-us/entra/external-id/allow-deny-list)

A dynamic group takes its members from a rule on user or device attributes, such as `user.department -eq "Finance"`. Nobody can add members by hand, and the group is only as correct as the attributes. MemberOf rules build a group from the direct members of other assigned groups. Microsoft ended the first `memberOf` preview on 3 November 2026. Its replacement, MemberOf Next, needs ID Governance and updates twice a day, so don't use it to remove access quickly. [Microsoft Learn on MemberOf Next](https://learn.microsoft.com/en-us/entra/identity/users/groups-dynamic-rule-advanced)

Security-group creation and Microsoft 365 group creation are separate settings. Hiding the Entra admin portal does not remove permissions.

Maester helps find settings to review. A failed check is a reason to investigate, not proof that every company needs the same setting.

Next: [app consent and RBAC](02-app-consent-and-rbac.md).

Sources: [Microsoft default permissions](https://learn.microsoft.com/en-us/entra/fundamentals/users-default-permissions), [Maester checks](https://maester.dev/docs/tests/).
