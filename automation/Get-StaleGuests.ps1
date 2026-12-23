<#
.SYNOPSIS
  Reports guest accounts with no successful sign-in in the last N days.
#>
param([int]$Days = 90)

Connect-MgGraph -TenantId "himlenab.onmicrosoft.com" -Scopes "User.Read.All","AuditLog.Read.All" -NoWelcome -ErrorAction Stop

$cutoff = (Get-Date).ToUniversalTime().AddDays(-$Days)
$guests = Get-MgUser -All -Filter "userType eq 'Guest'" -Property DisplayName,UserPrincipalName,CreatedDateTime,AccountEnabled,ExternalUserState,SignInActivity -ErrorAction Stop

$report = @(foreach ($g in $guests) {
    $last = $g.SignInActivity.LastSuccessfulSignInDateTime
    $since = if ($last) { $last } else { $g.CreatedDateTime }
    if ($since -lt $cutoff) {
        [pscustomobject]@{
            Name       = $g.DisplayName
            Account    = $g.UserPrincipalName
            Created    = $g.CreatedDateTime
            LastSignIn = $last
            Invitation = $g.ExternalUserState
            Enabled    = $g.AccountEnabled
        }
    }
})

Write-Host "$($report.Count) stale guest(s) of $(@($guests).Count), threshold $Days days"
if ($report.Count) {
    $report | Format-Table Name,Created,LastSignIn,Invitation,Enabled
    $report | Export-Csv "E:\Work\StaleGuests.csv" -NoTypeInformation
}
