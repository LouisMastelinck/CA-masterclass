# Simple instructions:
# 1. Open Azure portal -> Cloud Shell
# 2. If asked, choose PowerShell as the shell type
# 3. If prompted for storage, choose "No storage account required" 
# 4. Replace your tenant domain in $Domain below
# 5. Paste this script into Cloud Shell and run it

# Edit this value before pasting into Cloud Shell
$Domain = "xxxxxxxx.onmicrosoft.com" #<-- Replace with your domain name!!!!!!
$Password = "TECtraining!987"

az account show --output none 2>$null
if ($LASTEXITCODE -ne 0) {
    throw "Not signed in to Azure. Open Cloud Shell and sign in first."
}

$users = @(
    @{ DisplayName = "Break Glass Account"; UserPrincipalName = "breakglass@$Domain"; MailNickname = "breakglass" },
    @{ DisplayName = "Superman"; UserPrincipalName = "superman@$Domain"; MailNickname = "superman" },
    @{ DisplayName = "Batman"; UserPrincipalName = "batman@$Domain"; MailNickname = "batman" },
    @{ DisplayName = "Wonder Woman"; UserPrincipalName = "wonderwoman@$Domain"; MailNickname = "wonderwoman" },
    @{ DisplayName = "Spider-Man"; UserPrincipalName = "spiderman@$Domain"; MailNickname = "spiderman" }
)

foreach ($user in $users) {
    $existingUserId = az ad user show --id $user.UserPrincipalName --query id --output tsv 2>$null

    if ($LASTEXITCODE -eq 0 -and $existingUserId) {
        Write-Host "User already exists: $($user.UserPrincipalName)"
        continue
    }

    az ad user create `
        --display-name $user.DisplayName `
        --password $Password `
        --user-principal-name $user.UserPrincipalName `
        --force-change-password-next-sign-in false `
        --mail-nickname $user.MailNickname `
        --output none

    if ($LASTEXITCODE -ne 0) {
        throw "Failed to create user $($user.UserPrincipalName)"
    }

    Write-Host "Created user: $($user.UserPrincipalName)"
}

Write-Host "Done."
