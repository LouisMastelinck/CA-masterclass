# Exercise 10 Protect an account with a restricted AU

1. As **Global Administrator**, open **Entra ID → Users → All users → Olivia → Edit properties → Job information**. Record Olivia's current title, enter **Executive Assistant**, then **Save**. Refresh her profile to confirm the change.
2. Open **Entra ID → Roles & admins → Admin units → Add**. Enter **Executive Support**, set **Restricted management administrative unit** to **Yes**, then **Review + create → Create**. This choice is fixed when the AU is created.
3. Open **Executive Support → Users → Add member**. Select **Olivia → Select**. Confirm Olivia appears. Use only the prepared account with no admin roles.
4. Still as **Global Administrator**, reopen Olivia's profile and try saving **Executive Coordinator**. Without a role in this AU, the edit should be unavailable or denied. Refresh and check that **Executive Assistant** remains.
5. As **admin**, open **Executive Support → Roles and administrators → User Administrator → Add assignments**. Choose **Hannah Brooks → Select → Add**. If prompted for assignment type, choose **Active** and complete **Assign**.
6. In **Hannah's** browser profile, sign in again. Repeat step 4 and refresh. This time the title should read **Executive Coordinator**.
7. As **admin**, open **Entra ID → Monitoring & health → Audit logs**. Set the date to the lab period, select **RoleManagement** under category, and open the role assignment event. Check the target and the account that made the change.

A Global Administrator can grant an AU-scoped role, including to themselves. The assignment leaves an audit record.

**Clean up:** As admin, open **Executive Support → Users**, select Olivia and **Remove**. Under **Roles and administrators → User Administrator**, remove Hannah's assignment. Restore Olivia's original title.

[Restricted management AUs](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/admin-units-restricted-management) · [Assign an AU role](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/admin-units-assign-roles)
