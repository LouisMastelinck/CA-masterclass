# Exercise 16 Let a rule pick the members

Work as **admin**, or as at least a Groups Administrator. Dynamic groups need Entra ID P1 for every member. MemberOf Next needs Microsoft Entra ID Governance.

## Part A Rules on user attributes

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

## Part B MemberOf: a group built from other groups

8. Open **Groups → All groups → All Employees** and copy its **Object ID**.
9. Create a new group: **Security**, name `Dyn All Staff`, **Membership type: Dynamic User**, **Group priority: Standard**. Select **Add dynamic query**. In the rule builder, choose **Operator: MemberOf** and paste the object ID into **Value**. The rule reads:

   ```text
   user.memberOf -any (group.objectId -in ['<All Employees object ID>'])
   ```

   Select **Save**, then **Create**. If **Standard** is unavailable or the save fails with a licence error, the tenant has no ID Governance. Follow the rest as an instructor demo.
10. A new Standard priority group is processed straight away. When the first run finishes, `Dyn All Staff` has **no members**. `All Employees` contains seven groups and no users, and MemberOf counts only **direct** members of a source group.
11. Copy the object IDs of the seven department teams: Finance, HR, IT, Sales, Marketing, Engineering and Operations. Open `Dyn All Staff` → **Dynamic membership rules** and replace the ID with all seven, separated by commas. Save. After the next run the group has **19 members**: everyone except Larry Dawson, who is in no group. A user in more than one source group appears once. `IT Helpdesk` adds nobody new, because Ivan and Irene are also direct members of `IT Team`.
12. Create `Dyn Chicago Finance and Sales` with **Standard** priority. Pick **MemberOf** with the object IDs of `Finance Team` and `Sales Team`, then select **Edit** under **Rule syntax** and add the city:

    ```text
    user.memberOf -any (group.objectId -in ['<Finance Team ID>','<Sales Team ID>']) -and user.city -eq "Chicago"
    ```

    Three members: the Finance staff. The Sales team works in New York. **Validate Rules** doesn't work for MemberOf rules, so check the members list instead.
13. Edit any MemberOf rule and add the object ID of `Dyn Finance`. A dynamic group can't be a source group. Expect the save to fail or the group to show a processing error. Check which in rehearsal. Put the rule back.

| | Result |
|---|---|
| `Dyn All Staff` from `All Employees` | Empty: only nested groups, no direct members |
| `Dyn All Staff` from the seven teams | 19 users, everyone but Larry |
| `Dyn Chicago Finance and Sales` | Three: Fiona, Frank, Freya |
| `Dyn Finance` as a source group | Not allowed: source groups must have assigned membership |

## Answers

1. A dynamic group's membership belongs to its rule. Members can't be added or removed by hand. Change the user's attributes, or the rule.
2. `Dyn Managers Central` picks him up at its next processing run. Nobody updates the assigned `Department Managers` group unless an admin adds him. Dynamic groups stay correct only if HR keeps the attributes correct.
3. MemberOf takes only the direct members of each source group. It doesn't follow nested groups, and `All Employees` holds groups, not users.
4. No. MemberOf groups update twice a day, so someone can keep access for up to half a day. Remove access directly, or use a group that updates as directory changes arrive.
5. They stopped updating and stayed frozen with their last members. With ID Governance, setting each group's **Group priority** to **Standard** moves it to MemberOf Next with the same rule. Without it, rebuild the group another way.

**Clean up.** Delete `Dyn Finance`, `Dyn Managers Central`, `Dyn All Staff` and `Dyn Chicago Finance and Sales`. Check that Larry Dawson's department is `Legal`.

[Dynamic membership rules](https://learn.microsoft.com/en-us/entra/identity/users/groups-dynamic-membership) · [Create or update a dynamic group](https://learn.microsoft.com/en-us/entra/identity/users/groups-create-rule) · [MemberOf Next and Transitive Reports To](https://learn.microsoft.com/en-us/entra/identity/users/groups-dynamic-rule-advanced) · [Deprecated memberOf preview](https://learn.microsoft.com/en-us/entra/identity/users/groups-dynamic-rule-member-of)
