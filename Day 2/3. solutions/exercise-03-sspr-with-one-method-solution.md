# Exercise 3 - SSPR with one method

## Solution

Use this setup and verification flow:

1. Create a security group named `SSPR-Enabled`.
2. Add `batman` to `SSPR-Enabled`.
3. Go to **Protection** > **Password reset**.
4. In **Properties**, enable self-service password reset for the intended scope and target group `SSPR-Enabled`.
5. In **Registration**, ensure **Require users to register when signing in** is set to **Yes**.
6. In **Authentication methods**, set **Number of methods required to reset** to **2**.
7. Save the configuration.
8. Sign in as `batman`.
9. If prompted to register authentication info, register enough methods to satisfy the two-method requirement (for example SMS and Microsoft Authenticator).
10. If not prompted, open **Security info** and confirm at least two eligible methods are already registered.
11. Validate that `batman` needs two methods to complete password reset in line with your tenant setting.

Expected outcome:

- SSPR is enabled for the intended scope.
- Scope is limited to the `SSPR-Enabled` group.
- Registration at sign-in is required for in-scope users.
- Two methods are required for reset.
- `batman` has at least two registered methods that satisfy the reset requirement.

