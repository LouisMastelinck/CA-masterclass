# Exercise 2 - Require MFA for Batman only

## Assignment

Create a Conditional Access policy that requires MFA for `batman` only.

Your policy must:
- Include `batman`.
- Exclude your break-glass account.
- Require MFA.
- Target all cloud apps.

After you create the policy, run these explicit test scenarios and fill in your experience:

Scenario 1 - Batman to office.com
- Test: Sign in as `batman` at `https://portal.office.com`.
- What was the experience? (fill in): ________________________________

Scenario 2 - Batman to portal.azure.com
- Test: Sign in as `batman` at `https://portal.azure.com`.
- What was the experience? (fill in): ________________________________

Scenario 3 - Break-glass to office.com
- Test: Sign in as break-glass at `https://portal.office.com`.
- What was the experience? (fill in): ________________________________

Scenario 4 - Break-glass to portal.azure.com
- Test: Sign in as break-glass at `https://portal.azure.com`.
- What was the experience? (fill in): ________________________________

When you finish, compare your observations against policy scope and exclusions.

