# Exercise 6 - Custom authentication strength

## Assignment

Create a custom authentication strength that allows only selected phishing-resistant and bootstrap methods.

Your task is to:
- Go to **Protection** > **Conditional Access** > **Authentication strengths**.
- Create a new custom authentication strength named `CustomAuthStrength-Admins`.
- Allow only these methods:
  - **Windows Hello for Business**
  - **Temporary Access Pass (one-time use)**
  - **Temporary Access Pass (multi-use)**
  - **Passkey (FIDO2)**
- Save the authentication strength.
- Use `wonderwoman` as the test account for any validation in this exercise.

When you finish:
- Confirm the custom strength is available to select in Conditional Access grant controls.
- Explain what happens if you enforce an authentication method that the user has not registered yet.


