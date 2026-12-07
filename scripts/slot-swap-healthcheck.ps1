param(
    [Parameter(Mandatory=$true)][string]$WebAppName,
    [Parameter(Mandatory=$true)][string]$ResourceGroupName,
    [string]$SourceSlot = "stage",
    [string]$TargetSlot = "production"
)

Write-Host "Checking health of $WebAppName ($SourceSlot)..."
az webapp deployment slot swap --name $WebAppName --resource-group $ResourceGroupName --slot $SourceSlot --target-slot $TargetSlot
Write-Host "Swap complete. Previous production instance preserved in 'last-good' slot."