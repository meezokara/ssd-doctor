
# ==============================================
# SSD Doctor v0.1.0
# Developed by MeezoLabs (@meezokara)
# License: MIT
# Module: Storage Detection
# ==============================================

$ErrorActionPreference = "Stop"

function Show-Banner {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "         SSD DOCTOR v0.1.0" -ForegroundColor Cyan
    Write-Host "         Powered by MeezoLabs" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Mode: Read-only diagnostics" -ForegroundColor Green
}

function Get-StorageDevices {

    Write-Host "`nScanning storage devices..." -ForegroundColor Yellow

    $Disks = @(Get-Disk | Sort-Object Number)

    foreach ($Disk in $Disks) {

        $Capacity = [math]::Round($Disk.Size / 1GB, 2)

        Write-Host "`n========================================"
        Write-Host "DISK $($Disk.Number)" -ForegroundColor Cyan
        Write-Host "========================================"

        Write-Host "Device: $($Disk.FriendlyName)"
        Write-Host "Capacity: $Capacity GiB"
        Write-Host "Connection: $($Disk.BusType)"
        Write-Host "Partition style: $($Disk.PartitionStyle)"
        Write-Host "Reported health: $($Disk.HealthStatus)"
        Write-Host "Operational status: $($Disk.OperationalStatus)"
        Write-Host "Boot disk: $($Disk.IsBoot)"
        Write-Host "System disk: $($Disk.IsSystem)"
        Write-Host "Read-only: $($Disk.IsReadOnly)"
        Write-Host "Offline: $($Disk.IsOffline)"

        if ($Disk.IsBoot -or $Disk.IsSystem) {
            Write-Host "SYSTEM DRIVE" -ForegroundColor Yellow
        }
        elseif ($Disk.BusType -eq "USB") {
            Write-Host "EXTERNAL USB STORAGE" -ForegroundColor Green
        }
        else {
            Write-Host "NON-SYSTEM STORAGE"
        }

        Write-Host "`nPartitions:" -ForegroundColor Cyan

        try {
            $Partitions = @(
                Get-Partition -DiskNumber $Disk.Number
            )

            foreach ($Partition in $Partitions) {

                $Size = [math]::Round(
                    $Partition.Size / 1GB, 2
                )

                Write-Host ""
                Write-Host "Partition: $($Partition.PartitionNumber)"
                Write-Host "Type: $($Partition.Type)"
                Write-Host "Size: $Size GiB"

                if ($Partition.DriveLetter) {

                    $Letter = $Partition.DriveLetter
                    Write-Host "Drive letter: ${Letter}:"

                    try {
                        $Volume = Get-Volume -DriveLetter $Letter

                        $Free = [math]::Round(
                            $Volume.SizeRemaining / 1GB, 2
                        )

                        Write-Host "Label: $($Volume.FileSystemLabel)"
                        Write-Host "File system: $($Volume.FileSystem)"
                        Write-Host "Free space: $Free GiB"
                    }
                    catch {
                        Write-Warning "Volume details unavailable."
                    }
                }
                else {
                    Write-Host "Drive letter: Not assigned"
                }
            }
        }
        catch {
            Write-Warning "Partition information unavailable."
        }
    }

    Write-Host "`n========================================"
    Write-Host "SCAN COMPLETE" -ForegroundColor Green
    Write-Host "Storage devices detected: $($Disks.Count)"
    Write-Host "========================================"

    Write-Host "`nDiagnostic limitations:" -ForegroundColor Yellow
    Write-Host "Reported health does not guarantee reliability."
    Write-Host "Detailed SMART verification is not included."
    Write-Host "No storage devices were modified."
}

# Main application

try {
    Show-Banner
    Get-StorageDevices
}
catch {
    Write-Host "`nDIAGNOSTIC ERROR" -ForegroundColor Red
    Write-Host $_.Exception.Message
}
