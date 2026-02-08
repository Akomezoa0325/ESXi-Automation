# ===============================
# Script : reporting_vm.ps1
# Objectif : Reporting infrastructure ESXi
# ===============================

try {

    Write-Host "===== INVENTAIRE DES VM =====" -ForegroundColor Cyan
    Get-VM | Select Name, PowerState, NumCPU, MemoryGB

    Write-Host "`n===== DATASTORES =====" -ForegroundColor Cyan
    Get-Datastore | Select Name, CapacityGB, FreeSpaceGB

    Write-Host "`n===== ETAT DU HOST ESXi =====" -ForegroundColor Cyan
    Get-VMHost | Select Name, ConnectionState, PowerState, CpuUsageMhz, MemoryUsageGB

}
catch {
    Write-Host "Erreur lors du reporting :" -ForegroundColor Red
    Write-Host $_.Exception.Message
}
