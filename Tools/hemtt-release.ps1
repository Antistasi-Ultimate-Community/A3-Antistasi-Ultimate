<#
.SYNOPSIS
    Builds a HEMTT release, optionally bundling Open Vehicle Garage (A3OVG).

.DESCRIPTION
    This script automates the process of building a HEMTT release and optionally bundles the Open Vehicle Garage (A3OVG) component.

.NOTES
    Maintainers: jwoodruff40

.PARAMETER A3OVG
    Whether to bundle A3OVG. Defaults to true. Use -A3OVG:$false to skip it.
.PARAMETER A3OVGVersion
    The upstream A3OVG release tag to bundle. If omitted, uses the latest GitLab release at build time.
.PARAMETER Help
    Displays this help message.
.PARAMETER Hemtt
    The path to the HEMTT executable.
.PARAMETER ProjectPath
    The HEMTT basepath (where .hemtt configuration is located).
.PARAMETER ReleaseArguments
    Additional arguments forwarded to hemtt release, such as --no-bin.
#>

#Requires -Version 7.0
param (
    [Parameter(HelpMessage = "I'm just here to enable PWSH ""common variables"" support")]
    [string]$ProjectPath = (Join-Path $PSScriptRoot '..\A3A'),
    [string]$Hemtt = 'hemtt',
    [switch]$Help,
    [bool]$A3OVG = $true,
    [ValidateNotNullOrEmpty()]
    [string]$A3OVGVersion,
    [Parameter(ValueFromRemainingArguments)]
    [string[]]$ReleaseArguments
)

if ($Help) {
    Get-Help $PSCommandPath -Detailed
    return
}

$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $false

function Get-A3OVGRelease {
    param ([string]$Version)

    $hostUrl = 'https://gitlab.perfect-co.de'
    $repository = 'arma3/a3a-open-vehicle-garage'
    $packageName = 'a3a-open-vehicle-garage'
    $api = "$hostUrl/api/v4/projects/$([uri]::EscapeDataString($repository))"
    if ($Version) {
        Write-Host "Looking up Open Vehicle Garage $Version"
        $release = Invoke-RestMethod -Uri "$api/releases/$([uri]::EscapeDataString($Version))"
    }
    else {
        Write-Host 'Looking up the latest Open Vehicle Garage release'
        $release = Invoke-RestMethod -Uri "$api/releases/permalink/latest"
        $Version = $release.tag_name
        if ([string]::IsNullOrWhiteSpace($Version)) {
            throw 'GitLab did not provide a tag for the latest A3OVG release.'
        }
    }
    $tag = [uri]::EscapeDataString($Version)
    $assetName = "a3ovg-$Version.zip"

    $assets = @($release.assets.links | Where-Object { $_.link_type -ceq 'package' -and $_.name -ceq $assetName })
    $packageUrlPattern = '^' + [regex]::Escape("$hostUrl/$repository") + '/-/package_files/([0-9]+)/download$'
    if ($assets.Count -ne 1 -or $assets[0].url -cnotmatch $packageUrlPattern) {
        throw "Release '$Version' does not link to exactly one upstream package asset named '$assetName'."
    }
    $fileId = $Matches[1]

    $packages = Invoke-RestMethod -Uri "$api/packages?package_type=generic&package_name=$packageName&package_version=$tag" -FollowRelLink
    $files = @(
        foreach ($batch in $packages) {
            foreach ($package in $batch) {
                if ($package.name -ceq $packageName -and $package.version -ceq $Version) {
                    $entries = Invoke-RestMethod -Uri "$api/packages/$($package.id)/package_files" -FollowRelLink
                    foreach ($page in $entries) {
                        $page | Where-Object { $_.id -eq $fileId }
                    }
                }
            }
        }
    )
    if ($files.Count -ne 1 -or $files[0].file_sha256 -notmatch '\A[0-9a-f]{64}\z') {
        throw "GitLab did not provide a valid SHA-256 for A3OVG release '$Version' package file $fileId."
    }

    @{ Version = $Version; Url = $assets[0].url; Sha256 = $files[0].file_sha256 }
}

$project = (Resolve-Path -LiteralPath $ProjectPath).Path
$command = (Get-Command $Hemtt -CommandType Application).Source
if (-not (Test-Path -LiteralPath (Join-Path $project '.hemtt\project.toml') -PathType Leaf)) {
    throw "No .hemtt\project.toml found in '$project'."
}
$bundleHook = Join-Path $project '.hemtt\hooks\pre_release\10-ship_a3ovg.rhai'
$hasBundleHook = Test-Path -LiteralPath $bundleHook -PathType Leaf
if ($A3OVG -and -not $hasBundleHook) {
    throw "The A3OVG bundling hook is missing from '$project'. Install the hook or pass -A3OVG:`$false."
}
$output = Join-Path $project '.hemttout'
$stage = Join-Path $output 'a3ovg-staging'
$ownsStage = $false

try {
    if ($hasBundleHook) {
        [System.IO.Directory]::CreateDirectory($output) | Out-Null
        New-Item -ItemType Directory -Path $stage | Out-Null
        $ownsStage = $true
    }

    if ($A3OVG) {
        $asset = Get-A3OVGRelease -Version $A3OVGVersion
        $archive = Join-Path $stage 'a3ovg.zip'
        Write-Host "Downloading Open Vehicle Garage $($asset.Version)"
        Invoke-WebRequest -Uri $asset.Url -OutFile $archive
        $actualHash = (Get-FileHash -LiteralPath $archive -Algorithm SHA256).Hash
        if ($actualHash -ne $asset.Sha256) {
            throw "SHA-256 mismatch for A3OVG $($asset.Version): expected $($asset.Sha256), got $actualHash."
        }
        Expand-Archive -LiteralPath $archive -DestinationPath $stage
    }
    elseif ($hasBundleHook) {
        New-Item -ItemType File -Path (Join-Path $stage 'skip') | Out-Null
    }

    Push-Location -LiteralPath $project
    try {
        & $command release @ReleaseArguments
        if ($LASTEXITCODE -ne 0) {
            throw "hemtt release failed with exit code $LASTEXITCODE."
        }
    }
    finally {
        Pop-Location
    }
}
finally {
    if ($ownsStage) {
        Remove-Item -LiteralPath $stage -Recurse -Force
    }
}
