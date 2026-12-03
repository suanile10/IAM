<#
.SYNOPSIS
    Bulk-create Himlen AB lab users in Microsoft Entra ID and assign Entra ID P2 licenses.

.DESCRIPTION
    Connects to Microsoft Graph, creates the roster below (idempotent - skips users that
    already exist), sets usage location + department + job title, and assigns the
    Microsoft Entra ID P2 license to each user.

    Run this from PowerShell on your own machine. No portal needs to be open.

.NOTES
    Lab use only. Author: Sunil Lama Tamang.
#>

# ---------------- CONFIG ----------------
$TenantId     = 1c42228f-1c5e-49c7-a95f-162998780836     # Entra admin center > search "Overview" > Tenant ID
$Domain       = ""                     # leave blank to auto-detect your .onmicrosoft.com domain
$TempPassword = "Himlen#Lab2026!"      # temporary password; users must change at first sign-in
$AssignP2     = $true                  # set to $false to skip license assignment

# ---------------- ROSTER ----------------
$users = @(
    @{ Name = "Anna Lindqvist";  Dept = "IT";          Title = "IT Administrator" }
    @{ Name = "Erik Johansson";  Dept = "IT";          Title = "Systems Engineer" }
    @{ Name = "Johan Berg";      Dept = "IT";          Title = "IT Support Technician" }
    @{ Name = "Karin Svensson";  Dept = "Finance";     Title = "Finance Manager" }
    @{ Name = "Lars Nilsson";    Dept = "Finance";     Title = "Accountant" }
    @{ Name = "Sofia Andersson"; Dept = "Finance";     Title = "Payroll Specialist" }
    @{ Name = "Maja Persson";    Dept = "Store";       Title = "Store Manager" }
    @{ Name = "Oskar Karlsson";  Dept = "Store";       Title = "Sales Associate" }
    @{ Name = "Elin Gustafsson"; Dept = "Store";       Title = "Sales Associate" }
    @{ Name = "Nils Pettersson"; Dept = "Store";       Title = "Warehouse Lead" }
    @{ Name = "Linnea Olsson";   Dept = "Store";       Title = "Cashier" }
    @{ Name = "Henrik Larsson";  Dept = "HR";          Title = "HR Manager" }
    @{ Name = "Ida Eriksson";    Dept = "HR";          Title = "HR Coordinator" }
    @{ Name = "Per Dahl";        Dept = "Contractors"; Title = "IT Consultant" }
    @{ Name = "Sara Holm";       Dept = "Contractors"; Title = "Marketing" }
)

# ---------------- CONNECT ----------------
Connect-MgGraph -TenantId $TenantId -Scopes "User.ReadWrite.All","Organization.Read.All","Directory.Read.All"

if ([string]::IsNullOrWhiteSpace($Domain)) {
    $Domain = (Get-MgDomain -All | Where-Object { $_.IsInitial }).Id
}
Write-Host "Using domain: $Domain" -ForegroundColor Cyan

# ---------------- FIND P2 SKU ----------------
$p2Sku = $null
if ($AssignP2) {
    $p2Sku = Get-MgSubscribedSku -All | Where-Object { $_.SkuPartNumber -eq "AAD_PREMIUM_P2" }
    if (-not $p2Sku) { Write-Warning "Entra ID P2 SKU (AAD_PREMIUM_P2) not found - skipping licensing." }
}

# ---------------- CREATE USERS ----------------
foreach ($u in $users) {
    $parts  = $u.Name.Split(" ")
    $prefix = (($parts[0] + "." + $parts[-1]).ToLower()) -replace "[^a-z0-9.]",""
    $upn    = "$prefix@$Domain"

    $existing = Get-MgUser -Filter "userPrincipalName eq '$upn'" -ErrorAction SilentlyContinue
    if ($existing) {
        Write-Host "SKIP (already exists): $upn" -ForegroundColor Yellow
        $newUser = $existing
    }
    else {
        $pwProfile = @{ Password = $TempPassword; ForceChangePasswordNextSignIn = $true }
        $newUser = New-MgUser -DisplayName $u.Name -UserPrincipalName $upn `
                        -MailNickname $prefix -AccountEnabled `
                        -PasswordProfile $pwProfile -UsageLocation "SE" `
                        -Department $u.Dept -JobTitle $u.Title
        Write-Host "CREATED: $upn  ($($u.Dept) / $($u.Title))" -ForegroundColor Green
    }

    if ($AssignP2 -and $p2Sku) {
        Set-MgUserLicense -UserId $newUser.Id -AddLicenses @(@{ SkuId = $p2Sku.SkuId }) -RemoveLicenses @() | Out-Null
        Write-Host "    + Entra ID P2 license assigned" -ForegroundColor DarkGreen
    }
}

Write-Host "`nDone. Verify in the Entra admin center > Users." -ForegroundColor Cyan
