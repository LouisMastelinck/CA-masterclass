# Exercise 2 Let the group hand out licenses

Work as **admin**, or as a License Administrator together with a Groups Administrator. Check under **Entra ID → Billing → Licenses → All products** that a license with Exchange Online, for example **Microsoft 365 E5**, has at least two free seats, and that one more license, for example **Microsoft Entra ID P2**, has at least five.

## Part A License the mailbox users

1. Open **Entra ID → Groups → All groups → New group**. Create a **Security** group named `Mailbox Users` with **Assigned** membership, and add **Ethan** and **Sara** as members.
2. Open **Mailbox Users → Licenses → + Assignments**, tick the Exchange-capable license, and select **Save**.
3. Refresh **Users → Ethan → Licenses** until the license shows with **Assignment path: Inherited (Mailbox Users)**; Sara shows the same. The license is assigned within minutes, but Exchange can take longer to finish the mailbox itself. Continue with part B and test the mailboxes at the end.

## Part B Groups and license paths

4. Open **Entra ID → Users → Fiona Carter → Licenses**. The list is empty: the lab script creates users without licenses.
5. Open **Entra ID → Groups → All groups → Finance Team → Licenses → + Assignments**. Tick your chosen license. Expand it to see the individual service plans; you could switch plans off here for the whole group, but leave them on. Select **Save**.
6. Processing takes a moment in a small tenant. Refresh the group's **Licenses** page until the assignment shows no errors. Open **Users → Fiona Carter → Licenses**: the license is there with **Assignment path: Inherited (Finance Team)**. Frank Mitchell and Freya Bennett show the same.
7. Open **Finance Team → Members**, remove **Frank Mitchell**, and refresh his **Licenses** page. The inherited license disappears at the next processing run, usually within minutes. If nothing changes, open the group's **Licenses** page and select **Reprocess**.
8. Assign the same license to **All Employees** and wait for processing. No user gains a license. The group contains only the seven department teams, and group-based licensing applies to **direct user members** only: it never flows through nested groups.
9. Open **Users → Fiona Carter → Licenses → + Assignments** and assign the same license directly. Her license now lists both assignment paths: **Direct** and **Inherited (Finance Team)**.
10. Open **Finance Team → Licenses**, select the license, then **Remove license**. After processing, Fiona keeps the license through the **Direct** path. Freya has lost hers: her only path was the group.

| | Result |
|---|---|
| Fiona after the `Finance Team` assignment | Licensed, assignment path **Inherited (Finance Team)** |
| Frank after leaving `Finance Team` | License removed at the next processing run |
| Users licensed through `All Employees` | Nobody: it has no direct user members |
| Fiona and Freya after the group license is removed | Fiona keeps her direct license; Freya loses hers |

## Answers

1. Group-based licensing reads only the direct members of the group. `All Employees` holds seven groups and no users, and the license does not flow into nested groups. License the department teams themselves, or a dynamic user group as in exercise 16.
2. The group assignment still succeeds: the user inherits the **directory's** location. That default can put a user under the wrong country's service rules, so set the real usage location yourself, as the lab script does with `usageLocation`.
3. One. A user consumes one seat per license, no matter how many assignment paths deliver it. The second path costs nothing and acts as a safety net.
4. Let HR attributes drive a dynamic group, for example `user.department -eq "Finance"` from exercise 16, and assign the license to that group. A correct department value at creation then licenses the hire with no ticket, and a department change moves the license automatically.

**Clean up.** Re-add Frank Mitchell to `Finance Team`. Remove the direct license from Fiona Carter and the group assignment from `All Employees`. Check **Billing → Licenses → All products**: apart from the two seats held by `Mailbox Users`, the free seat count is back where it started, and no lab user keeps a license. Keep the `Mailbox Users` assignment: exercises 3 to 7 need Ethan's and Sara's mailboxes. Before exercise 3, send each mailbox a test message and confirm both users can open their own.

[Group-based licensing basics](https://learn.microsoft.com/en-us/entra/fundamentals/concept-group-based-licensing) · [Assign licenses to a group](https://learn.microsoft.com/en-us/entra/identity/users/licensing-groups-assign) · [Resolve license problems](https://learn.microsoft.com/en-us/entra/identity/users/licensing-groups-resolve-problems) · [Change license paths](https://learn.microsoft.com/en-us/entra/identity/users/licensing-groups-change-licenses)
