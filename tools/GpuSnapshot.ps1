# Seoul Dev AMD - local-only GPU report, does not upload data.
# SPDX-License-Identifier: GPL-3.0-or-later
$ErrorActionPreference = "Stop"
Write-Host "== Seoul Dev AMD / local GPU snapshot =="
Write-Host ("Timestamp: " + (Get-Date).ToString("u"))
Write-Host ("Windows: " + [System.Environment]::OSVersion.VersionString)
try {
    Get-CimInstance Win32_VideoController |
      Select-Object Name, DriverVersion, AdapterRAM, VideoProcessor |
      Format-List
} catch {
    Write-Warning "Unable to query GPU information: $($_.Exception.Message)"
}
try {
    $os = Get-CimInstance Win32_OperatingSystem
    Write-Host ("RAM total (GiB): {0:N2}" -f ($os.TotalVisibleMemorySize / 1MB))
    Write-Host ("RAM free  (GiB): {0:N2}" -f ($os.FreePhysicalMemory / 1MB))
} catch {
    Write-Warning "Unable to query RAM information: $($_.Exception.Message)"
}
Write-Host "Local display only. Review the output before sharing any part of it."
