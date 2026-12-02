# Exercise 8 Let Ivan manage Finance

1. As **admin**, open **Entra ID → Roles & admins → Admin units → Add**. Name the unit **Finance Support**. Leave **Restricted management administrative unit** at **No**. Select **Review + create → Create**.
2. Open **Finance Support → Users → Add member**. Search for **Ethan**, select the account, then **Select**. Refresh **Users**. Ethan should be the only entry.
3. Within **Finance Support**, open **Roles and administrators → User Administrator → Add assignments**. Choose **Ivan → Select**. Complete **Add**. If your tenant shows the PIM assignment screen, choose **Active**, an end time covering this lab, and **Assign**. Check that the role lists Ivan under Finance Support.
4. In the **Ivan** browser profile, sign in again. Open **Entra ID → Users → All users → Ethan → Edit properties**. Under **Job information**, set **Job title** to **Finance Analyst**, then **Save**. Reopen Ethan's **Properties** to confirm.
5. Open **Sara** by the same route and try saving **Sales Analyst**. Editing should be unavailable or denied. Refresh and confirm Sara's title is unchanged.

Finding Sara in the directory is expected. The role limits whose details Ivan can change. If the edit succeeds, check Ivan's other roles and group memberships. Set Ethan's job title back to **Software Engineer** when you've confirmed the result. Keep the Finance Support assignment for exercise 9.

[Assign an AU role](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/admin-units-assign-roles) · [User properties](https://learn.microsoft.com/en-us/entra/fundamentals/how-to-manage-user-profile-info)
