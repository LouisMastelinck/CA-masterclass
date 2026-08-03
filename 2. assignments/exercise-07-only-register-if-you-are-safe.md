# Exercise 7 - Only register if you are safe

## Assignment

A typical scenario is restricting MFA registration to requests from compliant devices or trusted locations. That works well for onboarding, but it may not cover external users such as remote IT consultants.

Use `spiderman` for this exercise to avoid conflicts with `batman` and `superman` used in later labs.

Exercise 1:
- Create a Conditional Access policy for the user action **Register security information**.
- Include `spiderman` and exclude your break-glass account.
- Reuse the named location from Exercise 5 and mark it as a **Trusted location** in **Conditional Access > Named locations**.
- Use a safe-context control (trusted location and/or compliant device) so registration is allowed only in that safe context.
- Enable the policy and validate behavior directly in the lab.

Exercise 2:
- Build a fallback design where MFA registration is still protected when trusted/compliant conditions are not available.
- Permit registration only by requiring **Temporary Access Pass (TAP)** as the sole allowed authentication method for this registration flow.
- Validate that other methods are not accepted for completing registration in this path.

Important:
- TAP does not work for guest users. If your remote consultant is a guest account, use a trusted-location policy instead of TAP-only fallback.

When you finish:
- Record which policy path is best for employee onboarding.
- Record which policy path is best for external consultants.
