# Exercise 8 – Enable and register passkeys

## Solution

Complete the passkey enablement and registration flow like this:

Microsoft Learn uses the term **synced passkey** rather than **software-bound passkey**. In this lab, treat those as the same idea: a passkey saved in a passkey provider and available across the user's devices.

1. Go to **Protection** > **Authentication methods** > **Policies** > **Passkey (FIDO2)**.
2. If your tenant has **passkey profiles**, open **Configure** and confirm **Allow self-service set up** is **Yes**.
3. Make sure the profile assigned to your test user allows the passkey type you want to test:
	 - **Device-bound** if you want a passkey that stays on one device.
	 - **Synced** if you want a passkey stored in a passkey provider such as iCloud Keychain or Google Password Manager.
4. Review attestation settings before testing:
	 - **Synced passkeys do not support attestation**.
	 - **Passkeys in Microsoft Authenticator are device-bound**.
	 - If you want to test a **Windows-local device-bound passkey**, attestation must not be enforced for that profile.
5. On a supported device, confirm the platform is ready:
	 - For **synced passkeys**, make sure a passkey provider is configured.
	 - For **Authenticator passkeys**, make sure Microsoft Authenticator is installed and updated.
	 - For **Windows-local passkeys**, make sure Windows Hello is available.
6. Open [Security info](https://aka.ms/mysecurityinfo) as the test user.
7. Select **Add sign-in method** > **Passkey** > **Add** > **Next**.

Choose the registration path you want to demonstrate:

### Option A - Create a device-bound passkey

Use one of these supported device-bound paths:

- **Microsoft Authenticator**:
	1. Start registration from a browser, then choose the Authenticator path if offered.
	2. Complete the handoff to Microsoft Authenticator on the mobile device.
	3. Approve the registration with device biometric or PIN.
	4. Finish and return to **Security info**.
- **This Windows device**:
	1. On Windows, when prompted where to save the passkey, choose the current device.
	2. Complete Windows Hello verification.
	3. The passkey is created in the local Windows Hello container and does not sync to other devices.
- **Security key**:
	1. Choose **Use another device** or **More options** if needed.
	2. Select **Security key**.
	3. Insert or connect the FIDO2 key and complete PIN or biometric verification.

### Option B - Create a synced passkey

1. Make sure the assigned passkey profile allows **Synced** passkeys and does not require attestation.
2. On iOS, save the passkey to **Passwords/iCloud Keychain**. On Android, save it to the configured passkey provider such as **Google Password Manager**.
3. Complete provider verification and return to **Security info**.
4. Record that this passkey can be available on other devices that use the same passkey provider account.

Validate behavior:

8. Confirm a passkey entry is present in **Security info**.
9. If possible, inspect the registered method details and record whether the result is **device-bound** or **synced**.
10. Perform a sign-in using the new passkey and confirm it succeeds.
11. Record the difference:
		- **Device-bound** passkeys stay on one device or authenticator.
		- **Synced** passkeys are stored with a passkey provider and can roam to the user's other devices.
12. Record why passkeys are stronger than SMS: they are phishing-resistant and use cryptographic challenge-response instead of replayable OTP codes.

Expected outcome:

- The user can explain which policy setting allows **device-bound** versus **synced** passkeys.
- The user can intentionally register the passkey type they want to test instead of relying on whichever default prompt appears.
- The user understands that **Microsoft Authenticator** and **security keys** create device-bound passkeys, while **iCloud Keychain** and **Google Password Manager** create synced passkeys.
