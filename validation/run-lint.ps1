
$ErrorActionPreference = "Stop"

$workingFile = Join-Path $PSScriptRoot "..\output\practice-data-working.csv"

function Test-CsvLint {
    param([string]$FilePath)

    if (!(Test-Path $FilePath)) {
        throw "Input file is missing: $FilePath"
    }

    if ((Get-Item $FilePath).Length -eq 0) {
        throw "Input file is empty."
    }

    $data = @(Import-Csv $FilePath)

    if ($data.Count -eq 0) {
        throw "No data records found."
    }

    $requiredFields = @(
        "run_id",
        "stage",
        "status",
        "duration_seconds",
        "version"
    )

    $headers = @(
        (Get-Content $FilePath -TotalCount 1) -split ","
    )

    foreach ($field in $requiredFields) {
        if ($field -notin $headers) {
            throw "Missing required column: $field"
        }
    }

    $seenIds = @{}

    foreach ($row in $data) {
        foreach ($field in $requiredFields) {
            if ([string]::IsNullOrWhiteSpace([string]$row.$field)) {
                throw "Empty required field: $field"
            }
        }

        if ($seenIds.ContainsKey($row.run_id)) {
            throw "Duplicate run_id: $($row.run_id)"
        }

        $seenIds[$row.run_id] = $true

        if ([string]$row.duration_seconds -notmatch '^\d+$') {
            throw "Invalid duration_seconds for $($row.run_id)"
        }
    }

    Write-Host "LINT PASSED: $($data.Count) records checked."
}

Test-CsvLint -FilePath $workingFile
