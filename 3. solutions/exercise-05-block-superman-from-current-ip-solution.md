# Exercise 5 - Block Superman only from the current WAN IP

## Solution

Create and validate the location-based block like this:

1. Determine your current public WAN IP address (for example from a trusted "what is my IP" service).
	Tip: tools like "WhatIsMyIP" can quickly show the public IP you should add to the named location.
2. Go to **Protection** > **Conditional Access** > **Named locations**.
3. Create a named location `Current-WAN-IP` with your address in CIDR format `x.x.x.x/32`.
4. Go to **Policies** and create `CA - Block Superman from Current IP`.
5. Under **Users**, include `superman` (exclude break-glass if needed by your lab standard).
6. Under **Target resources**, select **All resources (formerly All cloud apps)**.
7. Under **Conditions** > **Locations**, include `Current-WAN-IP`.
8. Under **Grant**, select **Block access**.
9. Enable the policy.

Validate behavior:

10. Attempt sign-in as `superman` from the current network and confirm access is blocked.
11. If available, test from a different network and confirm the location condition behavior changes as expected.
12. Record why `/32` matters: it targets one exact public IP.

