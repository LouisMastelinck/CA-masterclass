# Exercise 15 Layered PIM: one activation, two kinds of access

Use three browser profiles: **admin**, **helpdesk** and **approver**. PIM is under **ID Governance → Privileged Identity Management**.

## Build

1. As **admin**, check that helpdesk holds no roles. Open **PIM → Microsoft Entra roles → Assignments** and **PIM → Groups → Support Team → Assignments**, and remove any eligible or active assignment for helpdesk. Check **Entra ID → Users → helpdesk → Assigned roles** and **Groups**. Beth must still have no admin role.
2. Open **Entra ID → Groups → New group**. Choose **Security**, name it `Tier-1 Ops`, set **Microsoft Entra roles can be assigned to the group** to **Yes** and **Membership type** to **Assigned**. Add no members. Select **Create**.
3. Open **PIM → Microsoft Entra roles → Roles → User Administrator → Role settings**. **Record the current settings.** Choose **Edit**, then on **Activation** set the maximum to **1 hour** and require MFA, justification and **approval**, with **approver** as the approver. Choose **Update**.
   These settings apply to *every* eligible User Administrator in the tenant, not just this group. That's why you restore them afterwards.
4. Open **PIM → Microsoft Entra roles → Assignments → Add assignments**:
   - Role **Helpdesk Administrator**, scope **Directory**, member **Tier-1 Ops** → **Next → Active**, permanent or until tomorrow → **Assign**.
   - Role **User Administrator**, scope **Directory**, member **Tier-1 Ops** → **Next → Eligible**, end tomorrow → **Assign**.
   Under **Eligible assignments** and **Active assignments**, check that the group appears once in each.
5. Open **PIM → Groups → Discover groups**. Select **Tier-1 Ops → Manage groups → OK**. Open the group, then **Settings → Member → Edit**. Set the maximum to **2 hours** and require MFA and justification. **Leave approval off.** Choose **Update**.
6. In the group, select **Assignments → Add assignments**. Choose role **Member** and user **helpdesk**, then **Next → Eligible**, end tomorrow → **Assign**.

## Test

| Moment | Reset Beth's password | Change Beth's job title | What My roles shows |
|---|---|---|---|
| 1. Before any activation | Denied | Denied | **Groups:** Tier-1 Ops, eligible member. **Entra roles:** nothing |
| 2. Membership activated | **Works** (after a new sign-in) | Denied | **Groups:** active member. **Entra roles:** User Administrator, eligible |
| 3. User Administrator pending | Works | Denied | **My requests:** pending approval |
| 4. After approval | Works | **Works** | **Entra roles:** User Administrator, active |
| 5. User Administrator deactivated | Works | Denied | **Entra roles:** User Administrator, eligible again |
| 6. Membership deactivated, new sign-in | Denied | Denied | **Entra roles:** nothing. **Groups:** eligible member |

7. As **helpdesk**, open **Entra ID → Users → Beth**. Try **Reset password**, then **Edit properties → Job title**. Both should be unavailable or denied. Open **PIM → My roles**. Check **Groups** and **Microsoft Entra roles**.
8. In **My roles → Groups → Eligible assignments**, choose **Activate** on **Tier-1 Ops / Member**. Complete MFA, enter a reason, choose 2 hours and select **Activate**. No approval is needed. As **admin**, confirm helpdesk now appears under the group's **Members**.
9. As **helpdesk**, sign in again and retry both actions on Beth. The password reset now works, through the group's **active** Helpdesk Administrator. The job title edit is still denied. Open **My roles → Microsoft Entra roles → Eligible assignments**: User Administrator now appears, inherited from the group. Allow a few minutes and refresh if it isn't there yet.
10. Select **Activate** on **User Administrator**, complete MFA, enter a reason and choose 1 hour. Under **My requests → Microsoft Entra roles**, the request is pending. Retry the job title: still denied.
11. As **approver**, open **PIM → Approve requests → Microsoft Entra roles**, approve helpdesk's request and **Confirm**.
12. As **helpdesk**, sign in again and change Beth's job title. It works. Keep the password reset result from step 9.
13. Under **My roles → Microsoft Entra roles → Active assignments**, deactivate **User Administrator**. Allow five minutes after activation if Deactivate isn't offered yet. Sign in again. The job title edit is denied, and the password reset still works.
14. Under **My roles → Groups → Active assignments**, deactivate **Tier-1 Ops**. As **admin**, wait until helpdesk disappears from the group's **Members**, which can take at least five minutes. As **helpdesk**, sign in again. Both actions are denied, and User Administrator has disappeared from **Microsoft Entra roles**.
15. As **admin**, find the evidence. Open **PIM → Groups → Tier-1 Ops → Resource audit** for the membership activation and deactivation. Open **PIM → Microsoft Entra roles → Resource audit** for the User Administrator request, approval and deactivation. Line the times up against the table.

## Answers

1. **Two, in this order.** First the group membership, then the role. The group's eligible role only becomes visible to helpdesk once the membership is active.
2. **The approval sits on the wrong layer.** Helpdesk Administrator is *active* on the group, so it arrives with membership. The only gate in front of membership was MFA plus a reason. The approval on User Administrator protects only User Administrator.
3. **Require approval on the group's member activation** (PIM → Groups → Tier-1 Ops → Settings → Member). Alternatively, make Helpdesk Administrator *eligible* on the group too, so every role needs its own activation. Microsoft recommends approval on eligible member assignments for groups used to elevate into Entra roles.
4. Eligibility that comes **through a group** only applies to members. An eligible member isn't a member yet. The same is true in Graph: the `filterByCurrentUser` call for role eligibility doesn't return eligibilities that come through group membership.

## Part B The owner bypass

16. As **admin**, open **PIM → Groups → Tier-1 Ops → Settings → Member → Edit**. Turn on **Require approval to activate** with **approver** as the approver, then **Update**. Under **Assignments → Active assignments**, check that helpdesk holds no active membership.
17. Open **Entra ID → Groups → Tier-1 Ops → Owners → Add owners**, select **helpdesk** and choose **Select**.
18. As **helpdesk**, sign in again. Open **Entra ID → Groups → All groups → Tier-1 Ops → Members → Add members**, select **helpdesk** and choose **Select**. No PIM request and no approval are involved.
19. Sign in again as **helpdesk** and reset Beth's password. It works. Under **My roles → Microsoft Entra roles**, User Administrator also appears as eligible. That role still needs its own approved activation.
20. As **admin**, open **PIM → Groups → Tier-1 Ops → Assignments → Active assignments**. Helpdesk appears as an active member with **no end date**. Then compare the two logs. **PIM → Groups → Tier-1 Ops → Resource audit** shows no activation. **Entra ID → Monitoring & health → Audit logs**, filtered on the group, shows *Add member to group* initiated by helpdesk.

| Check | Result |
|---|---|
| Approval needed to become a member? | No. An owner adds members directly |
| Reset Beth's password | Works |
| Where it shows up | Entra audit log only. PIM records no activation |
| How PIM lists the membership | Active, permanent, not time-bound |

5. **PIM's approval only guards PIM activations.** An owner changes membership directly in Entra ID, which is a different path. On role-assignable groups, owners are one of the few principals allowed to change membership, so an owner holds the role in all but name.
6. Any two of these:
   - Don't give role-elevation groups standing owners. If an owner is needed, make the ownership **eligible** in PIM, with approval.
   - Treat owners of role-assignable groups as admins of every role on the group: review them and alert on them.
   - Alert on *Add member to group* events for PIM-managed groups.
   - Include owners in access reviews of the group.

## Clean up

As **admin**, remove helpdesk from **Owners** and from **Members** of `Tier-1 Ops`. Then remove helpdesk's eligible membership. Remove both role assignments from `Tier-1 Ops`, then delete the group. Restore the recorded **User Administrator** role settings.

[PIM for Groups and Entra roles](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/concept-pim-for-groups) · [Activate twice: group, then role](https://learn.microsoft.com/en-us/azure/role-based-access-control/role-assignments-eligible-activate) · [Make a group eligible for a role](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/groups-concept) · [Group member settings](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/groups-role-settings) · [Activate a role, API notes](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/pim-how-to-activate-role)
