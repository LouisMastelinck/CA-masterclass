# Conditional Access Workshop - Exercise Goals

This page maps each assignment and its corresponding solution to the practical learning outcomes.
It is based on the workshop content and validated against Microsoft Learn guidance for Entra authentication methods, Conditional Access, passkeys, authentication strengths, PIM authentication context, authentication flows, and Identity Protection risk remediation.

## Exercise 1 - Authentication methods baseline

Assignment + solution focus:
- Configure a tenant-wide authentication method baseline.
- Enable Passkey (FIDO2), SMS, Microsoft Authenticator, and Temporary Access Pass.
- Disable voice call and hardware OATH tokens.

Learners will learn:
- How authentication method policy is configured and scoped.
- The difference between enabled versus disabled method availability at registration and sign-in.
- Why setting a baseline early prevents inconsistent behavior in later labs.

## Exercise 2 - Require MFA for Batman only

Assignment + solution focus:
- Build a user-targeted Conditional Access policy requiring MFA for one user.
- Exclude a break-glass account.
- Validate behavior across Office and Azure portals.

Learners will learn:
- Core Conditional Access construction: users, target resources, grant controls, enablement.
- Why exclusions are operationally critical for emergency access.
- How to interpret policy scope versus other enforced controls (for example platform-managed admin protections).

## Exercise 3 - SSPR with one method

Assignment + solution focus:
- Enable SSPR for a scoped group.
- Require two methods for password reset.
- Validate user registration state and reset readiness.

Learners will learn:
- SSPR scope design using groups.
- The difference between registration requirements and reset requirements.
- Operational realities such as propagation delay and staged validation.

## Exercise 4 - Register SMS, then block SMS for Batman

Assignment + solution focus:
- Keep SMS registered, then disable SMS as an allowed method by policy.
- Retest sign-in method options.

Learners will learn:
- Registered method data and allowed sign-in methods are separate controls.
- Method lifecycle thinking: registration can remain while sign-in usage is blocked.
- How to troubleshoot "method exists but cannot be used" behavior.

## Exercise 4A - Discover and disable administrator SSPR policy

Assignment + solution focus:
- Investigate admin versus normal-user SSPR behavior.
- Disable admin SSPR through Graph PowerShell authorization policy.
- Verify policy state in Graph.

Learners will learn:
- Administrator reset policy differences in Entra SSPR.
- Why privileged-account reset controls are stricter than standard users.
- How to use Graph policy values as the source of truth when UI behavior is inconsistent.

## Exercise 5 - Block Superman from current IP

Assignment + solution focus:
- Find current WAN IP.
- Create a named location using /32 CIDR.
- Block one user only from that exact location.

Learners will learn:
- Named location and network condition targeting in Conditional Access.
- Why /32 means one exact public IP.
- How location-based controls can be precise without globally blocking a user.

## Exercise 6 - Two ways to require compliant Windows devices

Assignment + solution focus:
- Design A: grant only if Windows device is compliant.
- Design B: block filtered noncompliant Windows devices.
- Compare outcomes in sign-in logs and block messages.

Learners will learn:
- Multiple policy constructions can enforce equivalent intent.
- Device compliance as a trust signal in access decisions.
- Log-based verification when ideal positive-test hardware is unavailable.

## Exercise 7 - No compliant or managed device, no sync

Assignment + solution focus:
- Target Office 365 sync scenarios.
- Require compliant or managed posture for client sync access.
- Test behavior on unmanaged/noncompliant versus trusted devices.

Learners will learn:
- How client app and device conditions affect synchronization workflows.
- Practical enforcement of "managed or compliant" for productivity apps.
- Real-world difference between browser access and sync-capable client access patterns.

## Exercise 8 - Enable and register passkeys

Assignment + solution focus:
- Enable Passkey (FIDO2) for all users.
- Register a passkey via Security info.
- Compare passkey assurance versus SMS.

Learners will learn:
- End-to-end passkey enablement and user registration flow.
- Why passkeys are phishing-resistant and stronger than OTP-based methods.
- How to validate new method usability in sign-in and Security info.

## Exercise 8A - Split passkey types by user group

Assignment + solution focus:
- Create separate passkey profiles by group.
- Enforce device-bound only for one group.
- Allow both device-bound and synced passkeys for another group.

Learners will learn:
- Profile-based passkey segmentation strategy.
- Security tradeoffs between device-bound and synced passkeys.
- Why privileged users are often constrained to device-bound credentials.
- Attestation compatibility nuance (synced passkeys do not support attestation).

## Exercise 9 - Custom authentication strength

Assignment + solution focus:
- Create a custom authentication strength with selected methods only.
- Make it available for Conditional Access grant controls.

Learners will learn:
- Authentication strength as method-quality enforcement, not just "MFA yes/no".
- How to curate an allowed method set for sensitive scenarios.
- Readiness checks needed before applying stricter method requirements.

## Exercise 10 - Require passkey for Exchange Administrators

Assignment + solution focus:
- Scope policy to Exchange Administrator role.
- Require phishing-resistant authentication strength.
- Confirm weaker methods fail.

Learners will learn:
- Role-targeted Conditional Access for privileged operations.
- Why method class matters even when weaker methods are valid MFA.
- How authentication strength blocks downgrade to phishable methods.

## Exercise 11 - Authentication context for PIM elevation

Assignment + solution focus:
- Create authentication context.
- Bind context to Conditional Access policy.
- Apply it to Security Administrator role activation in PIM.

Learners will learn:
- Step-up design for privileged elevation events.
- Difference between baseline sign-in protection and elevation-time assurance.
- How PIM + authentication context reduces risk from already signed-in sessions.

## Exercise 12 - Time-based Conditional Access

Assignment + solution focus:
- Build a base policy in portal.
- Retrieve and patch policy JSON through Graph beta.
- Add and test the time condition payload.

Learners will learn:
- API-driven Conditional Access editing when portal controls are limited.
- Safe workflow for policy ID lookup, JSON inspection, PATCH updates, and validation.
- Preview-feature risk management: accepted payloads may not always enforce as expected.

## Exercise 13 - Block device code authentication

Assignment + solution focus:
- Validate Azure CLI device code sign-in baseline.
- Create policy blocking Device code flow.
- Retest and confirm enforcement in sign-in logs.

Learners will learn:
- Authentication flow conditions in Conditional Access.
- How to contain token phishing surface by blocking device code where not needed.
- Protocol-level testing mindset: baseline first, then control, then re-test.

## Exercise 14 - User risk and password reset requirement

Assignment + solution focus:
- Create user-risk-based Conditional Access.
- Require risk remediation for medium/high user risk.
- Simulate compromise signal and validate remediation outcome.

Learners will learn:
- Adaptive access using Identity Protection risk signals.
- How risk remediation drives user action and session revocation.
- Difference between admin-triggered risk state and user self-remediation outcome.

## Cross-exercise capability growth

By the end of the workshop, learners should be able to:
- Design and scope Conditional Access policies safely with break-glass strategy.
- Distinguish method registration, method allowance, and method strength requirements.
- Build phishing-resistant authentication journeys using passkeys and strengths.
- Apply device, location, flow, role, and risk signals in policy decisions.
- Validate every control with sign-in evidence instead of assumptions.