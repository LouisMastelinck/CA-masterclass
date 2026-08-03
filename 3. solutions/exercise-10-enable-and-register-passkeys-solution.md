# Exercise 10 - Enable and register passkeys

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
6. Sign in as **Batman** (test user) and make sure the same Batman account is present in Microsoft Authenticator on the mobile device.
7. Keep [Security info](https://aka.ms/mysecurityinfo) available for verification, but use the Authenticator-led flow below for device-bound registration.

Choose the registration path you want to demonstrate:

### Option A - Create a device-bound passkey

Use one of these supported device-bound paths:

- **Microsoft Authenticator**:
	1. On Batman's phone, open **Microsoft Authenticator** and select the Batman work account.
	2. Start passkey setup from inside the app (label can vary, for example **Set up a passkey**).
	3. Complete any one-time handoff prompt if shown (for some tenants this includes a QR or browser confirmation step).
	4. In **Microsoft Authenticator**, complete device-bound passkey creation with biometric or device PIN.
	5. Return to **Security info** and confirm the method is registered.
- **This Windows device**:
	1. On Windows, when prompted where to save the passkey, choose the current device.
	2. Complete Windows Hello verification.
	3. The passkey is created in the local Windows Hello container and does not sync to other devices.
- **Security key**:
	1. Choose **Use another device** or **More options** if needed.
	2. Select **Security key**.
	3. Insert or connect the FIDO2 key and complete PIN or biometric verification.

### Option B - Create a synced passkey

1. Sign in as **Batman** and open [Security info](https://aka.ms/mysecurityinfo).
2. Select **Add sign-in method** > **Passkey** > **Add** > **Next** (choose the generic **Passkey** option, not **Passkey in Microsoft Authenticator**).

	![Synced passkey option in Add a sign-in method dialog](images/synced-passkey-option.png)
3. When asked where to save the passkey, choose the synced provider path (for example iCloud Keychain on iOS or Google Password Manager on Android).
4. Complete the provider verification prompt (biometric or device PIN) and approve passkey creation.
5. Return to **Security info** and confirm the passkey method appears.
6. Test sign-in from a second device that uses the same provider account to verify the passkey can roam.
7. Record the result as a **synced** passkey and note why it can be available across multiple user devices.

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


