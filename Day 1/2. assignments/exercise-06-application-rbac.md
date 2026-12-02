# Exercise 6 Add application RBAC

## Assignment

Give Mail Reader the `Application Mail.Read` role for an Administrative Unit containing Alex only.

Your task is to:
- Create a normal AU named `App Mailboxes` and add Alex directly. Leave Beth outside it.
- Create the Exchange reference to Mail Reader's service principal.
- Assign the role for that AU.
- Keep the broad Entra `Mail.Read` grant for this exercise.
- Compare the Exchange RBAC test with real requests using the app token.

Alex — RBAC `InScope` / Graph status: __________ / __________

Beth — RBAC `InScope` / Graph status: __________ / __________

If RBAC says Beth is outside the scope, why can the app still read her mailbox?

[Solution](<../3. solutions/exercise-06-application-rbac-solution.md>)
