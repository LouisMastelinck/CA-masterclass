# Exercise 13 - Time-based Conditional Access

## Assignment

Build a time-based Conditional Access policy and learn how to edit the policy JSON through Microsoft Graph beta. Community research shows the new **Time** condition currently works through Graph beta for user and group-based policies, while the portal does not expose it cleanly and other policy types are not consistently working.[cite:32][cite:35][cite:36][cite:46][cite:68]

Scenario:

`superman` may access a sensitive app only during office hours. Outside the approved time window, access must be blocked.[cite:32]

Your task is to:
- Create a base Conditional Access policy in the portal.
- Use **Office 365** as the test app under **Target resources**.
- Use **Block access** under **Grant controls** for the base policy.
- Retrieve the JSON for that policy.
- Add a `time` condition to the JSON.
- Update the policy through Graph beta.
- Test the sign-in result.

Hints for fetching the JSON:
- You need the policy object ID first. You can get it from the portal (if visible) or by querying Graph for the policy display name.
- In Graph Explorer, use the `beta` endpoint and run a GET against Conditional Access policies, then filter by your policy name.
- In REST, call `GET /beta/identity/conditionalAccess/policies/{policyId}` after you know the ID.
- If you cannot find your policy immediately, wait a moment and query again.

When you finish, you should be able to explain:
- How you retrieved the JSON.
- Which section you edited.
- Which values define the time window.
- Why this is difficult to manage through the portal alone.


