# Exercise 16 Let a rule pick the members

Use the users and groups that `create-lab-population.ps1` created. Part A needs Entra ID P1. Part B needs Microsoft Entra ID Governance.

## Part A Rules on user attributes

Your task is to:
- Create a dynamic user security group `Dyn Finance` with the rule `user.department -eq "Finance"`. Before you save it, use **Validate Rules** on Fiona Carter and Larry Dawson.
- Compare its members with the assigned group `Finance Team`.
- Try to add Larry to `Dyn Finance` by hand.
- Change Larry's department to `Finance`. Note how long he takes to appear, then change it back to `Legal`.
- Create `Dyn Managers Central` with one rule: job titles that end in `Manager`, in Chicago or Austin only. Use `-in` for the cities.

| | Your prediction | Result |
|---|---|---|
| Members of `Dyn Finance` | ______ | ______ |
| Adding Larry by hand | ______ | ______ |
| Larry after his department change | ______ | ______ |
| Members of `Dyn Managers Central` | ______ | ______ |

## Part B MemberOf: a group built from other groups

Microsoft ended the first `memberOf` preview on 3 November 2026. Its replacement, **MemberOf Next**, uses the same rule syntax but runs on **Standard** priority.

Your task is to:
- Create `Dyn All Staff` with Standard priority. Its rule includes the members of `All Employees`. Predict the member count before you open the group.
- Change the rule so it uses the seven department teams as source groups instead. Predict again.
- Create `Dyn Chicago Finance and Sales` from `Finance Team` and `Sales Team`, limited to users in Chicago.
- Try to use `Dyn Finance` from part A as a source group.

| | Your prediction | Result |
|---|---|---|
| `Dyn All Staff` from `All Employees` | ______ | ______ |
| `Dyn All Staff` from the seven teams | ______ | ______ |
| `Dyn Chicago Finance and Sales` | ______ | ______ |
| `Dyn Finance` as a source group | ______ | ______ |

1. Why can't you add Larry to `Dyn Finance` by hand?
2. Hugo Ramirez is promoted to `Recruiting Manager`. Which group picks him up by itself: `Dyn Managers Central` or the assigned `Department Managers`?
3. Why did `Dyn All Staff` stay empty the first time?
4. Would you use a MemberOf group to remove someone's access on their last day? Why?
5. What happened on 3 November 2026 to groups that still used the first `memberOf` preview?

Delete the four `Dyn` groups and check that Larry's department is `Legal` again when you've finished.

[Solution](<../3. solutions/exercise-16-dynamic-groups-solution.md>)
