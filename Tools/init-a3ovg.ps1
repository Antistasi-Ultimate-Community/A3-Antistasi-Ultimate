<#
.SYNOPSIS
    Initialize A3OVG third-party requirement

.DESCRIPTION
    Fetch A3OVG as git submodule, set up symlinks in A3A/addons/a3ovg

.NOTES
    Maintainers: UnseenKill
#>

#Requires -RunAsAdministrator

Write-Host "Initializing A3OVG submodule..."
git submodule update --init --recursive contrib/a3ovg

$ProjectRoot = Split-Path -Parent -Path $PSScriptRoot
$Source = "$ProjectRoot/contrib/a3ovg/addons"
$Destination = "$ProjectRoot/A3A/addons/a3ovg"

Write-Host "Removing old symlinks in $Destination"
if (Test-Path -Path $Destination) {
    Get-ChildItem -Path $Destination -Directory | ForEach-Object {
        Remove-Item -Path $_.FullName -Force -Recurse
        Write-Host "Removed symlink: $($_.FullName)"
    }
}

Write-Host "Setting up new symlinks for A3OVG... ($ProjectRoot)"

$Folders = Get-ChildItem -Path $Source -Directory

foreach ($Folder in $Folders) {
    $LinkPath = "$Destination/$($Folder.Name)"
    if (-Not (Test-Path -Path $LinkPath)) {
        New-Item -ItemType SymbolicLink -Path $LinkPath -Target $Folder.FullName | Out-Null
        Write-Host "Created symlink: $LinkPath -> $($Folder.FullName)"
    }
}

New-Item -Type File -Path "$Destination/.init" -Force | Out-Null
