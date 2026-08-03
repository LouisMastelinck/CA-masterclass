# Exercise 3 - SSPR with one method

## Assignment

Configure SSPR so that users need two authentication methods to reset their password.

Create a group named `SSPR-Enabled`, add `batman` to that group, and scope SSPR to this group.

Then sign in as `batman`. If you are prompted to register authentication information, register enough methods to satisfy a two-method reset requirement (for example SMS and Microsoft Authenticator). If you are not prompted, open **Security info** and check whether at least two suitable methods are already registered.

Note: SSPR configuration changes can take up to 60 minutes to propagate. If behavior does not match immediately, wait and test again.

When you finish, confirm that two registered methods are required to meet the SSPR requirement.

