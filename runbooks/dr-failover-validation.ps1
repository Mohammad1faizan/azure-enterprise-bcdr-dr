<#
.SYNOPSIS
    Validates Recovery Services Vault backup health and ASR replication state for DR drills.
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$ResourceGroupName,
    [Parameter(Mandatory = $true)]
    [string]$VaultName
)

Write-Host "Checking Recovery Services Vault: $VaultName" -ForegroundColor Cyan
az backup vault show --resource-group $ResourceGroupName --name $VaultName --query "{Name:name, Location:location, Redundancy:properties.redundancySettings.standardTierStorageRedundancy}" -o table
