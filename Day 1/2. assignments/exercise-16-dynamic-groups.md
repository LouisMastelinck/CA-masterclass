# Exercise 16 Let a rule pick the members

Use the users and groups that `create-lab-population.ps1` created. Before starting, confirm `Finance Team` contains Fiona, Frank and Freya; add Frank back if needed. Dynamic groups need Entra ID P1.

## Rules on user attributes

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

1. Why can't you add Larry to `Dyn Finance` by hand?
2. Hugo Ramirez is promoted to `Recruiting Manager`. Which group picks him up by itself: `Dyn Managers Central` or the assigned `Department Managers`?

[Solution](<../3. solutions/exercise-16-dynamic-groups-solution.md>)
