<#
.SYNOPSIS
    Create Himlen AB security groups (1 assigned + 3 dynamic) in Microsoft Entra ID.
.NOTES
    Lab use only. Run from PowerShell on your own machine.
#>

$TenantId = 1c42228f-1c5e-49c7-a95f-162998780836 # same Tenant ID as before

Connect-MgGraph -TenantId $TenantId -Scopes "Group.ReadWrite.All","User.Read.All","Directory.Read.All"
$domain = (Get-MgDomain -All | Where-Object { $_.IsInitial }).Id

# ---------- Assigned group: IT-Admins ----------
$itAdmins = Get-MgGroup -Filter "displayName eq 'IT-Admins'" -ErrorAction SilentlyContinue
if ($itAdmins) {
    Write-Host "SKIP (exists): IT-Admins" -ForegroundColor Yellow
} else {
    $itAdmins = New-MgGroup -DisplayName "IT-Admins" -Description "IT administrators (assigned membership)" `
                    -MailEnabled:$false -MailNickname "IT-Admins" -SecurityEnabled
    Write-Host "CREATED assigned group: IT-Admins" -ForegroundColor Green
    foreach ($prefix in "anna.lindqvist","erik.johansson","johan.berg") {
        $u = Get-MgUser -Filter "userPrincipalName eq '$prefix@$domain'" -ErrorAction SilentlyContinue
        if ($u) {
            New-MgGroupMemberByRef -GroupId $itAdmins.Id `
                -BodyParameter @{ "@odata.id" = "https://graph.microsoft.com/v1.0/directoryObjects/$($u.Id)" }
            Write-Host "    + added $($u.DisplayName)" -ForegroundColor DarkGreen
        }
    }
}

# ---------- Dynamic groups ----------
$dynamic = @(
    @{ Name = "Finance-Dept"; Rule = '(user.department -eq "Finance")' }
    @{ Name = "Store-Staff";  Rule = '(user.department -eq "Store")' }
    @{ Name = "Contractors";  Rule = '(user.department -eq "Contractors")' }
)
foreach ($d in $dynamic) {
    $g = Get-MgGroup -Filter "displayName eq '$($d.Name)'" -ErrorAction SilentlyContinue
    if ($g) { Write-Host "SKIP (exists): $($d.Name)" -ForegroundColor Yellow; continue }
    New-MgGroup -DisplayName $d.Name -Description "Dynamic membership: $($d.Rule)" `
        -MailEnabled:$false -MailNickname $d.Name -SecurityEnabled `
        -GroupTypes "DynamicMembership" `
        -MembershipRule $d.Rule -MembershipRuleProcessingState "On" | Out-Null
    Write-Host "CREATED dynamic group: $($d.Name)  [$($d.Rule)]" -ForegroundColor Green
}

Write-Host "`nDone. Dynamic groups take a few minutes to populate - verify in Entra admin center > Groups." -ForegroundColor Cyan