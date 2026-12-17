$ErrorActionPreference = "Stop"

$workingFile = Join-Path $PSScriptRoot "..\output\practice-data-working.csv"
$testFolder = Join-Path $PSScriptRoot "test-inputs"

New-Item -ItemType Directory -Path $testFolder -Force | Out-Null

# Create an empty test file
$emptyFile = Join-Path $testFolder "empty-input.csv"
[System.IO.File]::WriteAllText($emptyFile, "")

# Create a separate test file with an invalid duration
$violationFile = Join-Path $testFolder "constraint-violation.csv"
$rows = @(Import-Csv $workingFile)
$rows[0].duration_seconds = "-5"
$rows | Export-Csv $violationFile -NoTypeInformation

# Function to validate a CSV file
function Test-InputFile {
    param([string]$FilePath)

    if (!(Test-Path $FilePath) -or (Get-Item $FilePath).Length -eq 0) {
        return [pscustomobject]@{
            Accepted = $false
            RowCount = 0
            Reason = "Input file is empty or missing"
        }
    }

    $data = @(Import-Csv $FilePath)

    if ($data.Count -eq 0) {
        return [pscustomobject]@{
            Accepted = $false
            RowCount = 0
            Reason = "No data records found"
        }
    }

    $requiredFields = @(
        "run_id",
        "stage",
        "status",
        "duration_seconds",
        "version"
    )

    $headers = @($data[0].PSObject.Properties.Name)

    foreach ($field in $requiredFields) {
        if ($field -notin $headers) {
            return [pscustomobject]@{
                Accepted = $false
                RowCount = $data.Count
                Reason = "Missing required column: $field"
            }
        }
    }

    foreach ($row in $data) {
        foreach ($field in $requiredFields) {
            if ([string]::IsNullOrWhiteSpace([string]$row.$field)) {
                return [pscustomobject]@{
                    Accepted = $false
                    RowCount = $data.Count
                    Reason = "Empty required field: $field"
                }
            }
        }

        $duration = [string]$row.duration_seconds

        if ($duration -notmatch '^\d+$') {
            return [pscustomobject]@{
                Accepted = $false
                RowCount = $data.Count
                Reason = "duration_seconds must be a non-negative whole number"
            }
        }
    }

    return [pscustomobject]@{
        Accepted = $true
        RowCount = $data.Count
        Reason = "All validation checks passed"
    }
}

# Run the three test cases
$tests = @(
    @{
        Id = "T01"
        Name = "Normal input"
        File = $workingFile
        Expected = $true
    },
    @{
        Id = "T02"
        Name = "Missing or empty input"
        File = $emptyFile
        Expected = $false
    },
    @{
        Id = "T03"
        Name = "Constraint violation"
        File = $violationFile
        Expected = $false
    }
)

$results = foreach ($test in $tests) {
    $actual = Test-InputFile -FilePath $test.File

    $expectedText = if ($test.Expected) { "Accepted" } else { "Rejected" }
    $observedText = if ($actual.Accepted) { "Accepted" } else { "Rejected" }

    [pscustomobject]@{
        test_id = $test.Id
        test_case = $test.Name
        expected = $expectedText
        observed = "$observedText - $($actual.Reason)"
        pass_fail = if ($actual.Accepted -eq $test.Expected) { "PASS" } else { "FAIL" }
        evidence = "Rows checked: $($actual.RowCount); File: $($test.File)"
    }
}

# Save the validation results
$results | Export-Csv (Join-Path $PSScriptRoot "validation-results.csv") -NoTypeInformation

# Display the results
$results | Format-Table -AutoSize

Write-Host "Validation results saved in validation\validation-results.csv"