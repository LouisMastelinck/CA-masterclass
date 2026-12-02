# Exercise 9 Does a group include its users

1. As **admin**, open **Entra ID → Groups → All groups → Finance Access → Members → Add members**. Choose **Beth → Select**. Refresh and confirm Beth appears. Use the assigned security group from exercise 1.
2. Open **Entra ID → Roles & admins → Admin units → Finance Support → Groups → Add**. Select **Finance Access → Select**. Check **Groups** lists Finance Access and **Users** still lists only Alex.
3. As **helpdesk**, open **Entra ID → Groups → All groups → Finance Access → Members → Add members**. Choose **Alex → Select**. Refresh and confirm Alex appears alongside Beth.
4. Still as **helpdesk**, open **Entra ID → Users → All users → Beth → Edit properties → Job information**. Try setting **Job title** to **Sales Analyst** and saving. The change should be unavailable or denied. Beth belongs to the group, but her account is outside the AU.
5. As **admin**, open **Finance Support → Users → Add member → Beth → Select**. As **helpdesk**, sign in again and repeat step 4. **Save** should now succeed. Refresh Beth's profile to confirm.
6. As **admin**, restore Beth's original title. In **Finance Support → Users**, select Beth and choose **Remove**. In **Finance Access → Members**, select the test members added here and choose **Remove members**. Confirm both removals.

[Groups and users in an AU](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/administrative-units) · [Add AU members](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/admin-units-members-add)
