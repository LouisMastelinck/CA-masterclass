# Exercise 13 - Time-based Conditional Access

## Solution

Work through the full lab like this:

1. Open **Microsoft Entra admin center**.
2. Go to **Protection** > **Conditional Access** > **Policies**.
3. Create a policy named `CA - Time Window - Superman`.
4. Include `superman`.
5. Under **Target resources**, select **Office 365** as the test app for this lab.
6. Under **Grant**, select **Block access**.
7. Enable the policy.

Note on grant control behavior:
- In this lab design, the policy uses **Block access** and you are testing an undocumented beta `time` payload.

Get the policy ID:

- Open the policy and copy the object ID if it is visible.
- Or query Graph for the policy by name.
- Hint: list policies first, then copy the `id` value from the matching policy:
  `GET https://graph.microsoft.com/beta/identity/conditionalAccess/policies`

Use this REST query to find the policy by display name:

```http
GET https://graph.microsoft.com/beta/identity/conditionalAccess/policies?$filter=displayName eq 'CA - Time Window - Superman'
```

Retrieve the JSON:

Use Graph Explorer (REST):

```http
GET https://graph.microsoft.com/beta/identity/conditionalAccess/policies/<policyId>
```

Graph documents that Conditional Access policies can be read and updated programmatically through the API.[cite:46][cite:47][cite:60][cite:68][cite:81]

Review the JSON and focus on these sections:
- `displayName`
- `state`
- `conditions`
- `grantControls`
- `sessionControls`

Review the policy you manually created, then update its `conditions` with the request below.

This structure is based on current observed Graph beta behavior and community testing, so treat it as lab guidance rather than a mature, fully documented portal feature.[cite:32][cite:35][cite:36]

Now update the policy:

```http
PATCH https://graph.microsoft.com/beta/identity/conditionalAccess/policies/<policyId>
Content-Type: application/json

{
  "conditions": {
    "times": {
      "includeAllTimes": false,
      "includeDays": {
        "daysOfWeek": [
          "monday",
          "tuesday",
          "wednesday",
          "thursday",
          "friday",
          "saturday",
          "sunday"
        ],
        "timeZone": "UTC",
        "startTime": "10:00:00",
        "endTime": "23:00:00",
        "allDay": false
      },
      "excludeDays": null,
      "includeRange": null,
      "excludeRange": null
    }
  }
}
```

Simple what-to-do:
- In Graph Explorer, run one `PATCH` to your own policy using the JSON provided in this lab.
- Before sending, only replace `<policyId>` with your own policy ID.
- Do not change `conditions.users` in this step; the users were already configured when you created the policy.
- Keep the `times` block from the example, but adjust day/time values if your test scenario needs different hours.
- This is undocumented beta behavior, so a successful request might still not produce reliable enforcement.

Microsoft Graph supports updating an existing Conditional Access policy through the API.[cite:46][cite:60][cite:68]

Validate the result:

1. Open the policy again in the portal.
2. Notice that the portal does not provide a clean editor for the time condition.[cite:32]
3. Retrieve the JSON again.
4. Confirm whether a `times` block is present in the returned JSON.
5. Sign in as `superman` to an Office 365 workload during the configured time window and record the result.
6. Test outside the configured time window, or temporarily change the hours during the lab.
7. Record whether behavior actually changes; accepted PATCH requests may not always produce enforcement changes in practice.
8. Review sign-in logs and confirm this policy and grant control were applied.


