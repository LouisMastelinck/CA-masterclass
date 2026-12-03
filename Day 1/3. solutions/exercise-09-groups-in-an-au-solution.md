# Exercise 9 Does a group include its users

1. As **admin**, open **Entra ID → Groups → All groups → Finance Team → Members**. Record the existing members and whether the group is already in **Finance Support**. If Sara is not already a member, select **Add members → Sara → Select**. Refresh and confirm Sara appears. If Ethan is already a member, choose another user who is not in the group for step 3 and record the substitution. The assigned group was created by the lab population script.
2. Open **Entra ID → Roles & admins → Admin units → Finance Support → Groups → Add**. Select **Finance Team → Select** if it is not already present. Check **Groups** lists Finance Team and **Users** still lists only Ethan.
3. As **Ivan**, open **Entra ID → Groups → All groups → Finance Team → Members → Add members**. Choose **Ethan → Select**. Refresh and confirm Ethan appears alongside Sara.
4. Still as **Ivan**, open **Entra ID → Users → All users → Sara → Edit properties → Job information**. Try setting **Job title** to **Sales Analyst** and saving. The change should be unavailable or denied. Sara belongs to the group, but her account is outside the AU.
5. As **admin**, open **Finance Support → Users → Add member → Sara → Select**. As **Ivan**, sign in again and repeat step 4. **Save** should now succeed. Refresh Sara's profile to confirm.
6. As **admin**, restore Sara's original title. In **Finance Support → Users**, remove Sara if added in step 5. In **Finance Team → Members**, remove only the test members added here; keep the original members. In **Finance Support → Groups**, remove Finance Team only if added in step 2. Confirm the original memberships remain.

If Exercise 2 assigned a license to Finance Team, adding Sara or Ethan may also assign that license and consume available seats. Removing the test members removes that group-based license path after processing; their separate `Mailbox Users` license assignment is unchanged.

[Groups and users in an AU](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/administrative-units) · [Add AU members](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/admin-units-members-add)
