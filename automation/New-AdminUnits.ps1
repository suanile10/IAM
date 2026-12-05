<#  Create department administrative units + scoped User Administrators (Himlen AB).  #>
$TenantId = 1c42228f-1c5e-49c7-a95f-162998780836
Connect-MgGraph -TenantId $TenantId -Scopes "AdministrativeUnit.ReadWrite.All","RoleManagement.ReadWrite.Directory","User.Read.All","Directory.Read.All"
$domain = (Get-MgDomain -All | Where-Object { $_.IsInitial }).Id
$userAdminRoleId = "fe930be7-5e62-47db-91af-98c3a49a38b1"   # User Administrator role template

$plan = @(
    @{ AU="IT";          Admin="anna.lindqvist"; Members=@("anna.lindqvist","erik.johansson","johan.berg") }
    @{ AU="Finance";     Admin="karin.svensson"; Members=@("karin.svensson","lars.nilsson","sofia.andersson") }
    @{ AU="Store Staff"; Admin="maja.persson";   Members=@("maja.persson","oskar.karlsson","elin.gustafsson","nils.pettersson","linnea.olsson") }
    @{ AU="HR";          Admin="henrik.larsson"; Members=@("henrik.larsson","ida.eriksson") }
    @{ AU="Contractors"; Admin="johan.berg";     Members=@("per.dahl","sara.holm") }
)
function Get-UserId($p){ (Get-MgUser -Filter "userPrincipalName eq '$p@$domain'" -ErrorAction SilentlyContinue).Id }

foreach ($p in $plan) {
    $au = Get-MgDirectoryAdministrativeUnit -Filter "displayName eq '$($p.AU)'" -ErrorAction SilentlyContinue
    if ($au) { Write-Host "SKIP (exists): AU $($p.AU)" -ForegroundColor Yellow }
    else { $au = New-MgDirectoryAdministrativeUnit -DisplayName $p.AU -Description "Department AU: $($p.AU)"; Write-Host "CREATED AU: $($p.AU)" -ForegroundColor Green }

    foreach ($m in $p.Members) {
        $uid = Get-UserId $m
        if ($uid) {
            try {
                New-MgDirectoryAdministrativeUnitMemberByRef -AdministrativeUnitId $au.Id `
                    -BodyParameter @{ "@odata.id" = "https://graph.microsoft.com/v1.0/directoryObjects/$uid" } -ErrorAction Stop
                Write-Host "    + member $m" -ForegroundColor DarkGreen
            } catch { Write-Host "    . $m already a member" -ForegroundColor DarkGray }
        }
    }

    $adminId = Get-UserId $p.Admin
    if ($adminId) {
        try {
            New-MgRoleManagementDirectoryRoleAssignment -PrincipalId $adminId `
                -RoleDefinitionId $userAdminRoleId -DirectoryScopeId "/administrativeUnits/$($au.Id)" -ErrorAction Stop | Out-Null
            Write-Host "    * $($p.Admin) = User Administrator scoped to $($p.AU)" -ForegroundColor Cyan
        } catch { Write-Host "    = $($p.Admin) scoped role already set or skipped" -ForegroundColor Yellow }
    }
}
Write-Host "`nDone. Verify in Entra admin center > Administrative units." -ForegroundColor Cyan