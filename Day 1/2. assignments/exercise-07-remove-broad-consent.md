# Exercise 7 Prove the RBAC limit

## Assignment

Make Mail Reader rely only on its Exchange RBAC role.

Your task is to:
- Remove the actual tenant-wide `Mail.Read` consent grant from Mail Reader.
- Remove that requested permission from its app registration too.
- Keep the Exchange role and AU unchanged.
- Request a new app token and test both mailboxes again.

Ethan — expected allowed; actual HTTP status: ____________________

Sara — expected denied; actual HTTP status: ____________________

Allow for Exchange's permission cache. A new token alone does not clear it.

Finish only when Ethan succeeds and Sara is denied. Then delete the test secret.

[Solution](<../3. solutions/exercise-07-remove-broad-consent-solution.md>)
