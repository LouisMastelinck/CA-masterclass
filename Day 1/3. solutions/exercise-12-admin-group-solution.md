# Exercise 12 Give a group an admin role

1. As **admin**, open **ID Governance → Privileged Identity Management → Microsoft Entra roles → Roles → Helpdesk Administrator**. On **Eligible assignments**, find **helpdesk → Remove** and confirm. Check **Active assignments** and remove any remaining direct lab assignment to helpdesk.
2. Open **Entra ID → Groups → All groups → New group**. Set **Group type** to **Security**, name it **Support Team**, and set **Microsoft Entra roles can be assigned to the group** to **Yes**. Use **Assigned** membership. Under **Owners**, select the lab admin. Leave the member list empty and choose **Create**. Confirm the role-assignable group prompt.
3. Open **PIM → Microsoft Entra roles → Assignments → Add assignments**. Choose **Helpdesk Administrator**, scope **Directory**, and **Support Team** as the member. Select **Next → Active**, enter a lab justification, set the end to tomorrow, and **Assign**. Check **Active assignments** shows **Support Team**.
4. Open **Entra ID → Groups → All groups → Support Team → Members → Add members**. Select **helpdesk → Select**. Refresh and confirm the account appears.
5. As **helpdesk**, sign in again. Open **Entra ID → Users → All users → Beth → Reset password → Reset password**. After the role takes effect the reset should succeed. Keep the temporary password private.
6. As **admin**, open **Support Team → Members**, select helpdesk, choose **Remove members**, and confirm. As **helpdesk**, start a new sign-in and repeat the reset after the membership change takes effect. It should be unavailable or denied.

Keep **Support Team** and its active role for exercise 13. Helpdesk should now be outside the group. The role-assignable option can only be set when creating a group.

[Role-assignable groups](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/groups-concept) · [Time-limited role assignments](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/pim-how-to-add-role-to-user)
