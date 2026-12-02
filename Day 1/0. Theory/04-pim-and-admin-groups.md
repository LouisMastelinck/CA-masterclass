# PIM and admin groups

PIM gives admin access for a limited time.

- **Eligible:** you can request activation.
- **Active:** you can use the role now.

Activation can require MFA, a reason, and approval.

A **role-assignable group** can receive an Entra admin role. Enable this when creating the group; you cannot convert an existing group afterward.

In these exercises:
1. Support Team has an active Helpdesk Administrator role.
2. Helpdesk is eligible to join that group through PIM.
3. After approval, helpdesk becomes a member and gets the role.
4. Deactivation removes that temporary membership.

Another pattern gives permanent group members an eligible directory role to activate. That is different from activating group membership; the exercises use the first pattern.

Exercise 15 combines both patterns on one group. **Tier-1 Ops** has an *active* Helpdesk Administrator role and an *eligible* User Administrator role. Helpdesk is an eligible member. Activating membership gives the active role immediately. It also makes the eligible role visible, and that role needs a second activation with its own approval. Microsoft calls this activating twice: first the group, then the role. An approval on the second step does not protect what the first step already gives. For groups used to elevate into Entra roles, Microsoft recommends requiring approval on member activation.

Group-based eligibility moves the gate to the group. The risks:
- **Owners skip PIM.** An owner can add members directly, permanently, with no approval.
- **Reset, then activate.** A lower-privileged admin resets an eligible member's password and activates as them.
- **One activation, many roles.** Groups collect assignments over time.
- **Hidden eligibility.** User-centric reports miss eligibility that comes through a group.
- **Slow removal.** Membership travels through tokens and caches, so access can outlast deactivation.

Use role-assignable groups, require approval on member activation, avoid standing owners, keep one purpose per group, and expand groups in access reviews.

Keep PIM users and groups outside restricted management AUs. Do not add nested groups or use dynamic membership for Support Team.

Sources: [PIM for Groups](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/concept-pim-for-groups), [Role-assignable groups](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/groups-concept).
