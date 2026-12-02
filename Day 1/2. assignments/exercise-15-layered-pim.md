# Exercise 15 Layered PIM: one activation, two kinds of access

One PIM activation can give you some access straight away and make other access *available to request*. Find out which is which, and where the approval really protects you.

## The design

Build a new role-assignable group, `Tier-1 Ops`, with two role assignments:

| On the group | Assignment type | What it lets members do | Activation rules |
|---|---|---|---|
| Helpdesk Administrator | **Active** | Reset Sara's password | None. It works as soon as you're a member |
| User Administrator | **Eligible** | Change Sara's job title | MFA, reason, **approval by `hannah.brooks`**, 1 hour max |

Ivan is an **eligible member** of `Tier-1 Ops`. Membership activation needs MFA and a reason, but **no approval**, with a 2-hour maximum.

## Assignment

Your task is to:
- Remove anything left from exercises 11–13 that gives Ivan a role. Ivan must not be a member or owner of `Support Team`.
- Create `Tier-1 Ops` as a security group with Assigned membership, and enable **Microsoft Entra roles can be assigned to the group** when you create it. Keep it outside `Executive Support`.
- Give the group both role assignments from the table. Record the original **User Administrator** role settings before you change them.
- Bring `Tier-1 Ops` into PIM for Groups and make Ivan an **Eligible Member** for one day.
- As Ivan, test both actions on Sara at each moment below, and note what **PIM → My roles** shows.

| Moment | Reset Sara's password | Change Sara's job title | What My roles shows |
|---|---|---|---|
| 1. Before any activation | ______ | ______ | ______ |
| 2. Membership activated (no approval) | ______ | ______ | ______ |
| 3. User Administrator requested, not yet approved | ______ | ______ | ______ |
| 4. After approval | ______ | ______ | ______ |
| 5. User Administrator deactivated | ______ | ______ | ______ |
| 6. Membership deactivated, new sign-in | ______ | ______ | ______ |

Questions:
1. How many activations did Ivan need to change Sara's job title? In which order?
2. At moment 2, Ivan could already reset Sara's password without anyone approving it. Why didn't the approval on User Administrator prevent that?
3. You want approval before *any* admin power. Which setting do you change?
4. At moment 1, why can't Ivan see User Administrator under **My roles → Microsoft Entra roles**?

## Part B The owner bypass

You've now fixed question 3: member activation needs approval. Does that close every path into the group?

Your task is to:
- As admin, turn on **approval** for member activation of `Tier-1 Ops`.
- Make Ivan a permanent **owner** of `Tier-1 Ops`, as if someone had added an owner "to manage the group". Leave Ivan's eligible membership in place, and make sure the membership isn't active.
- As Ivan, try to get Helpdesk Administrator **without** any PIM activation.

| Check | Result |
|---|---|
| Did Ivan need approval to become a member? | ______ |
| Reset Sara's password | ______ |
| Where does the change show up: PIM resource audit or the Entra audit log? | ______ |
| How does PIM list Ivan's membership now? | ______ |

5. Why didn't the approval you just added stop Ivan?
6. Name two settings or habits that would have prevented this.

Remove Ivan as owner and as a direct member when you've finished.

[Solution](<../3. solutions/exercise-15-layered-pim-solution.md>)
