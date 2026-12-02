# Exercise 11 Activate an admin role with PIM

Use three browser profiles: **admin** configures PIM, **helpdesk** requests access, and **approver** approves it. PIM is under **ID Governance → Privileged Identity Management**.

1. As **admin**, open **Entra ID → Roles & admins → Admin units → Finance Support → Roles and administrators → User Administrator**. Select helpdesk's active assignment, then **Remove** and confirm. Check **Users → helpdesk → Assigned roles** for any other active role that can reset Beth's password.
2. Open **PIM → Microsoft Entra roles → Roles → Helpdesk Administrator → Role settings → Edit**. Record the original settings. On **Activation**, set the maximum to **1 hour**, require **Microsoft Entra multifactor authentication**, justification, and approval. Under approvers select **approver**. Choose **Update**. Reopen **Role settings** to verify.
3. Under **PIM → Microsoft Entra roles → Assignments → Add assignments**, select **Helpdesk Administrator**, **Directory** scope, and **helpdesk** as the member. Select **Next → Eligible**. Set the start to now and end to tomorrow, then **Assign**. Confirm helpdesk appears under **Eligible assignments**.
4. As **helpdesk**, open **Entra ID → Users → All users → Beth → Reset password**. Select **Reset password** to submit if available. Before activation the action should be unavailable or denied.
5. Open **PIM → My roles → Microsoft Entra roles → Eligible assignments**. On **Helpdesk Administrator**, select **Activate**, complete MFA if prompted, choose one hour, enter a reason, and select **Activate**.
6. As **approver**, open **PIM → Approve requests → Microsoft Entra roles**. Select helpdesk's request → **Approve**, enter a reason, then **Confirm**.
7. As **helpdesk**, verify the role under **My roles → Microsoft Entra roles → Active assignments**. Sign in again if needed and repeat Beth's reset. It should succeed. Keep the temporary password private.
8. In **Active assignments**, select **Deactivate** on the role and confirm. Sign in again after deactivation and retry the reset. It should be unavailable or denied. As **admin**, open **PIM → Microsoft Entra roles → Resource audit** to find the activation. For the reset itself, check **Entra ID → Monitoring & health → Audit logs** for Beth.

Keep the eligible assignment for removal in exercise 12. Restore the recorded role settings after the lab.

[Role settings](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/pim-how-to-change-default-settings) · [Assign roles](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/pim-how-to-add-role-to-user) · [Role audit](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/pim-how-to-use-audit-log)
