#Requires -Version 5.1
[CmdletBinding()]
param([string]$CollectorPath = (Join-Path $PSScriptRoot 'Collect-ADCSAssessment.ps1'),[string]$OutputPath = (Join-Path $env:TEMP 'pki-adcs-validation.json'))
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
if (-not (Test-Path -LiteralPath $CollectorPath)) { throw 'Collector not found' }
if (-not (Get-Command certutil.exe -ErrorAction SilentlyContinue)) { throw 'certutil.exe not found' }
$scriptText=Get-Content -LiteralPath $CollectorPath -Raw
$tokens=$null; $parseErrors=$null
[System.Management.Automation.Language.Parser]::ParseInput($scriptText,[ref]$tokens,[ref]$parseErrors) | Out-Null
if ($parseErrors.Count -gt 0) { throw ('PowerShell parser errors: '+($parseErrors | Out-String)) }
& $CollectorPath -OutputPath $OutputPath
if (-not (Test-Path -LiteralPath $OutputPath)) { throw 'Output not generated' }
$data=Get-Content -LiteralPath $OutputPath -Raw | ConvertFrom-Json
if ($data.schema -ne 'pki-assessment-v1') { throw 'Unexpected schema' }
if ($null -eq $data.cas) { throw 'Missing cas array' }
foreach($ca in @($data.cas)) {
 if ([string]::IsNullOrWhiteSpace($ca.name)) { throw 'CA name missing' }
 foreach($field in @('templates','cdp','aia')) { if ($null -eq $ca.$field) { Write-Warning "CA field $field empty or missing" } }
}
Write-Host ('PASS: schema, JSON parsing, CA records. CA count: '+@($data.cas).Count)
Write-Warning 'Review output for sensitive infrastructure metadata; do not upload to public services.'
