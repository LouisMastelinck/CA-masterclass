# Exercise 11 – Time-based Conditional Access

## Solution

Work through the full lab like this:

1. Open **Microsoft Entra admin center**.
2. Go to **Protection** > **Conditional Access** > **Policies**.
3. Create a policy named `CA - Time Window - Superman`.
4. Include `superman`.
5. Target one test application.
6. Leave the policy disabled or in report-only mode for now.

Get the policy ID:

- Open the policy and copy the object ID if it is visible.
- Or query Graph for the policy by name.

Example REST query:

```http
GET https://graph.microsoft.com/beta/identity/conditionalAccess/policies?$filter=displayName eq 'CA - Time Window - Superman'
```

Graph supports retrieving Conditional Access policies and their properties through the API.[cite:46][cite:68][cite:82]

Retrieve the JSON:

Option A – PowerShell

```powershell
Connect-MgGraph -Scopes "Policy.Read.All","Policy.ReadWrite.ConditionalAccess"
Select-MgProfile beta
Get-MgBetaIdentityConditionalAccessPolicy -ConditionalAccessPolicyId <policyId> | ConvertTo-Json -Depth 15
```

Option B – REST

```http
GET https://graph.microsoft.com/beta/identity/conditionalAccess/policies/<policyId>
```

Graph documents that Conditional Access policies can be read and updated programmatically, and Graph PowerShell exposes cmdlets for retrieving and updating them.[cite:46][cite:47][cite:60][cite:68][cite:81]

Review the JSON and focus on these sections:
- `displayName`
- `state`
- `conditions`
- `grantControls`
- `sessionControls`

The part you need to edit is **`conditions`**.[cite:46]

Add this snippet inside the `conditions` block:

```json
"time": {
  "includeTimes": [
    {
      "days": ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"],
      "startTime": "08:00",
      "endTime": "18:00",
      "timeZone": "Romance Standard Time"
    }
  ],
  "excludeTimes": []
}
```

Your edited policy should look similar to this simplified example:

```json
{
  "displayName": "CA - Time Window - Superman",
  "state": "enabled",
  "conditions": {
    "users": {
      "includeUsers": ["<superman-object-id>"]
    },
    "applications": {
      "includeApplications": ["<app-id>"]
    },
    "time": {
      "includeTimes": [
        {
          "days": ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"],
          "startTime": "08:00",
          "endTime": "18:00",
          "timeZone": "Romance Standard Time"
        }
      ],
      "excludeTimes": []
    }
  },
  "grantControls": {
    "operator": "OR",
    "builtInControls": ["block"]
  }
}
```

This structure is based on current observed Graph beta behavior and community testing, so treat it as lab guidance rather than a mature, fully documented portal feature.[cite:32][cite:35][cite:36]

Update the policy:

Option A – PowerShell

```powershell
$policy = Get-MgBetaIdentityConditionalAccessPolicy -ConditionalAccessPolicyId <policyId>
$policy.conditions.time = @{
    includeTimes = @(
        @{
            days = @("Monday","Tuesday","Wednesday","Thursday","Friday")
            startTime = "08:00"
            endTime = "18:00"
            timeZone = "Romance Standard Time"
        }
    )
    excludeTimes = @()
}

Update-MgBetaIdentityConditionalAccessPolicy -ConditionalAccessPolicyId <policyId> -BodyParameter $policy
```

Option B – REST

```http
PATCH https://graph.microsoft.com/beta/identity/conditionalAccess/policies/<policyId>
Content-Type: application/json

{
  "conditions": {
    "time": {
      "includeTimes": [
        {
          "days": ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"],
          "startTime": "08:00",
          "endTime": "18:00",
          "timeZone": "Romance Standard Time"
        }
      ],
      "excludeTimes": []
    }
  }
}
```

Microsoft Graph supports updating an existing Conditional Access policy through the API and through Graph PowerShell update cmdlets.[cite:46][cite:60][cite:68]

Validate the result:

1. Open the policy again in the portal.
2. Notice that the portal does not provide a clean editor for the time condition.[cite:32]
3. Retrieve the JSON again.
4. Confirm that the `time` block now exists.
5. Sign in as `superman` during the allowed time window and record the result.
6. Test outside the allowed time window, or temporarily change the hours during the lab.
7. Confirm that the result changes based on the configured time condition.[cite:32]
8. Review the sign-in logs.
