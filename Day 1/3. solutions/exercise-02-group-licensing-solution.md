# Exercise 2 Let the group hand out licenses

Work as **admin**, or as a License Administrator together with a Groups Administrator. License management lives in the **Microsoft 365 admin center** ([admin.microsoft.com](https://admin.microsoft.com)); the Entra portal's **Licenses** pages are read-only and show a banner pointing there. Check under **M365 admin center → Billing → Licenses** that a license with Exchange Online, for example **Microsoft 365 E5**, has at least two free seats, and that one more license, for example **Microsoft Entra ID P2**, has at least five.

## Part A License the mailbox users

1. Open **Entra ID → Groups → All groups → New group**. Create a **Security** group named `Mailbox Users` with **Assigned** membership, and add **Ethan** and **Sara** as members.
2. Open **M365 admin center → Billing → Licenses**, select the Exchange-capable license, open the **Groups** tab, and choose **Assign licenses**. Search for **Mailbox Users**, select it, then **Assign**.
3. Refresh **Entra ID → Users → Ethan → Licenses** until the license shows with **Assignment path: Inherited (Mailbox Users)**; Sara shows the same. The license is assigned within minutes, but Exchange can take longer to finish the mailbox itself. Continue with part B and test the mailboxes at the end.

## Part B Groups and license paths

4. Open **Entra ID → Users → Fiona Carter → Licenses**. The list is empty: the lab script creates users without licenses.
5. Back in **M365 admin center → Billing → Licenses**, select your chosen license, open the **Groups** tab, and choose **Assign licenses → Finance Team**. Before you confirm, expand **Turn apps and services on or off**; you could switch individual service plans off for the whole group here, but leave them on. Select **Assign**.
6. Processing takes a moment in a small tenant. Open **Entra ID → Users → Fiona Carter → Licenses**: the license is there with **Assignment path: Inherited (Finance Team)**. Frank Mitchell and Freya Bennett show the same.
7. Open **Entra ID → Groups → Finance Team → Members**, remove **Frank Mitchell**, and refresh his **Licenses** page. The inherited license disappears at the next processing run, usually within minutes.
8. Attempt to assign the same license to **All Employees**. In the screenshot, the portal shows an insufficient-license warning, **All Employees (26)**, and 20 of 25 available seats. Record the attempt as blocked; no license was assigned, so no licensing result was observed. **All Employees** is the parent group containing the seven department teams. Microsoft documents that group-based licensing doesn't support nested groups, but its documentation doesn't explain this picker warning; don't infer that the 26 count caused the block.
9. Open **M365 admin center → Users → Active users → Fiona Carter → Licenses and apps**, tick the same license, and **Save changes**. In Entra her license now lists both assignment paths: **Direct** and **Inherited (Finance Team)**.
10. On the license's **Groups** tab, select **Finance Team** and choose **Unassign licenses**. After processing, Fiona keeps the license through the **Direct** path. Freya has lost hers: her only path was the group.

| | Result |
|---|---|
| Fiona after the `Finance Team` assignment | Licensed, assignment path **Inherited (Finance Team)** |
| Frank after leaving `Finance Team` | License removed at the next processing run |
| Users licensed through `All Employees` | Not assigned: the portal blocked the attempt; no licensing result was observed |
| Fiona and Freya after the group license is removed | Fiona keeps her direct license; Freya loses hers |

## Answers

1. `All Employees` is the parent group containing seven department groups, with no direct user members. Microsoft documents that group-based licensing doesn't support nested groups. The portal blocks this attempt before assignment, so the exercise doesn't demonstrate license processing; Microsoft documentation doesn't explain how the picker warning relates to the nested members.
2. The group assignment still succeeds: the user inherits the **directory's** location. That default can put a user under the wrong country's service rules, so set the real usage location yourself, as the lab script does with `usageLocation`.
3. One. A user consumes one seat per license, no matter how many assignment paths deliver it. The second path costs nothing and acts as a safety net.
4. Let HR attributes drive a dynamic group, for example `user.department -eq "Finance"` from exercise 16, and assign the license to that group. A correct department value at creation then licenses the hire with no ticket, and a department change moves the license automatically.

**Clean up.** Re-add Frank Mitchell to `Finance Team`. Remove the direct license from Fiona Carter. If the `All Employees` assignment was accepted, remove it too. Check **M365 admin center → Billing → Licenses**: apart from the two seats held by `Mailbox Users`, the free seat count is back where it started, and no lab user keeps a license. Keep the `Mailbox Users` assignment: exercises 3 to 7 need Ethan's and Sara's mailboxes. Before exercise 3, send each mailbox a test message and confirm both users can open their own.

[Group-based licensing basics](https://learn.microsoft.com/en-us/entra/fundamentals/concept-group-based-licensing) · [Assign licenses to a group](https://learn.microsoft.com/en-us/entra/identity/users/licensing-groups-assign) · [Resolve license problems](https://learn.microsoft.com/en-us/entra/identity/users/licensing-groups-resolve-problems) · [Change license paths](https://learn.microsoft.com/en-us/entra/identity/users/licensing-groups-change-licenses)
