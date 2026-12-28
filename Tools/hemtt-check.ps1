<#
.SYNOPSIS
    Wrapper around hemtt check to identify new warnings, errors, and other issues compared to a baseline.

.DESCRIPTION
    This script compares the current HEMTT diagnostics against a baseline to identify new warnings, errors, and other issues.

.NOTES
    Maintainers: jwoodruff40, UnseenKill
    Baseline check requires HEMTT v1.25.0 or newer. If using an older version of HEMTT (with -Hemtt), you should also pass -NoBaseline

.PARAMETER ProjectPath
    The HEMTT basepath (where .hemtt configuration is located).
.PARAMETER BaselinePath
    The path to the HEMTT output baseline file.
.PARAMETER Hemtt
    The path to the HEMTT executable.
.PARAMETER ReportDirectory
    The directory where hemtt-output.txt is saved.
.PARAMETER Exclude
    An array of addon names to exclude from the HEMTT check (default: "garage").
.PARAMETER NoBaseline
    Skips baseline filtering and reports all current diagnostics.
.PARAMETER Pedantic
    Enables pedantic mode for the HEMTT check.
.PARAMETER Restore
    Restores previously moved-aside addons and exit. Use if this script died and failed to auto-restore them.
.PARAMETER Help
    Displays this help message.
#>

#Requires -Version 7.0
[CmdletBinding()]
param (
    [string]$ProjectPath = (Join-Path $PSScriptRoot '..\A3A'),
    [string]$BaselinePath = (Join-Path $PSScriptRoot '..\A3A\.hemtt\baseline.json'),
    [string]$Hemtt = 'hemtt',
    [string]$ReportDirectory = (Join-Path $PSScriptRoot '..\A3A\.hemttout\baseline-check'),
    [string[]]$Exclude = @("garage"),
    [switch]$NoBaseline,
    [switch]$Pedantic,
    [switch]$Restore,
    [switch]$Help
)

if ($Help) {
    Get-Help $PSCommandPath -Detailed
    Exit 0
}

function Verbose($message) {
    Write-Verbose $message
}

function Restore-Addons {
    param(
        [string]$ProjectPath,
        [string[]]$Exclude
    )

    Verbose "Restoring excluded addons ..."
    foreach ($addon in $Exclude) {
        $addonPath = Join-Path $ProjectPath "..\.exclude\$addon"
        if (Test-Path -LiteralPath $addonPath) {
            Verbose "Restoring addon '$addon' ..."
            Move-Item -LiteralPath $addonPath -Destination (Join-Path $ProjectPath "addons\$addon") -Force
        }
    }
}

function Move-Addons {
    param(
        [string]$ProjectPath,
        [string[]]$Exclude
    )

    Verbose "Moving excluded addons ..."
    foreach ($addon in $Exclude) {
        $addonPath = Join-Path $ProjectPath "addons\$addon"
        if (Test-Path -LiteralPath $addonPath) {
            $destination = Join-Path $ProjectPath '..\.exclude'
            New-Item -ItemType Directory -Path $destination -Force | Out-Null
            Verbose "Moving addon '$addon' to .exclude ..."
            Move-Item -LiteralPath $addonPath -Destination $destination -Force
        }
    }
}

function Invoke-HemttCheck {
    param (
        [string]$ProjectPath,
        [string]$BaselinePath,
        [string]$Hemtt,
        [string]$ReportDirectory,
        [string[]]$Exclude
    )

    Verbose "Running for project in $ProjectPath ..."

    $PSNativeCommandUseErrorActionPreference = $false
    $project = (Resolve-Path -LiteralPath $ProjectPath).Path
    $command = (Get-Command $Hemtt -CommandType Application).Source
    $arguments = @('check', '--no-color')
    if (-not $NoBaseline) {
        $baseline = (Resolve-Path -LiteralPath $BaselinePath).Path
        $arguments += @('--baseline-file', $baseline)
    }
    if ($Pedantic) { $arguments += '--pedantic' }

    $reportPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($ReportDirectory)
    New-Item -ItemType Directory -Path $reportPath -Force | Out-Null

    Push-Location $project
    try {
        Move-Addons -ProjectPath $project -Exclude $Exclude

        Verbose "Running HEMTT check with command: $command $($arguments -join ' ')"
        $output = @(& $command @arguments 2>&1 | ForEach-Object { $_.ToString() })
        $exitCode = $LASTEXITCODE
        Verbose "HEMTT check completed with exit code $exitCode"

        $start = 0
        if (-not $NoBaseline) {
            for ($i = 0; $i -lt $output.Count; $i++) {
                if ($output[$i] -match '^\s*INFO\s+\d+ of \d+ reports are in the baseline\s*$') {
                    $start = $i
                    break
                }
            }
        }
        $output | Select-Object -Skip $start |
            Tee-Object -LiteralPath (Join-Path $reportPath 'hemtt-output.txt')
    } finally {
        Pop-Location
        Restore-Addons -ProjectPath $project -Exclude $Exclude
    }

    Exit $exitCode
}

$ErrorActionPreference = 'Stop'
if ($Restore) {
    Restore-Addons -ProjectPath $ProjectPath -Exclude $Exclude
    Exit 0
}

Invoke-HemttCheck `
    -ProjectPath $ProjectPath `
    -BaselinePath $BaselinePath `
    -Hemtt $Hemtt `
    -ReportDirectory $ReportDirectory `
    -Exclude $Exclude
