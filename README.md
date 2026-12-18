# SWYNEX DevOps Internship – Tasks 01 and 02

## Project Overview

This project demonstrates a local Git repository workflow and a local Continuous Integration (CI) pipeline for a simulated DevOps delivery process.

All practice data is synthetic. No production systems or real accounts are used.

## Tools Used

- Git for version control
- Visual Studio Code for editing
- Windows PowerShell for scripts and validation
- CSV and JSON files for synthetic practice data
- YAML for CI pipeline configuration

## Repository Structure

- `data/` – Original practice input, data dictionary, mock input and validation template.
- `output/` – Separate working copy of the practice data.
- `validation/` – Lint script, validation script, test inputs and validation results.
- `ci/` – Local CI runner and CI configuration.
- `docs/` – Assumptions, workflow diagram, submission checklist and Task 2 report.
- `evidence/` – Validation and CI execution evidence.

## Task 01 – Repository Workflow

### Branch Workflow

- `main` – Stable branch.
- `develop` – Integration branch.
- `feature/task-01` – Task development branch.
- `release/v1.0` – Intended release branch.

Changes are developed on feature branches, reviewed, validated and then prepared for release.

Branch protection is documented as an intended control; local Git alone does not enforce remote branch protection.

### Validation

Three validation cases are included:

1. Normal input – expected to be accepted.
2. Empty input – expected to be rejected.
3. Constraint violation – expected to be rejected.

The validation script checks required fields and verifies that `duration_seconds` is a non-negative whole number.

### Task 01 Documentation

- Assumptions: `docs/assumptions.md`
- Workflow diagram: `docs/workflow-diagram.md`

## Task 02 – Build CI Tests

### Objective

Build a local CI pipeline that runs lint and validation gates against the synthetic practice data.

### CI Pipeline Stages

1. **Lint gate:** Checks required columns, empty fields, duplicate `run_id` values and non-negative whole-number durations.
2. **Validation gate:** Runs normal-input, empty-input and constraint-violation test cases.

### CI Configuration

- `ci/ci-config.yml` – Documents the local CI stages and acceptance conditions.
- `ci/run-ci.ps1` – Executes the lint and validation gates.

### Run the Pipeline

From the project root, execute:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\ci\run-ci.ps1
```

### Observed Results

The recorded local execution showed:

- Lint passed: 24 records checked.
- T01 Normal input: PASS.
- T02 Missing or empty input: PASS.
- T03 Constraint violation: PASS.
- Overall result: `CI PASSED`.

### Task 02 Report and Evidence

- Detailed report: `docs/task-02-ci-report.md`
- CI execution log: `evidence/task-02-ci-run.txt`
- Validation results: `validation/validation-results.csv`

## Input Assumptions

The practice data contains 24 records and five fields:

- `run_id`
- `stage`
- `status`
- `duration_seconds`
- `version`

See `data/data-dictionary.csv` and `docs/assumptions.md` for field descriptions and assumptions.

The original input is preserved separately from the working copy. No undocumented allowed-value rules are assumed for `stage` or `status`.

## Limitations

- All practice data is synthetic.
- Work is performed in a local repository and sandbox environment.
- The CI pipeline is a local PowerShell implementation, not a hosted CI service.
- The YAML file documents the pipeline configuration; the PowerShell runner executes the stages.
- No production systems, real accounts, credentials or external services are used.