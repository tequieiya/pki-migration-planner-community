#Requires -Version 5.1
<#
.SYNOPSIS
  Read-only AD CS configuration collector for PKI Migration Planner.
.DESCRIPTION
  Runs on an authorized Windows CA host. No configuration changes, no secrets,
  no certificate private keys and no CA database dump. Produces a JSON summary.
  Requires certutil and appropriate read permissions. HSM details are not collected.
.PARAMETER OutputPath
  JSON output path. Defaults to the current directory.
#>
[CmdletBinding()]
param([string]$OutputPath = (Join-Path (Get-Location) 'adcs-assessment.json'))
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
if ($env:OS -ne 'Windows_NT') { throw 'Run this collector on Windows.' }
if (-not (Get-Command certutil.exe -ErrorAction SilentlyContinue)) { throw 'certutil.exe not found. Run on an AD CS host with administrative tools installed.' }
function Read-CertutilText([string[]]$Arguments) {
    try {
        $output = & certutil.exe @Arguments 2>&1 | Out-String
        if ($LASTEXITCODE -ne 0) { return @() }
        return @($output -split "`r?`n" | Where-Object { $_.Trim() -ne '' })
    } catch { return @() }
}
$caName = ''
$caType = ''
try {
    $config = Get-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Services\CertSvc\Configuration' -ErrorAction Stop
    $caName = [string]$config.Active
} catch { }
$reg = @()
if ($caName) {
    try {
        $key = Get-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\CertSvc\Configuration\$caName" -ErrorAction Stop
        if ($null -ne $key.CAType) { $caType = [string]$key.CAType }
    } catch { }
}
$templates = @(Read-CertutilText @('-catemplates') | Where-Object { $_ -notmatch 'CertUtil:|^-+$' } | ForEach-Object { $_.Trim() } | Select-Object -First 300)
$cdp = @(Read-CertutilText @('-getreg','CA\CRLPublicationURLs') | Select-Object -First 50)
$aia = @(Read-CertutilText @('-getreg','CA\CACertPublicationURLs') | Select-Object -First 50)
$cas = @()
if ($caName) {
    $cas += [ordered]@{name=$caName;type=$caType;templates=$templates;cdp=$cdp;aia=$aia}
}
$payload = [ordered]@{
    schema = 'pki-assessment-v1'
    generatedAt = (Get-Date).ToUniversalTime().ToString('o')
    cas = $cas
    warnings = @('Read-only CA-local snapshot, not a full forest discovery or security audit.', 'Review JSON for internal infrastructure information before sharing.')
}
$parent = Split-Path -Parent $OutputPath
if ($parent -and -not (Test-Path -LiteralPath $parent)) { throw 'Output directory does not exist.' }
$payload | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath $OutputPath -Encoding UTF8
Write-Host "Assessment exported to: $OutputPath"
