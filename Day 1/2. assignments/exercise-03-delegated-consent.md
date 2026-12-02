# Exercise 3 Test delegated consent

## Assignment

Use Graph Explorer as Alex to see how delegated permissions work.

Your task is to:
- Read Alex's profile with `GET /v1.0/me`.
- Request delegated `Mail.Read` for Graph Explorer. If tenant policy requires admin approval, use that process.
- Read Alex's messages.
- Try reading Beth's messages. Alex must have no mailbox delegation.

Scenario 1 — `GET /v1.0/me/messages?$top=1&$select=subject`:
- Status and result: ____________________

Scenario 2 — `GET /v1.0/users/beth@<domain>/messages?$top=1&$select=subject`:
- Status and result: ____________________

Did approving `Mail.Read` let Alex read everyone's mailbox? Explain why.

[Solution](<../3. solutions/exercise-03-delegated-consent-solution.md>)
