# SWYNEX DevOps Internship — Task 2: Build CI Tests

## 1. Project Overview

This project implements a local Continuous Integration (CI) pipeline for a fictional delivery workflow using synthetic practice data.

The pipeline runs two gates:
1. **Lint gate** — checks the working CSV file for required columns, empty fields, duplicate run IDs, and valid duration values.
2. **Validation gate** — runs normal-input, empty-input, and constraint-violation test cases.

The pipeline runs locally using PowerShell. It does not connect to production systems or external CI services.

## 2. Tools Used

- Visual Studio Code
- Windows PowerShell
- CSV files for practice input and validation results
- YAML for the CI configuration

## 3. Input and Output Files

| File | Purpose |
|---|---|
| `data/practice-data.csv` | Original synthetic input |
| `data/data-dictionary.csv` | Field definitions |
| `data/mock-input.json` | Synthetic JSON input |
| `output/practice-data-working.csv` | Working copy used by the pipeline |
| `validation/validation-results.csv` | Recorded validation results |
| `ci/run-ci.ps1` | Local CI runner |
| `ci/ci-config.yml` | CI stage configuration |

The original input is preserved separately from the working copy.

## 4. Validation Rules and Assumptions

The working data contains 24 records and five fields:

- `run_id`
- `stage`
- `status`
- `duration_seconds`
- `version`

The validation checks require all five fields to be present and non-empty. The `run_id` must be unique, and `duration_seconds` must be a non-negative whole number.

The supplied data dictionary does not define allowed values for `stage` or `status`. Therefore, no additional allowed-value rules were assumed.

The constraint-violation test uses a synthetic negative duration value.

## 5. Validation Results

| Test ID | Test Case | Expected | Observed | Result |
|---|---|---|---|---|
| T01 | Normal input | Accepted | Accepted | PASS |
| T02 | Missing or empty input | Rejected | Rejected | PASS |
| T03 | Constraint violation | Rejected | Rejected | PASS |

The normal-input test checked 24 records. The empty-input test used an empty CSV file. The constraint test confirmed that a negative duration was rejected.

## 6. CI Execution

Run the pipeline from the project root using:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\ci\run-ci.ps1
```

The observed terminal output confirmed:

- Lint passed: 24 records checked.
- All three validation cases passed.
- Overall result: `CI PASSED`.

Validation results are saved in `validation/validation-results.csv`.

## 7. Limitations

- This is a local practice pipeline, not a hosted CI service.
- The pipeline uses synthetic sample data only.
- No production systems, real accounts, credentials, or external services are used.
- The validation rules are limited to the documented checks; no undocumented business rules are assumed.
- The YAML file documents the stages; the PowerShell runner executes them.

## 8. Conclusion

The local CI pipeline successfully executed the lint and validation gates against the supplied synthetic practice data. All three validation cases matched their expected outcomes, and the results were recorded for review.