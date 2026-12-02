# Exercise 3 Test delegated consent

## Assignment

Use Graph Explorer as Ethan to see how delegated permissions work.

Your task is to:
- Read Ethan's profile with `GET /v1.0/me`.
- Request delegated `Mail.Read` for Graph Explorer. If Ethan gets **Need admin approval**, ask the lab admin to grant the permission. The exercise does not require the optional admin consent workflow to be enabled.
- Read Ethan's messages.
- Try reading Sara's messages. Ethan must have no mailbox delegation.

Scenario 1 — `GET /v1.0/me/messages?$top=1&$select=subject`:
- Status and result: ____________________

Scenario 2 — `GET /v1.0/users/sara.jenkins@<domain>/messages?$top=1&$select=subject`:
- Status and result: ____________________

Did approving `Mail.Read` let Ethan read everyone's mailbox? Explain why.

[Solution](<../3. solutions/exercise-03-delegated-consent-solution.md>)
