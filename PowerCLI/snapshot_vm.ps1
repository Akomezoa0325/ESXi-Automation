# ===============================
# Script : snapshot_vm.ps1
# ===============================

$vmName = "Auto-VM"
$snapshotName = "Initial-Snapshot"

try {

    $vm = Get-VM -Name $vmName -ErrorAction SilentlyContinue

    if ($vm) {

        Write-Host "Création du snapshot pour $vmName..." -ForegroundColor Green

        New-Snapshot -VM $vm `
                     -Name $snapshotName `
                     -Description "Snapshot automatique via PowerCLI" `
                     -ErrorAction Stop

        Write-Host "Snapshot créé avec succès." -ForegroundColor Cyan
    }
    else {
        Write-Host "La VM $vmName n'existe pas." -ForegroundColor Yellow
    }

}
catch {
    Write-Host "Erreur lors du snapshot :" -ForegroundColor Red
    Write-Host $_.Exception.Message
}
