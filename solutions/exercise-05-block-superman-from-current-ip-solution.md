# Exercise 5 – Block Superman only from the current WAN IP

## Solution

Create the solution like this:

1. Determine your current public IP address in a browser.
2. In Entra admin center, go to **Protection** > **Conditional Access** > **Named locations**.
3. Create a named location that contains your single public IP in CIDR format as `x.x.x.x/32`.
4. Create a new CA policy named `CA - Block Superman from Current IP`.
5. Under **Users**, include `superman`.
6. Under **Target resources**, select **All cloud apps**.
7. Under **Conditions** > **Locations**, include the named location you created.
8. Under **Access controls**, choose **Block access**.
9. Enable the policy.
10. Test sign-in as `superman` from the current network and confirm that access is blocked.
11. Record that `/32` is used to represent exactly one public IP address.
