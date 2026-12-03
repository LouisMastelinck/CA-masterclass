# Prepare the lab

Use a separate training tenant with synthetic data only.

## Accounts

Prepare `admin` yourself: it configures Entra and Exchange. Use Global Administrator for the consent portal exercises and Exchange Administrator with the required Exchange role assignments for RBAC setup.

The other named parts are played by accounts that `create-lab-population.ps1` creates:
- `ethan.reed` and `sara.jenkins`: users without admin roles and without licenses at the start. Learners license them through a group in exercise 2, which provisions their Exchange Online mailboxes. Neither has access to the other's mailbox.
- `hannah.brooks`: approves PIM requests and temporarily receives an AU role in exercise 10.
- `ivan.price`: starts without admin roles; used for AU and PIM exercises.
- `olivia.baker`: a user without admin roles, used for the restricted AU test.

Also prepare:
- Two consenting partner test addresses for the before-and-after guest invitations.
- Exercise 14 uses two Entra tenants. In the host, prepare admin and Hannah Brooks. In the partner tenant, prepare Sam with no existing guest in the host. Record the partner tenant ID and verified domain. Check that invitation rules, host inbound B2B, and partner outbound B2B permit Sam to reach My Access. Use separate browser profiles for each account. For part B, register MFA for Sam in the partner tenant, and check that admin can create Conditional Access policies in the host (P1 and Conditional Access Administrator or higher). Record the partner's inbound trust settings.

Keep backup admin accounts outside the exercises. Provide Entra ID P1 for AU administrators and role-assignable group features. Provide Entra ID P2 or ID Governance licensing for PIM participants, including eligible users and approvers as required. Admin needs Privileged Role Administrator or Global Administrator for the role and PIM setup. Register MFA for Ivan Price and Hannah Brooks before class. Sara must have no admin roles or role-assignable group memberships.

After exercise 2's licenses finish provisioning, each learner sends one test message to each mailbox and confirms both users can open their own mailbox before exercise 3 starts.

For exercise 14, confirm the host has entitlement management and access reviews, including applicable [guest governance licensing and billing](https://learn.microsoft.com/en-us/entra/id-governance/microsoft-entra-id-governance-licensing-for-guest-users). Use the lab Global Administrator for setup. Verify partner outbound B2B access and record existing host settings. Allow time for cross-tenant settings and package delivery to take effect.

Before exercise 14, in the isolated host open **ID Governance → Entitlement management → Control Configurations → Lifecycle of external users → View settings**. Record the current values. For this lab, clear the options that block guest sign-in or remove the guest after the last package assignment ends, then save. This keeps Sam able to sign in for the retry. Restore the recorded values after class. [Microsoft guest lifecycle settings](https://learn.microsoft.com/en-us/entra/id-governance/entitlement-management-external-users)

## Lab population

Run [create-lab-population.ps1](create-lab-population.ps1) with PowerShell 7 and Azure CLI, signed in as the lab admin (`az login --allow-no-subscriptions`). It creates 20 synthetic users with metadata (job title, department, office, usage location) and 10 security groups: seven department teams, IT Helpdesk nested inside IT Team, Department Managers, and an All Employees group that nests every department team. One user (Legal) stays outside all groups on purpose. The script is safe to re-run; it skips anything that already exists. Users keep the shared starting password all day; no reset is forced at first sign-in, so share it only with the class and rotate or delete the accounts afterwards.

At the end, the script prints four lines for the class chat: the signed-in account's email and display name, the UPN domain, and the tenant ID. Check that the email is the one used for registration and the name is your own; replace any placeholders. Never post the password.

Run the script before class: exercise 2 uses these users and groups.

Exercise 2 assigns licenses through groups. Keep one license with at least five free seats, for example Microsoft Entra ID P2, plus two free seats of a license that includes Exchange Online, for example Microsoft 365 E5, for Ethan and Sara. Group-based licensing itself needs Entra ID P1 for the receiving users. Mailbox provisioning after the exercise can take from minutes to a few hours; see the instructor notes for the fallback.

## Tools

Use separate browser profiles for admin, Ethan, Ivan, and Hannah, [Graph Explorer](https://developer.microsoft.com/en-us/graph/graph-explorer), and PowerShell 7.

For exercise 16 part B, the tenant needs Microsoft Entra ID Governance licences, for example a trial. Without them, the instructor demonstrates part B.

Install these modules before class:

```powershell
Install-Module ExchangeOnlineManagement -Scope CurrentUser
Install-Module Microsoft.Graph.Authentication -Scope CurrentUser
```

## Starting state

- Record the original settings. In this isolated training tenant, prepare exercise 1 so Ethan can register apps, create security and Microsoft 365 groups, and invite guests. Never prepare this baseline in a work or customer tenant. If a baseline action cannot be enabled, record its actual result and explain why.
- Confirm Ethan has no Application Developer role or mailbox delegation.
- For exercise 1, confirm Ethan can open Sara's profile in the training portal; her job title **Sales Representative** comes from the lab script. Use guest test addresses permitted by the tenant's domain settings.
- Do not preconfigure consent settings or pregrant Graph Explorer's delegated `Mail.Read`; learners set **User consent for applications** to **Do not allow user consent** and enable the admin consent request workflow during exercise 3. Record both original settings so they can be restored after class.
- Create a fresh app for each app exercise as instructed. Do not reuse a production app.
- In exercise 4 learners register a multitenant Profile Viewer and consent to a partner's copy in their own tenant. Register your own multitenant Profile Viewer before class and keep its consent link ready for anyone without a partner. No web server or client secret needed.
- Exercise 5 creates a different app, `Mail Reader`. Only this app receives the temporary broad **application** `Mail.Read` grant.
- Do not grant app-only mailbox permissions to Graph Explorer.
- Keep the AUs separate: `App Mailboxes` for app RBAC, `Finance Support` for admin scope, and `Executive Support` for restricted management. Keep all PIM users and groups outside Executive Support.

Save the tenant ID and domain. Keep the secret value private; do not put it in screenshots or files.
