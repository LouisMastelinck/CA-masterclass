# Exercise 6 – Two ways to require compliant Windows devices

## Solution

Build both designs and compare them:

1. Create the first policy named `CA - Windows - Require Compliant Device`.
2. Include the intended users.
3. Target **All cloud apps** or your selected app set.
4. Under **Conditions** > **Device platforms**, include **Windows**.
5. Under **Grant**, select **Grant access** and **Require device to be marked as compliant**.
6. Enable the policy.

Create a second design:

1. Create a second policy named `CA - Block Noncompliant Windows`.
2. Include the same users.
3. Target the same cloud apps.
4. Under **Conditions** > **Device platforms**, include **Windows**.
5. Build the logic so that noncompliant Windows devices cannot satisfy the grant requirements.
6. Enable the policy.
7. Test both designs and confirm that only compliant Windows devices succeed.
8. Document your conclusion: different CA constructions can still produce the same effective control outcome.
