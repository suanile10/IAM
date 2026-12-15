<#
.SYNOPSIS
    Export all Microsoft Entra Conditional Access policies to JSON + a readable Markdown summary.
.DESCRIPTION
    Connects to Microsoft Graph (read-only), pulls every CA policy, writes the full definitions
    to ca-policies.json, and builds a human-readable table in ca-policies-summary.md.
    An audit / documentation tool — "policy as code."
.NOTES
    Lab use only. Author: Sunil Lama Tamang.
#>

$TenantId = 1c42228f-1c5e-49c7-a95f-162998780836

$OutDir   = "D:\Work\IAM\authentication\conditional-access\exports"

Connect-MgGraph -TenantId $TenantId -Scopes "Policy.Read.All"
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$policies = Get-MgIdentityConditionalAccessPolicy -All

# 1) Full JSON export (the machine-readable artifact)
$policies | ConvertTo-Json -Depth 20 | Out-File "$OutDir\ca-policies.json" -Encoding utf8
Write-Host "Exported $($policies.Count) policies to ca-policies.json" -ForegroundColor Green

# 2) Readable Markdown summary
$md  = @()
$md += "# Conditional Access - Policy Report"
$md += ""
$md += "_Generated $(Get-Date -Format 'yyyy-MM-dd') from the live tenant via Microsoft Graph._"
$md += ""
$md += "| Policy | State | Include | Exclude | Grant |"
$md += "|---|---|---|---|---|"
foreach ($p in ($policies | Sort-Object DisplayName)) {
    $inc = (@($p.Conditions.Users.IncludeUsers) + @($p.Conditions.Users.IncludeRoles) + @($p.Conditions.Users.IncludeGroups) | Where-Object { $_ }) -join ", "
    $exc = (@($p.Conditions.Users.ExcludeUsers) + @($p.Conditions.Users.ExcludeRoles) + @($p.Conditions.Users.ExcludeGroups) | Where-Object { $_ }) -join ", "
    $grant = (@($p.GrantControls.BuiltInControls) | Where-Object { $_ }) -join ", "
    if ($p.GrantControls.AuthenticationStrength) { $grant += " + strength: $($p.GrantControls.AuthenticationStrength.DisplayName)" }
    $md += "| $($p.DisplayName) | $($p.State) | $inc | $exc | $grant |"
}
($md -join "`r`n") | Out-File "$OutDir\ca-policies-summary.md" -Encoding utf8
Write-Host "Wrote ca-policies-summary.md" -ForegroundColor Cyan
Write-Host "`nDone. Files are in $OutDir" -ForegroundColor Green