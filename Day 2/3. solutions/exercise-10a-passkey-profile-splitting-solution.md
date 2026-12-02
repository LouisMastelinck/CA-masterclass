# Exercise 10a - Split passkey types by user group

## Solution

Use passkey profiles to separate who can use which passkey type:

1. Go to **Protection** > **Authentication methods** > **Policies** > **Passkey (FIDO2)** > **Configure**.
2. Make sure passkey profiles are enabled in your tenant.
3. Create two security groups:
   - `Passkey-DeviceBound-Only`
   - `Passkey-All-Types`
4. Add `superman` to `Passkey-DeviceBound-Only`.
5. Add `batman` to `Passkey-All-Types`.
6. Confirm users are not overlapping between these groups for this lab.

Create profile A (device-bound only):

7. In Passkey (FIDO2) configuration, add profile `DeviceBoundOnly-Profile`.
8. Set **Passkey type** to **Device-bound** only.
9. Set **Enforce attestation** to **Yes** for this profile.
10. Assign this profile to group `Passkey-DeviceBound-Only`.
11. Save the profile.

Create profile B (all passkey types):

12. Add profile `AllTypes-Profile`.
13. Set **Passkey type** to include **Device-bound** and **Synced**.
14. Set **Enforce attestation** to **No** for this profile.
15. Assign this profile to group `Passkey-All-Types`.
16. Save the profile.
17. Note that this profile is similar to the typical default passkey experience in many tenants: users can use both device-bound and synced passkeys.

Attestation nuance for this exercise:

- **Synced passkeys do not support attestation** in Microsoft Entra.
- If attestation is enforced on a profile that allows synced passkeys, synced registration can fail.
- Use attestation-enforced profiles for device-bound scenarios, and non-attested profiles where synced passkeys are allowed.

Validate behavior:

18. Sign in as `superman` at [Security info](https://aka.ms/mysecurityinfo) and start passkey registration.
19. Confirm `superman` is limited to device-bound registration options according to policy.
20. Sign in as `batman` and start passkey registration.
21. Confirm `batman` can register from broader passkey options (device-bound and synced providers, based on platform support).
22. Check **Sign-in logs** and **Authentication methods** events to confirm policy and method behavior.

Expected outcome:

- `superman` can register/use only device-bound passkeys.
- `batman` can register/use both device-bound and synced passkeys.
- The split is enforced by passkey profiles mapped to different groups, not by separate Conditional Access policies.
- Attestation settings align with passkey type support: enforced for device-bound profile, not enforced for profile that includes synced passkeys.

