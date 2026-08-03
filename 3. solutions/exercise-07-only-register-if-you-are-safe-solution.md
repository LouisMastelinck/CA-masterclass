# Exercise 7 - Only register if you are safe

## Solution

Use `spiderman` so this lab does not interfere with `batman` and `superman` flows later.

Start with one registration policy and then update that same policy for the second pattern.

Important:
- TAP does not work for guest users. For TAP fallback testing, use a member user like `spiderman`.

Pattern A - trusted/compliant registration gate

1. Open **Microsoft Entra admin center** > **Protection** > **Conditional Access** > **Policies**.
2. Open policy `CA - Registration - Safe Context Only` if it already exists. If not, create it once.
3. Go to **Protection** > **Conditional Access** > **Named locations** and edit the location from Exercise 5 (for example `Current-WAN-IP`) to mark it as a **Trusted location**.
4. Under **Users**, include `spiderman` and exclude your break-glass account.
5. Under **Target resources**, choose **User actions** > **Register security information**.
6. Under **Conditions** > **Locations**, set:
   - **Include**: Any location
   - **Exclude**: All trusted locations
7. Under **Conditions** > **Filter for devices**, set:
   - **Configure**: Yes
   - **Devices matching the rule**: Include filtered devices
   - **Rule syntax**: `device.isCompliant -ne True`
8. Under **Grant**, choose **Block access**.
9. Enable the policy.
   - This design blocks only when both are true: untrusted location and noncompliant device.
   - Result: registration is allowed from trusted location OR compliant device.
10. Test sign-ins directly and review sign-in logs.
11. Validation:
   - Try registration from a trusted/compliant context and confirm access is allowed.
   - Try registration from an untrusted or noncompliant context and confirm access is blocked.

Pattern B - TAP-only fallback for registration (update the same policy)

12. Edit `CA - Registration - Safe Context Only` instead of creating a new policy.
13. Keep **Users** and **Target resources** the same (`spiderman`, **Register security information**).
14. Under **Grant**, select **Require authentication strength** and choose a strength that allows only **Temporary Access Pass (TAP)**.
15. For lab testing, remove the trusted-location exclusion under **Conditions** > **Locations** so attendees can validate TAP fallback without changing WAN/IP ranges.
16. Keep this fallback scoped only to scenarios where trusted/compliant controls are not feasible.
17. Save the updated policy and test the fallback behavior directly.
18. Validation:
   - Start the registration flow and confirm TAP can satisfy the requirement.
   - Confirm non-TAP methods are not accepted for this fallback path.

Expected outcome:

- Registration can be enforced with a safe-context gate, then reconfigured as TAP-only fallback by updating the same policy.
- A controlled TAP-only fallback exists for external users when safe-context controls are not available.
- `spiderman` is isolated for this exercise, avoiding side effects in later labs.
