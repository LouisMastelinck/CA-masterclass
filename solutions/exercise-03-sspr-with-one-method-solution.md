# Exercise 3 – SSPR with one method

## Solution

Use this setup and verification flow:

1. Go to **Protection** > **Password reset**.
2. In **Properties**, enable self-service password reset for the scope used in your lab.
3. In **Authentication methods**, set **Number of methods required to reset** to **1**.
4. Save the configuration.
5. Sign in as `batman`.
6. If prompted to register authentication info, register a phone number for SMS.
7. If not prompted, open **Security info** and confirm at least one eligible method is already registered.
8. Validate that `batman` can start password reset with one registered method in line with your tenant setting.

Expected outcome:

- SSPR is enabled for the intended scope.
- Only one method is required for reset.
- `batman` has at least one registered method that satisfies the reset requirement.
