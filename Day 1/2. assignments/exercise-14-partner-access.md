# Exercise 14 Give a partner access, then close requests

The host owns **Partner Reader**. Sam signs in from the partner tenant. Save the package link for both attempts.

1. Configure B2B for the partner and add it as a connected organization.
2. Create **Partner Reader** with **Member** access to **Project Readers**. Allow the partner to request it. Choose **Hannah Brooks** as approver, a 180-day expiry, and quarterly reviews.
3. As Sam, request access. As Hannah, approve it. Once delivered, find Sam in the group.
4. Remove Sam's package assignment. Confirm Sam disappears from the group.
5. Turn off self-service requests for the package. As Sam, sign in again and try the **original link**.
6. Check the host's request history. How many requests did Sam submit successfully?

| What happened? | First attempt | After requests closed |
|---|---|---|
| Sam's result | _____ | _____ |

## Part B Where does Sam do MFA?

Sam already has MFA registered in the partner tenant. Find out what the host's trust setting changes when the host requires MFA for partner guests.

Your task is to:
- In the host, create a Conditional Access policy that requires MFA for **B2B collaboration guest users from the partner tenant only**. Turn it **On**.
- On the partner's row in **Cross-tenant access settings**, turn **Trust multifactor authentication from Microsoft Entra tenants** off.
- As Sam, in a new private browser window, sign in to the host's My Access portal. Note who asks for MFA, then cancel without registering anything.
- Turn MFA trust on and repeat in a new private window.
- Find both sign-ins in the host's sign-in logs.

| | MFA trust off | MFA trust on |
|---|---|---|
| Was Sam asked for MFA? | ______ | ______ |
| Which tenant asked? | ______ | ______ |
| Did Sam have to register methods in the host? | ______ | ______ |
| What do the host's sign-in logs show? | ______ | ______ |

1. With trust on, is MFA optional for Sam?
2. What would trust on do if the host had no MFA policy for guests?
3. Trusting MFA means trusting the partner's MFA. What could you add to the policy to control *which* MFA you accept?

Leave the policy and trust settings in place for the remaining exercises. Restore the recorded values during course cleanup if the tenant will be reused.

[Solution](<../3. solutions/exercise-14-partner-access-solution.md>)
