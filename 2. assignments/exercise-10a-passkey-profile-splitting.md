# Exercise 10a - Split passkey types by user group

## Assignment

Configure passkey access so different user groups can use different passkey types.

Your task is to:
- Create one group that is allowed to use only **device-bound passkeys**.
- Create one group that is allowed to use **all passkey types** (device-bound and synced).
- Configure passkey profiles in Microsoft Entra Authentication methods and assign each profile to the correct group.
- Validate the registration experience for each group.

Suggested test mapping:
- `superman` -> device-bound only
- `batman` -> all passkey types

When you finish, explain why privileged users are often restricted to device-bound passkeys while standard users can be allowed synced passkeys.

