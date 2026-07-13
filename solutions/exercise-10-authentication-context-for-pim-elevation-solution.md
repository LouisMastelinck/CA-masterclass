# Exercise 10 – Authentication context for PIM elevation

## Solution

Set up the step-up flow like this:

1. Go to **Protection** > **Conditional Access** > **Authentication context**.
2. Create a new authentication context for privileged role activation.
3. Create a CA policy targeting that authentication context and require the desired control.
4. Open **Privileged Identity Management** role settings for **Security Administrator**.
5. Configure the role activation settings to use the authentication context you created.
6. Test activation with an eligible account.
7. Confirm that reauthentication is triggered when the role is activated through PIM.
8. Record your explanation of how PIM step-up differs from normal sign-in protection.
