<#
.SYNOPSIS
    Runs scripts from the pending folder and moves them to the history folder upon completion.
#>

$ErrorActionPreference = "Stop"

$scriptDir = $PSScriptRoot
$pendingDir = Join-Path $scriptDir "pending"
$historyDir = Join-Path $scriptDir "history"
$logFile = Join-Path $scriptDir "execution.log"

Function Write-Log {
    Param ([string]$Message)
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $logMsg = "[$timestamp] $Message"
    Write-Host $logMsg
    Add-Content -Path $logFile -Value $logMsg
}

# Create directories if they don't exist
If (-not (Test-Path $pendingDir)) {
    New-Item -ItemType Directory -Path $pendingDir | Out-Null
    Write-Log "Created pending directory."
}
If (-not (Test-Path $historyDir)) {
    New-Item -ItemType Directory -Path $historyDir | Out-Null
    Write-Log "Created history directory."
}

$scripts = Get-ChildItem -Path $pendingDir | Where-Object { -not $_.PSIsContainer } | Sort-Object Name

If ($scripts.Count -eq 0) {
    Write-Log "No pending scripts found."
    Exit
}

Write-Log "Found $($scripts.Count) script(s) to execute."

foreach ($script in $scripts) {
    Write-Log "----------------------------------------"
    Write-Log "Starting execution of: $($script.Name)"
    
    $success = $false
    
    try {
        $startTime = Get-Date
        
        # Execute based on extension
        switch ($script.Extension.ToLower()) {
            ".ps1" {
                & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $script.FullName 2>&1 | ForEach-Object { Write-Log $_.ToString() }
                if ($LASTEXITCODE -ne 0 -and $LASTEXITCODE -ne $null) {
                    throw "Script exited with code $LASTEXITCODE"
                }
            }
            ".bat" {
                & cmd.exe /c $script.FullName 2>&1 | ForEach-Object { Write-Log $_.ToString() }
                if ($LASTEXITCODE -ne 0) {
                    throw "Batch file exited with code $LASTEXITCODE"
                }
            }
            ".cmd" {
                & cmd.exe /c $script.FullName 2>&1 | ForEach-Object { Write-Log $_.ToString() }
                if ($LASTEXITCODE -ne 0) {
                    throw "Cmd file exited with code $LASTEXITCODE"
                }
            }
            default {
                Write-Log "Unsupported file extension ($($script.Extension)). Skipping."
                continue
            }
        }
        
        $success = $true
        $endTime = Get-Date
        $duration = $endTime - $startTime
        Write-Log "Successfully executed: $($script.Name) in $($duration.TotalSeconds) seconds."
    }
    catch {
        Write-Log "ERROR executing $($script.Name): $_"
    }
    
    if ($success) {
        try {
            $timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
            $newName = "$($script.BaseName)_$timestamp$($script.Extension)"
            $destPath = Join-Path $historyDir $newName
            
            Move-Item -Path $script.FullName -Destination $destPath -Force
            Write-Log "Moved $($script.Name) to history as $newName."
        }
        catch {
            Write-Log "Failed to move $($script.Name) to history: $_"
        }
    } else {
        Write-Log "Skipped moving $($script.Name) to history due to execution failure."
    }
}
Write-Log "----------------------------------------"
Write-Log "All pending scripts processed."
