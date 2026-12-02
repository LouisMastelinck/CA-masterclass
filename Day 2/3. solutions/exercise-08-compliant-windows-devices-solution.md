# Exercise 8 - Two ways to require compliant Windows devices

## Solution

Build both designs and compare outcomes:

Design A - direct compliant-device requirement

1. Create policy `CA - Windows - Require Compliant Device`.
2. Include the intended users and exclude break-glass.
3. Under **Target resources**, select **All resources (formerly All cloud apps)**.
4. Under **Conditions** > **Device platforms**, include **Windows**.
5. Under **Grant**, select **Grant access** + **Require device to be marked as compliant**.
6. Enable the policy.

Design B - equivalent control with different construction

7. Create policy `CA - Block Noncompliant Windows` with the same user scope.
8. Under **Target resources**, select **All resources (formerly All cloud apps)**.
9. Under **Conditions** > **Device platforms**, include **Windows**.
10. Under **Conditions** > **Filter for devices**, set **Configure** to **Yes**, **Devices matching the rule** to **Include filtered devices**, and use rule `device.isCompliant -ne True`.
11. Under **Grant**, select **Block access**.
12. Enable the policy.

Validate and compare:

13. Test sign-in from your lab device and trigger the policy.
14. Confirm the Conditional Access block message indicates device trust/compliance requirements were not met (commonly `AADSTS53003` with policy-enforced block details).
15. Review sign-in logs and confirm the policy result and applied controls.
16. Compare logs for both policy designs and record your conclusion.

Expected outcome:

- In a trial tenant where compliant-device testing is limited, students can still prove policy behavior from the block message and sign-in log evidence.
- Different Conditional Access constructions can enforce the same effective security control.


