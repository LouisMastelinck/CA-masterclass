# Administrative units

An Administrative Unit, or AU, selects which users, groups, or devices an admin can manage.

Example: give helpdesk User Administrator for the **Finance Support** AU. Helpdesk can change Alex inside it, but not Beth outside it. Helpdesk may still see Beth in a search.

Adding a group to an AU includes the group itself, not each member's account. Add user accounts directly when helpdesk needs to manage them.

A **restricted management AU** adds protection from other admins. Even a Global Administrator needs an appropriate role assigned to that AU to edit its protected users. Global Administrators can still manage the AU and grant that role; the action is logged.

This differs from the app RBAC exercise: there, the AU selects mailboxes the app can access. Here, it limits which directory objects a person can change.

Sources: [Administrative units](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/administrative-units), [Restricted management](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/admin-units-restricted-management).
