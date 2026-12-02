# Exercise 14 Give a partner access, then close requests

Use two tenants. In the host, admin builds the package and Hannah reviews requests. In the partner tenant, Sam uses a separate browser profile. Start with no guest account for Sam in the host.

## Set up the partner

1. As **admin** in the host, open **Entra ID → External Identities → External collaboration settings → Collaboration restrictions**. Confirm the partner's verified domain can receive invitations. If the lab uses an allow list, include the partner's domain. Record any setting you change.
2. Open **External Identities → Cross-tenant access settings → Organizational settings → Add organization**. Enter the partner's tenant ID or verified domain. Check the returned organization, then **Add**. Open its **Inbound access** link. Record the existing partner settings.
3. On **B2B collaboration → Customize settings**, choose **External users and groups → Allow access → All partner users and groups**. Under **Applications**, allow all applications for this isolated lab partner. Select **Save**. Make these choices on the partner's row. The partner's outbound settings must also allow Sam to reach the host. [Configure B2B collaboration](https://learn.microsoft.com/en-us/entra/external-id/cross-tenant-access-settings-b2b-collaboration)
4. On the same **Inbound access → Trust settings** tab, inspect the MFA, compliant device, and hybrid joined device options. In the reference design the host accepts the partner's MFA and compliant device claims and leaves hybrid join trust off. Keep the lab's recorded trust choices unless both training tenants are set up to demonstrate claim trust. For automatic invitation redemption, the host must enable it inbound and the partner outbound. Otherwise Sam accepts the invitation when prompted.
5. Open **ID Governance → Entitlement management → Connected organizations → Add connected organization**. Name it **Training Partner**, choose **Configured**, then **Directory + domain → Add directory + domain**. Enter the partner's verified domain, confirm the directory, and select it. Continue past **Sponsors → Review + create → Create**. The package will use a named approver. [Connected organizations](https://learn.microsoft.com/en-us/entra/id-governance/entitlement-management-organization)

## Build the access package

6. Open **Entra ID → Groups → All groups → New group**. Choose **Security**, name it **Project Readers**, choose **Assigned**, and **Create** with no members or directory roles.
7. Under **ID Governance → Entitlement management → Catalogs → New catalog**, enter **Partner Projects**, add a description, set **Enabled** and **Enabled for external users** to **Yes**, then **Create**. Open the catalog → **Resources → Add resources → Groups and Teams**. Select **Project Readers**, then **Add**.
8. Open **Entitlement management → Access packages → New access package**. Name it **Partner Reader**, describe the project access, and select **Partner Projects**. Under **Resource roles → Groups and Teams**, select **Project Readers** and choose **Member**.
9. Under **Requests**, choose **For users not in your directory → Specific connected organizations → Add directories → Training Partner → Select**. Under **Who can request access**, select **Self**. Require a reason and one approval stage. Choose **Specific approvers → Hannah Brooks**.
10. Under **Lifecycle**, set expiry to **Number of days → 180**. Enable access reviews, select **Quarterly**, set the review window to **30 days**, and choose **Specific reviewers → Hannah Brooks**. Select **Review + create → Create**. Open **Partner Reader → Overview** and copy the **My Access portal link**. Save this exact URL for the retry. [Request policy settings](https://learn.microsoft.com/en-us/entra/id-governance/entitlement-management-access-package-request-policy) · [Access reviews](https://learn.microsoft.com/en-us/entra/id-governance/entitlement-management-access-reviews-create)

## Request access and prove it was delivered

1. **Sam:** Open the saved link in the partner browser profile. Sign in, choose **Request access**, give a reason, and select **Submit request**. In **My Access → Request history**, check for **Pending approval**.
2. **Hannah:** Open **My Access → Approvals → Pending**, select Sam's request for **Partner Reader**, then **Approve** and confirm.
3. **Admin:** Open **Partner Reader → Assignments** and wait for **Delivered**. Sam can complete any redemption prompt. Under **Entra ID → Groups → Project Readers → Members**, refresh and find Sam. Record the first request's time under **Partner Reader → Requests**.

## Remove access, then block another request

4. **Admin:** In **Partner Reader → Assignments**, select Sam, choose **Remove**, and confirm. Refresh until the assignment is gone. Check **Project Readers → Members** again. Sam should be absent. [Remove an assignment](https://learn.microsoft.com/en-us/entra/id-governance/entitlement-management-access-package-assignments)
5. **Sam:** While the policy still allows requests, reopen the original link. Verify you can sign in and open the request form. Close it without submitting. This checks that removing the assignment took away membership while leaving Sam able to ask again.
6. **Admin:** Open **Partner Reader → Policies**, select the partner policy, then **Edit → Requests → Who can request access**. Clear **Self** and save the policy. In the older layout, set **Enable new requests and assignments** to **No**. Reopen the policy and verify the change. Check that this package has no other policy allowing Sam to request it.
7. **Sam:** Start a fresh sign-in with the same partner account and paste the original link. Try to request again. Record what My Access shows: the package may be unavailable or submission may be disabled.
8. **Admin:** Refresh **Partner Reader → Requests** and check Sam's entries. The original successful request remains in history. Expect **no second self-service request**, no current assignment, and no group membership. If a second request reaches approval, check the saved policy and any other policy covering Sam.

If Sam cannot sign in at step 5 or 7, the request-policy test is inconclusive. Check Sam's guest account and the instructor's external-user lifecycle setup before repeating. Keep B2B and the package link unchanged during the test.

## Part B Where does Sam do MFA?

Sam's guest account from part A is still in the host, because the lab's guest lifecycle settings keep it. Use a **new private browser window** for every sign-in as Sam, so an earlier MFA session can't hide the result.

9. **Admin:** Open **Entra ID → Conditional Access → Policies → New policy**. Name it `Lab - MFA for partner guests`.
   - **Users → Include → Select users and groups → Guest or external users**. Tick **B2B collaboration guest users**, then under **Specify external Microsoft Entra organizations** select the partner tenant.
   - **Target resources → All resources**.
   - **Grant → Require multifactor authentication**.
   - Set **Enable policy** to **On** and select **Create**.
   The policy only covers guests from the lab partner, so it can't lock out the admin accounts.
10. **Admin:** Open **External Identities → Cross-tenant access settings → Organizational settings**, then the partner's **Inbound access → Trust settings**. Record the current values. Choose **Customize settings**, clear **Trust multifactor authentication from Microsoft Entra tenants**, then **Save**.
11. **Sam:** Open the host's My Access portal, `https://myaccess.microsoft.com/@<host domain>`, and sign in with the partner account. The **host** tenant asks Sam to register MFA methods, under the host's name and branding. **Cancel without registering.**
12. **Admin:** Open **Monitoring & health → Sign-in logs**, stay on **User sign-ins (interactive)**, and filter on Sam. Open the sign-in, then:
    - **Basic info:** the cross tenant access type is B2B collaboration, and the home and resource tenant IDs differ.
    - **Conditional Access:** `Lab - MFA for partner guests` applied, and the sign-in was interrupted or failed because MFA wasn't completed.
13. **Admin:** Back on the partner's **Trust settings**, tick **Trust multifactor authentication from Microsoft Entra tenants** and **Save**.
14. **Sam:** In a new private window, sign in to the same My Access link. Sam completes MFA in the **partner** tenant with the partner's own methods, or isn't prompted again if the home sign-in already included MFA. The host asks for nothing and My Access opens.
15. **Admin:** Open Sam's newest sign-in. **Conditional Access** shows the policy as satisfied. **Authentication Details** shows the MFA requirement met by a claim from Sam's home tenant, not by a method registered in the host. The wording can vary; check this during rehearsal.

| | MFA trust off | MFA trust on |
|---|---|---|
| Asked for MFA? | Yes | Yes, or already satisfied at home |
| Which tenant asked? | The host | The partner (Sam's home tenant) |
| Registered methods in the host? | Required, so Sam cancelled | Not needed |
| Sign-in log | Policy applied, MFA not completed | Policy satisfied by the home tenant's MFA claim |

**Answers**
1. **No.** The host's policy still requires MFA. Trust only changes *where* it happens. A Sam who signs in at home without MFA is challenged by the home tenant.
2. **Nothing.** Trust only says which claims count when a policy asks for MFA. With no policy, nobody asks.
3. Use an **authentication strength**, such as phishing-resistant MFA, instead of plain *Require multifactor authentication*. It works together with MFA trust and limits which home-tenant methods you accept.

**Reset part B.** Delete `Lab - MFA for partner guests`. Restore the recorded trust settings on the partner's row.

**Reset the lab.** Restore the original guest lifecycle and partner settings. Remove the lab package, catalog, group, connected organization, and lab-created guest when finished.

[Request a package](https://learn.microsoft.com/en-us/entra/id-governance/entitlement-management-request-access) · [Approve a request](https://learn.microsoft.com/en-us/entra/id-governance/entitlement-management-request-approve)
