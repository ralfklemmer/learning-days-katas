<#
.SYNOPSIS
    Runs the Pester tests of all katas, or of a single kata.

.DESCRIPTION
    Every kata folder that contains a "tests" folder is run in a fresh
    PowerShell process. PowerShell classes cannot be reloaded inside a
    running session, so a fresh process per kata guarantees that the
    current source code is tested.

    Pester is imported from tools/Pester (vendored), never from the
    machine. Works with Windows PowerShell 5.1 and PowerShell 7.

    Tests tagged "IntentionallyRed" are failing placeholders taken over
    from the original katas. Their failure is reported as
    "absichtlich rot" and does not fail the run. Any other failure
    (failed test, broken BeforeAll, parse error in a test file) does.

    Exit code: 0 = no unexpected failure, 1 = at least one.

.PARAMETER Kata
    Optional. Name of a kata folder (e.g. "tennis") or a path to it.
    Without this parameter all katas are run.

.EXAMPLE
    .\run-tests.ps1
.EXAMPLE
    .\run-tests.ps1 tennis
.EXAMPLE
    pwsh -NoProfile -File ./run-tests.ps1 -Kata tire-pressure
#>
[CmdletBinding()]
param(
    [Parameter(Position = 0)]
    [string]$Kata
)

$ErrorActionPreference = 'Stop'

$intentionallyRedTag = 'IntentionallyRed'
$exitUnexpectedFailure = 1
$exitOnlyIntentionallyRed = 2

$pesterManifest = Join-Path $PSScriptRoot 'tools/Pester/5.9.1/Pester.psd1'
if (-not (Test-Path $pesterManifest)) {
    throw "Pester nicht gefunden: $pesterManifest"
}

function Get-KataFolder {
    param([string]$Kata)

    if ($Kata) {
        $candidate = Join-Path $PSScriptRoot $Kata
        if (-not (Test-Path $candidate -PathType Container)) {
            $candidate = $Kata
        }
        if (-not (Test-Path (Join-Path $candidate 'tests') -PathType Container)) {
            throw "Kein Kata-Ordner mit 'tests' gefunden: $Kata"
        }
        return @(Get-Item $candidate)
    }

    return @(Get-ChildItem $PSScriptRoot -Directory |
        Where-Object { Test-Path (Join-Path $_.FullName 'tests') -PathType Container } |
        Sort-Object Name)
}

function ConvertTo-SingleQuoted {
    param([string]$Text)
    return "'" + $Text.Replace("'", "''") + "'"
}

function Invoke-KataTests {
    param([System.IO.DirectoryInfo]$Folder)

    $testsPath = Join-Path $Folder.FullName 'tests'
    $childScript = @"
`$ErrorActionPreference = 'Stop'
Import-Module $(ConvertTo-SingleQuoted $pesterManifest) -Force
Set-Location $(ConvertTo-SingleQuoted $testsPath)
`$config = New-PesterConfiguration
`$config.Run.Path = $(ConvertTo-SingleQuoted $testsPath)
`$config.Run.PassThru = `$true
`$config.Output.Verbosity = 'Detailed'
`$config.Output.StackTraceVerbosity = 'FirstLine'
`$result = Invoke-Pester -Configuration `$config
`$intentional = @(`$result.Failed | Where-Object { `$_.Tag -contains '$intentionallyRedTag' })
`$unexpected = `$result.FailedCount - `$intentional.Count + `$result.FailedBlocksCount + `$result.FailedContainersCount
foreach (`$test in `$intentional) {
    Write-Host ('  absichtlich rot: ' + `$test.ExpandedPath) -ForegroundColor Yellow
}
if (`$unexpected -gt 0) { exit $exitUnexpectedFailure }
if (`$intentional.Count -gt 0) { exit $exitOnlyIntentionallyRed }
exit 0
"@
    $encoded = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($childScript))

    $arguments = @('-NoProfile', '-NonInteractive', '-OutputFormat', 'Text')
    if ($env:OS -eq 'Windows_NT') {
        $arguments += @('-ExecutionPolicy', 'Bypass')
    }
    $arguments += @('-EncodedCommand', $encoded)

    $powershellExe = (Get-Process -Id $PID).Path
    & $powershellExe @arguments | Out-Host
    return $LASTEXITCODE
}

$results = @()
foreach ($folder in (Get-KataFolder -Kata $Kata)) {
    Write-Host ''
    Write-Host "===== $($folder.Name) =====" -ForegroundColor Cyan
    $exitCode = Invoke-KataTests -Folder $folder
    $results += New-Object PSObject -Property @{ Kata = $folder.Name; ExitCode = $exitCode }
}

Write-Host ''
Write-Host '===== Zusammenfassung =====' -ForegroundColor Cyan
foreach ($result in $results) {
    if ($result.ExitCode -eq 0) {
        Write-Host ("  OK               {0}" -f $result.Kata) -ForegroundColor Green
    }
    elseif ($result.ExitCode -eq $exitOnlyIntentionallyRed) {
        Write-Host ("  ABSICHTLICH ROT  {0} (nur Platzhaltertests aus dem Original)" -f $result.Kata) -ForegroundColor Yellow
    }
    else {
        Write-Host ("  FEHLER           {0} (Exit-Code {1})" -f $result.Kata, $result.ExitCode) -ForegroundColor Red
    }
}

$failed = @($results | Where-Object { $_.ExitCode -ne 0 -and $_.ExitCode -ne $exitOnlyIntentionallyRed })
if ($results.Count -eq 0) {
    Write-Host 'Keine Kata-Ordner mit Tests gefunden.' -ForegroundColor Yellow
    exit 1
}
if ($failed.Count -gt 0) {
    exit 1
}
exit 0
