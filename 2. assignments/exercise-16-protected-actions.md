# Exercise 16 - Protect Conditional Access changes with protected actions

## Assignment

Add step-up protection so sensitive Conditional Access policy changes require reauthentication at action time.

Prerequisites:
- You are signed in with a lab admin account that can manage Conditional Access and protected actions.
- You keep your break-glass account excluded from the enforcement policy.
- Assign `batman` the **Conditional Access Administrator** role for this exercise.

Your task is to:
- Create a Conditional Access authentication context for protected actions.
- Create a Conditional Access policy that targets that authentication context.
- Add protected actions for Conditional Access policy management permissions.
- Test that editing a Conditional Access policy requires reauthentication.

Use these names:
- Authentication context: `PA-CA-PolicyMgmt-StepUp`
- Conditional Access policy: `CA - Protected Actions - CA Policy Management`

Use `batman` as the test user for this exercise.

When you finish:
- Confirm the protected actions are mapped to your authentication context.
- Explain what the user sees before and after satisfying reauthentication.
