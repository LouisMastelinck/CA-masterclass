# Run with: pwsh '.\1. Lab Creation\create-labusers.ps1'
# Requires PowerShell 7 and Azure CLI. Sign in first with: az login --allow-no-subscriptions
# In Azure Cloud Shell, select PowerShell; it is already signed in to Azure.
# Only run this in the isolated training tenant. Existing users are reused, not duplicated.

[CmdletBinding()]
param(
    # Verified domain for the user UPNs. Defaults to the tenant's default domain.
    [string]$Domain,

    # Initial password for every lab user. Prompted securely when omitted.
    [securestring]$InitialPassword
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Invoke-Az {
    param([Parameter(Mandatory)][string[]]$Arguments)
    # az writes warnings to stderr; keep those from becoming terminating errors.
    $previousEap = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        $output = az @Arguments 2>&1
    } finally {
        $ErrorActionPreference = $previousEap
    }
    if ($LASTEXITCODE -ne 0) {
        throw "az $($Arguments -join ' ') failed: $output"
    }
    return $output | Where-Object { $_ -isnot [System.Management.Automation.ErrorRecord] }
}

# --- Preconditions -----------------------------------------------------------

$account = az account show --only-show-errors 2>$null | ConvertFrom-Json
if (-not $account) {
    throw 'Not signed in. Run: az login --allow-no-subscriptions (use the lab admin account).'
}
Write-Host "Signed in to tenant $($account.tenantId) as $($account.user.name)"

if (-not $Domain) {
    $org = Invoke-Az @('rest', '--method', 'GET',
        '--url', 'https://graph.microsoft.com/v1.0/organization?$select=verifiedDomains') | ConvertFrom-Json
    $Domain = ($org.value[0].verifiedDomains | Where-Object isDefault).name
}
if (-not $Domain) {
    throw 'Could not determine the tenant default domain. Rerun with -Domain <verified-domain>.'
}
Write-Host "Using UPN domain: $Domain"

if (-not $InitialPassword) {
    $InitialPassword = Read-Host 'Initial password for all lab users' -AsSecureString
}
$plainPassword = [pscredential]::new('x', $InitialPassword).GetNetworkCredential().Password
if ($plainPassword.Length -lt 8) {
    throw 'Password too short. Use at least 8 characters that meet the tenant password policy.'
}

# --- Lab users ---------------------------------------------------------------

$users = @(
    @{ DisplayName = 'Break Glass Account'; Nickname = 'breakglass' }
    @{ DisplayName = 'Superman';            Nickname = 'superman' }
    @{ DisplayName = 'Batman';              Nickname = 'batman' }
    @{ DisplayName = 'Wonder Woman';        Nickname = 'wonderwoman' }
    @{ DisplayName = 'Spider-Man';          Nickname = 'spiderman' }
)

Write-Host "`nCreating users..." -ForegroundColor Cyan
foreach ($user in $users) {
    $upn = "$($user.Nickname)@$Domain"
    $existing = Invoke-Az @('ad', 'user', 'list', '--upn', $upn, '--query', '[0].id', '-o', 'tsv')
    if ($existing) {
        Write-Host "  exists: $upn"
        continue
    }

    $body = @{
        accountEnabled    = $true
        displayName       = $user.DisplayName
        userPrincipalName = $upn
        mailNickname      = $user.Nickname
        passwordProfile   = @{
            password                      = $plainPassword
            forceChangePasswordNextSignIn = $false
        }
    }

    $tempFile = New-TemporaryFile
    try {
        $body | ConvertTo-Json -Depth 4 | Set-Content -Path $tempFile -Encoding utf8NoBOM
        Invoke-Az @('rest', '--method', 'POST',
            '--url', 'https://graph.microsoft.com/v1.0/users',
            '--headers', 'Content-Type=application/json',
            '--body', "@$tempFile") | ConvertFrom-Json | Out-Null
        Write-Host "  created: $upn"
    } finally {
        Remove-Item $tempFile -ErrorAction SilentlyContinue
    }
}

$plainPassword = $null
Write-Host "`nDone. Created or verified $($users.Count) lab users." -ForegroundColor Green
