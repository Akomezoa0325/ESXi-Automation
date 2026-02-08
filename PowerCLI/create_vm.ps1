# ===============================
# Script : create_vm.ps1
# ===============================

$vmName = "Auto-VM"

try {

    $existingVM = Get-VM -Name $vmName -ErrorAction SilentlyContinue

    if (-not $existingVM) {

        Write-Host "Création de la VM $vmName..." -ForegroundColor Green

        New-VM -Name $vmName `
               -ResourcePool (Get-VMHost | Get-ResourcePool)[0] `
               -Datastore (Get-Datastore)[0] `
               -NumCPU 1 `
               -MemoryGB 2 `
               -DiskGB 10 `
               -GuestId "otherGuest64" `
               -ErrorAction Stop

        Write-Host "VM créée avec succès." -ForegroundColor Cyan
    }
    else {
        Write-Host "La VM $vmName existe déjà." -ForegroundColor Yellow
    }

}
catch {
    Write-Host "Erreur :" -ForegroundColor Red
    Write-Host $_.Exception.Message
}
