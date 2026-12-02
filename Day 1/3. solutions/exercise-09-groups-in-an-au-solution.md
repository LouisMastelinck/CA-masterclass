# Exercise 9 Does a group include its users

1. As **admin**, open **Entra ID → Groups → All groups → Finance Access → Members → Add members**. Choose **Sara → Select**. Refresh and confirm Sara appears. Use the assigned security group from exercise 1.
2. Open **Entra ID → Roles & admins → Admin units → Finance Support → Groups → Add**. Select **Finance Access → Select**. Check **Groups** lists Finance Access and **Users** still lists only Ethan.
3. As **Ivan**, open **Entra ID → Groups → All groups → Finance Access → Members → Add members**. Choose **Ethan → Select**. Refresh and confirm Ethan appears alongside Sara.
4. Still as **Ivan**, open **Entra ID → Users → All users → Sara → Edit properties → Job information**. Try setting **Job title** to **Sales Analyst** and saving. The change should be unavailable or denied. Sara belongs to the group, but her account is outside the AU.
5. As **admin**, open **Finance Support → Users → Add member → Sara → Select**. As **Ivan**, sign in again and repeat step 4. **Save** should now succeed. Refresh Sara's profile to confirm.
6. As **admin**, restore Sara's original title. In **Finance Support → Users**, select Sara and choose **Remove**. In **Finance Access → Members**, select the test members added here and choose **Remove members**. Confirm both removals.

[Groups and users in an AU](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/administrative-units) · [Add AU members](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/admin-units-members-add)
