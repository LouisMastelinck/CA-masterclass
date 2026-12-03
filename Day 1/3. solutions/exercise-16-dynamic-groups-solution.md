# Exercise 16 Let a rule pick the members

Work as **admin**, or as at least a Groups Administrator. Dynamic groups need Entra ID P1 for every member.

## Rules on user attributes

1. Open **Entra ID → Groups → All groups → New group**. Choose **Group type: Security**, name it `Dyn Finance`, and set **Membership type** to **Dynamic User**. Select **Add dynamic query**.
2. In the rule builder, choose **Property: department**, **Operator: Equals**, **Value: Finance**. The **Rule syntax** box shows `user.department -eq "Finance"`.
3. Open the **Validate Rules** tab, select **Add users**, and pick **Fiona Carter** and **Larry Dawson**. Select **Validate**. Fiona matches. Larry doesn't, because his department is `Legal`. Select **Save**, then **Create**.
4. Open `Dyn Finance` → **Overview**. Wait until **Membership processing status** shows **Update complete**. In a small tenant this usually takes a few minutes. Open **Members**: Fiona Carter, Frank Mitchell and Freya Bennett, the same three people as in `Finance Team`.
5. On **Members**, **Add members** is unavailable. A dynamic group's members come only from its rule.
6. Open **Users → Larry Dawson → Edit properties → Job information**. Set **Department** to `Finance` and save. Refresh `Dyn Finance` → **Members** until Larry appears, and note the time. Set his department back to `Legal`. He leaves the group at the next processing run.
7. Create `Dyn Managers Central` the same way. Under **Rule syntax**, select **Edit** and enter:

   ```text
   (user.jobTitle -endsWith "Manager") -and (user.city -in ["Chicago","Austin"])
   ```

   Save and create. Five members: Fiona Carter, Hannah Brooks and Ellen Parker in Chicago, Ian Thompson and Otto Hayes in Austin. Sophia Turner and Mila Foster are managers too, but they work in New York.

| | Result |
|---|---|
| Members of `Dyn Finance` | Fiona, Frank, Freya |
| Adding Larry by hand | Not possible: **Add members** is unavailable |
| Larry after his department change | Joins after the next processing run, usually within minutes |
| Members of `Dyn Managers Central` | Five: Fiona, Hannah, Ellen, Ian, Otto |

## Answers

1. A dynamic group's membership belongs to its rule. Members can't be added or removed by hand. Change the user's attributes, or the rule.
2. `Dyn Managers Central` picks him up at its next processing run. Nobody updates the assigned `Department Managers` group unless an admin adds him. Dynamic groups stay correct only if HR keeps the attributes correct.
[Dynamic membership rules](https://learn.microsoft.com/en-us/entra/identity/users/groups-dynamic-membership) · [Create or update a dynamic group](https://learn.microsoft.com/en-us/entra/identity/users/groups-create-rule)
