# Exercise 2 Let the group hand out licenses

Use the users and groups that `create-lab-population.ps1` created. None of the lab users start with a license, including `ethan.reed` and `sara.jenkins`. Group-based licensing needs Entra ID P1 for every user who receives a license through a group. Assign and remove licenses in the **Microsoft 365 admin center** ([admin.microsoft.com](https://admin.microsoft.com) → **Billing → Licenses**); the Entra portal only shows the result.

## Part A License the mailbox users

Exercises 3 to 7 read Ethan's and Sara's mailboxes, so their licenses come first.

Your task is to:
- Create a security group `Mailbox Users` with `ethan.reed` and `sara.jenkins` as members.
- Assign a license that includes Exchange Online, for example **Microsoft 365 E5**, to `Mailbox Users`.
- Confirm both users show the license, and note where the portal says it comes from. Mailbox provisioning continues in the background while you do part B.

## Part B Groups and license paths

Pick a license with at least five free seats, for example **Microsoft Entra ID P2**.

Your task is to:
- Check Fiona Carter's licenses before you change anything.
- Assign your chosen license to `Finance Team`. After processing, check Fiona again and note where the portal says her license comes from.
- Remove Frank Mitchell from `Finance Team` and watch what happens to his license.
- Try assigning the same license to `All Employees`. If the portal blocks the assignment because the displayed member count exceeds the available seats (as in the screenshot: 26 members and 20 seats), record it as blocked; don't switch to a larger subscription just for this step. Inspect the group's direct members and note that the attempt did not create an assignment.
- Assign the same license to Fiona **directly** as well. Then remove the license assignment from `Finance Team` and compare Fiona with Freya Bennett.

| | Your prediction | Result |
|---|---|---|
| Fiona after the `Finance Team` assignment | ______ | ______ |
| Frank after leaving `Finance Team` | ______ | ______ |
| Users licensed through `All Employees` | ______ | ______ |
| Fiona and Freya after the group license is removed | ______ | ______ |

1. Nobody got a license from `All Employees`, even though every department team is a member of it. Why?
2. The portal refuses a **direct** license for a user without a usage location, yet a **group** assignment still works for that user. What happens instead, and why does the lab script set `usageLocation` anyway?
3. While Fiona held the same license directly and through `Finance Team`, how many seats did she use?
4. HR wants every new hire licensed on day one without tickets. Exercise 16 builds groups whose members come from a rule on user attributes. Sketch how you would combine the two.

Re-add Frank to `Finance Team`, remove every license assignment from part B, and check that no lab user keeps a license when you've finished. Keep the `Mailbox Users` assignment from part A: the next exercises need those mailboxes. Before you start exercise 3, send a test message to Ethan's and Sara's mailboxes and confirm each user can open their own.

[Solution](<../3. solutions/exercise-02-group-licensing-solution.md>)
