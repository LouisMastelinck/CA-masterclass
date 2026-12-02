# Run with: pwsh '.\1. Lab Creation\create-lab-population.ps1'
# Requires PowerShell 7 and Azure CLI. Sign in first with: az login --allow-no-subscriptions
# Only run this in the isolated training tenant. It creates 20 synthetic users and
# 10 security groups with metadata, department memberships, and nested groups.
# The script is idempotent: existing users and groups are reused, not duplicated.

[CmdletBinding()]
param(
    # Verified domain for the user UPNs. Defaults to the tenant's default domain.
    [string]$Domain,

    # Initial password for every lab user. Prompted securely when omitted.
    # Users keep this password; no reset is forced at first sign-in.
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
Write-Host "Using UPN domain: $Domain"

if (-not $InitialPassword) {
    $InitialPassword = Read-Host 'Initial password for all lab users' -AsSecureString
}
$plainPassword = [pscredential]::new('x', $InitialPassword).GetNetworkCredential().Password
if ($plainPassword.Length -lt 8) {
    throw 'Password too short. Use at least 8 characters that meet the tenant password policy.'
}

# --- Lab population ----------------------------------------------------------

$company = 'Contoso Training'

$users = @(
    @{ Given = 'Fiona';  Surname = 'Carter';   Title = 'Finance Manager';       Dept = 'Finance';     Office = 'Chicago HQ 2.01';  City = 'Chicago';  State = 'IL'; EmployeeId = 'EMP001' }
    @{ Given = 'Frank';  Surname = 'Mitchell'; Title = 'Accountant';            Dept = 'Finance';     Office = 'Chicago HQ 2.02';  City = 'Chicago';  State = 'IL'; EmployeeId = 'EMP002' }
    @{ Given = 'Freya';  Surname = 'Bennett';  Title = 'Financial Analyst';     Dept = 'Finance';     Office = 'Chicago HQ 2.03';  City = 'Chicago';  State = 'IL'; EmployeeId = 'EMP003' }
    @{ Given = 'Hannah'; Surname = 'Brooks';   Title = 'HR Manager';            Dept = 'HR';          Office = 'Chicago HQ 1.10';  City = 'Chicago';  State = 'IL'; EmployeeId = 'EMP004' }
    @{ Given = 'Hugo';   Surname = 'Ramirez';  Title = 'Recruiter';             Dept = 'HR';          Office = 'Chicago HQ 1.11';  City = 'Chicago';  State = 'IL'; EmployeeId = 'EMP005' }
    @{ Given = 'Ian';    Surname = 'Thompson'; Title = 'IT Manager';            Dept = 'IT';          Office = 'Austin 3.01';      City = 'Austin';   State = 'TX'; EmployeeId = 'EMP006' }
    @{ Given = 'Isabel'; Surname = 'Garcia';   Title = 'System Administrator';  Dept = 'IT';          Office = 'Austin 3.02';      City = 'Austin';   State = 'TX'; EmployeeId = 'EMP007' }
    @{ Given = 'Ivan';   Surname = 'Price';    Title = 'Helpdesk Agent';        Dept = 'IT';          Office = 'Austin 3.03';      City = 'Austin';   State = 'TX'; EmployeeId = 'EMP008' }
    @{ Given = 'Irene';  Surname = 'Walker';   Title = 'Helpdesk Agent';        Dept = 'IT';          Office = 'Austin 3.04';      City = 'Austin';   State = 'TX'; EmployeeId = 'EMP009' }
    @{ Given = 'Sophia'; Surname = 'Turner';   Title = 'Sales Manager';         Dept = 'Sales';       Office = 'New York 1.01';    City = 'New York'; State = 'NY'; EmployeeId = 'EMP010' }
    @{ Given = 'Steve';  Surname = 'Collins';  Title = 'Account Executive';     Dept = 'Sales';       Office = 'New York 1.02';    City = 'New York'; State = 'NY'; EmployeeId = 'EMP011' }
    @{ Given = 'Sara';   Surname = 'Jenkins';  Title = 'Sales Representative';  Dept = 'Sales';       Office = 'New York 1.03';    City = 'New York'; State = 'NY'; EmployeeId = 'EMP012' }
    @{ Given = 'Mila';   Surname = 'Foster';   Title = 'Marketing Manager';     Dept = 'Marketing';   Office = 'New York 2.01';    City = 'New York'; State = 'NY'; EmployeeId = 'EMP013' }
    @{ Given = 'Matt';   Surname = 'Sullivan'; Title = 'Content Specialist';    Dept = 'Marketing';   Office = 'New York 2.02';    City = 'New York'; State = 'NY'; EmployeeId = 'EMP014' }
    @{ Given = 'Ellen';  Surname = 'Parker';   Title = 'Engineering Manager';   Dept = 'Engineering'; Office = 'Chicago HQ 4.01';  City = 'Chicago';  State = 'IL'; EmployeeId = 'EMP015' }
    @{ Given = 'Ethan';  Surname = 'Reed';     Title = 'Software Engineer';     Dept = 'Engineering'; Office = 'Chicago HQ 4.02';  City = 'Chicago';  State = 'IL'; EmployeeId = 'EMP016' }
    @{ Given = 'Ella';   Surname = 'Morgan';   Title = 'Software Engineer';     Dept = 'Engineering'; Office = 'Chicago HQ 4.03';  City = 'Chicago';  State = 'IL'; EmployeeId = 'EMP017' }
    @{ Given = 'Otto';   Surname = 'Hayes';    Title = 'Operations Manager';    Dept = 'Operations';  Office = 'Austin 2.01';      City = 'Austin';   State = 'TX'; EmployeeId = 'EMP018' }
    @{ Given = 'Olivia'; Surname = 'Baker';    Title = 'Logistics Coordinator'; Dept = 'Operations';  Office = 'Austin 2.02';      City = 'Austin';   State = 'TX'; EmployeeId = 'EMP019' }
    @{ Given = 'Larry';  Surname = 'Dawson';   Title = 'Legal Counsel';         Dept = 'Legal';       Office = 'New York 5.01';    City = 'New York'; State = 'NY'; EmployeeId = 'EMP020' }
)

# Display name -> definition. UserMembers lists UPN prefixes; GroupMembers nests groups.
$groups = [ordered]@{
    'Finance Team'     = @{ Nickname = 'sg-finance';       Description = 'All Finance department staff' }
    'HR Team'          = @{ Nickname = 'sg-hr';            Description = 'All HR department staff' }
    'IT Team'          = @{ Nickname = 'sg-it';            Description = 'All IT department staff' }
    'Sales Team'       = @{ Nickname = 'sg-sales';         Description = 'All Sales department staff' }
    'Marketing Team'   = @{ Nickname = 'sg-marketing';     Description = 'All Marketing department staff' }
    'Engineering Team' = @{ Nickname = 'sg-engineering';   Description = 'All Engineering department staff' }
    'Operations Team'  = @{ Nickname = 'sg-operations';    Description = 'All Operations department staff' }
    'IT Helpdesk'      = @{ Nickname = 'sg-helpdesk';      Description = 'Helpdesk agents; nested inside IT Team' }
    'Department Managers' = @{ Nickname = 'sg-managers';   Description = 'All department managers' }
    'All Employees'    = @{ Nickname = 'sg-all-employees'; Description = 'Umbrella group containing every department team' }
}

# Department -> department group
$departmentGroup = @{
    Finance = 'Finance Team'; HR = 'HR Team'; IT = 'IT Team'; Sales = 'Sales Team'
    Marketing = 'Marketing Team'; Engineering = 'Engineering Team'; Operations = 'Operations Team'
    # Legal intentionally has no group, so at least one user stays ungrouped.
}

$managerTitles = $users | Where-Object { $_.Title -like '*Manager' } | ForEach-Object { $_.EmployeeId }
$helpdeskIds   = $users | Where-Object { $_.Title -eq 'Helpdesk Agent' } | ForEach-Object { $_.EmployeeId }

# Group nesting: child group -> parent group
$nestedGroups = @(
    @{ Child = 'IT Helpdesk';      Parent = 'IT Team' }
    @{ Child = 'Finance Team';     Parent = 'All Employees' }
    @{ Child = 'HR Team';          Parent = 'All Employees' }
    @{ Child = 'IT Team';          Parent = 'All Employees' }
    @{ Child = 'Sales Team';       Parent = 'All Employees' }
    @{ Child = 'Marketing Team';   Parent = 'All Employees' }
    @{ Child = 'Engineering Team'; Parent = 'All Employees' }
    @{ Child = 'Operations Team';  Parent = 'All Employees' }
)

# --- Create users ------------------------------------------------------------

Write-Host "`nCreating users..." -ForegroundColor Cyan
$userIds = @{}   # EmployeeId -> object id

foreach ($u in $users) {
    $nickname = ('{0}.{1}' -f $u.Given, $u.Surname).ToLowerInvariant() -replace '[^a-z0-9.]', ''
    $upn = "$nickname@$Domain"

    $existing = Invoke-Az @('ad', 'user', 'list', '--upn', $upn, '--query', '[0].id', '-o', 'tsv')
    if ($existing) {
        Write-Host "  exists: $upn"
        $userIds[$u.EmployeeId] = "$existing".Trim()
        continue
    }

    $body = @{
        accountEnabled    = $true
        displayName       = '{0} {1}' -f $u.Given, $u.Surname
        givenName         = $u.Given
        surname           = $u.Surname
        userPrincipalName = $upn
        mailNickname      = $nickname
        jobTitle          = $u.Title
        department        = $u.Dept
        companyName       = $company
        officeLocation    = $u.Office
        city              = $u.City
        state             = $u.State
        country           = 'United States'
        usageLocation     = 'US'
        employeeId        = $u.EmployeeId
        passwordProfile   = @{
            password                      = $plainPassword
            forceChangePasswordNextSignIn = $false
        }
    }

    $tempFile = New-TemporaryFile
    try {
        $body | ConvertTo-Json -Depth 4 | Set-Content -Path $tempFile -Encoding utf8NoBOM
        $created = Invoke-Az @('rest', '--method', 'POST',
            '--url', 'https://graph.microsoft.com/v1.0/users',
            '--headers', 'Content-Type=application/json',
            '--body', "@$tempFile") | ConvertFrom-Json
        $userIds[$u.EmployeeId] = $created.id
        Write-Host "  created: $upn ($($u.Title), $($u.Dept))"
    } finally {
        Remove-Item $tempFile -ErrorAction SilentlyContinue
    }
}

# --- Create groups -----------------------------------------------------------

Write-Host "`nCreating groups..." -ForegroundColor Cyan
$groupIds = @{}  # Display name -> object id

foreach ($name in $groups.Keys) {
    $g = $groups[$name]
    $existing = Invoke-Az @('ad', 'group', 'list', '--display-name', $name, '--query', '[0].id', '-o', 'tsv')
    if ($existing) {
        Write-Host "  exists: $name"
        $groupIds[$name] = "$existing".Trim()
        continue
    }

    $created = Invoke-Az @('ad', 'group', 'create',
        '--display-name', $name,
        '--mail-nickname', $g.Nickname,
        '--description', $g.Description) | ConvertFrom-Json
    $groupIds[$name] = $created.id
    Write-Host "  created: $name"
}

# --- Memberships -------------------------------------------------------------

function Add-LabGroupMember {
    param(
        [Parameter(Mandatory)][string]$GroupId,
        [Parameter(Mandatory)][string]$MemberId,
        [Parameter(Mandatory)][string]$Label
    )
    $isMember = Invoke-Az @('ad', 'group', 'member', 'check',
        '--group', $GroupId, '--member-id', $MemberId, '--query', 'value', '-o', 'tsv')
    if ("$isMember".Trim() -eq 'true') {
        Write-Host "  already member: $Label"
        return
    }
    Invoke-Az @('ad', 'group', 'member', 'add', '--group', $GroupId, '--member-id', $MemberId) | Out-Null
    Write-Host "  added: $Label"
}

Write-Host "`nAdding users to department groups..." -ForegroundColor Cyan
foreach ($u in $users) {
    if (-not $departmentGroup.ContainsKey($u.Dept)) {
        Write-Host "  skipped (no department group): $($u.Given) $($u.Surname)"
        continue
    }
    $groupName = $departmentGroup[$u.Dept]
    Add-LabGroupMember -GroupId $groupIds[$groupName] -MemberId $userIds[$u.EmployeeId] `
        -Label "$($u.Given) $($u.Surname) -> $groupName"
}

Write-Host "`nAdding managers and helpdesk agents..." -ForegroundColor Cyan
foreach ($id in $managerTitles) {
    $u = $users | Where-Object { $_.EmployeeId -eq $id }
    Add-LabGroupMember -GroupId $groupIds['Department Managers'] -MemberId $userIds[$id] `
        -Label "$($u.Given) $($u.Surname) -> Department Managers"
}
foreach ($id in $helpdeskIds) {
    $u = $users | Where-Object { $_.EmployeeId -eq $id }
    Add-LabGroupMember -GroupId $groupIds['IT Helpdesk'] -MemberId $userIds[$id] `
        -Label "$($u.Given) $($u.Surname) -> IT Helpdesk"
}

Write-Host "`nNesting groups..." -ForegroundColor Cyan
foreach ($n in $nestedGroups) {
    Add-LabGroupMember -GroupId $groupIds[$n.Parent] -MemberId $groupIds[$n.Child] `
        -Label "$($n.Child) -> $($n.Parent)"
}

$plainPassword = $null

Write-Host "`nDone. Created or verified $($users.Count) users and $($groups.Count) groups." -ForegroundColor Green
Write-Host 'Nested: IT Helpdesk inside IT Team; all department teams inside All Employees.'
Write-Host 'Larry Dawson (Legal) is intentionally in no group.'

$contactEmail = '<your registration email>'
$participantName = '<your first and last name>'
try {
    $profile = Invoke-Az @('rest', '--method', 'GET',
        '--url', 'https://graph.microsoft.com/v1.0/me?$select=displayName,mail') | ConvertFrom-Json
    if ($profile.mail) { $contactEmail = $profile.mail }
    if ($profile.displayName) { $participantName = $profile.displayName }
} catch {
    Write-Warning "Could not read the signed-in user's profile: $_"
}

Write-Host "`nPost these four lines in the chat:"
Write-Host 'Check that the email is the one you registered with and the name is yours; replace any placeholders.'
Write-Host $contactEmail
Write-Host $participantName
Write-Host $Domain
Write-Host $account.tenantId
Write-Host 'Never post the password.'
