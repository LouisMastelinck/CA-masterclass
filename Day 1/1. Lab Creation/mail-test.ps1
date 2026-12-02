# Local: from the course folder, . './1. Lab Creation/mail-test.ps1'
# Azure Cloud Shell: after uploading this file to $HOME, . "$HOME/mail-test.ps1"
# Requires PowerShell 7. Only use with the synthetic training mailboxes.
# Loading this file makes no network requests.

function Request-MailToken {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][guid]$TenantId,
        [Parameter(Mandatory)][guid]$ClientId
    )
    $secureValue = Read-Host 'Mail Reader secret VALUE' -AsSecureString
    $credential = [pscredential]::new('Mail Reader', $secureValue)
    $plainValue = $credential.GetNetworkCredential().Password
    try {
        $response = Invoke-RestMethod -Method Post `
            -Uri "https://login.microsoftonline.com/$TenantId/oauth2/v2.0/token" `
            -Body @{
                client_id = "$ClientId"
                client_secret = $plainValue
                grant_type = 'client_credentials'
                scope = 'https://graph.microsoft.com/.default'
            } -ErrorAction Stop
        if (-not $response.access_token) { throw 'No access token returned.' }
        return $response.access_token
    } finally {
        $plainValue = $null
        $credential = $null
        $secureValue.Dispose()
    }
}

function Test-MailboxAccess {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][string]$Token,
        [Parameter(Mandatory)][string]$Mailbox
    )
    $mailboxPath = [uri]::EscapeDataString($Mailbox)
    $uri = 'https://graph.microsoft.com/v1.0/users/{0}/messages?$top=1&$select=subject' -f $mailboxPath
    $response = Invoke-WebRequest -Method Get -Uri $uri `
        -Headers @{Authorization = "Bearer $Token"} -SkipHttpErrorCheck -ErrorAction Stop
    $status = [int]$response.StatusCode
    $result = switch ($status) {
        200 { 'Allowed' }
        403 { 'Denied' }
        401 { 'Token rejected; check authentication' }
        404 { 'Mailbox or resource not found; check setup' }
        default { 'Unexpected result; investigate' }
    }
    [pscustomobject]@{
        Mailbox = $Mailbox
        HttpStatus = $status
        Result = $result
    }
}
