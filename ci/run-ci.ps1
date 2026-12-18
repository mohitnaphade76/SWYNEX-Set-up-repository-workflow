$ErrorActionPreference = "Stop"

Write-Host "================================"
Write-Host "SWYNEX LOCAL CI PIPELINE"
Write-Host "================================"

# Gate 1: Lint
Write-Host "`n[1/2] Running lint gate..."
& (Join-Path $PSScriptRoot "..\validation\run-lint.ps1")

if ($LASTEXITCODE -and $LASTEXITCODE -ne 0) {
    throw "Lint gate failed."
}

Write-Host "Lint gate completed."

# Gate 2: Validation tests
Write-Host "`n[2/2] Running validation tests..."
& (Join-Path $PSScriptRoot "..\validation\run-validation.ps1")

if ($LASTEXITCODE -and $LASTEXITCODE -ne 0) {
    throw "Validation script failed."
}

$resultsFile = Join-Path $PSScriptRoot "..\validation\validation-results.csv"
$results = @(Import-Csv $resultsFile)

if ($results.Count -ne 3) {
    throw "Expected 3 validation cases, but found $($results.Count)."
}

$failedTests = @($results | Where-Object { $_.pass_fail -ne "PASS" })

if ($failedTests.Count -gt 0) {
    throw "CI FAILED: One or more validation tests did not pass."
}

Write-Host "`n================================"
Write-Host "CI PASSED: Lint and all 3 tests passed."
Write-Host "================================"