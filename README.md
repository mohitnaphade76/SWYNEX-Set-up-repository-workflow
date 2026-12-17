# SWYNEX DevOps Internship – Task 01

## Project Overview
This project demonstrates a local Git repository workflow for a simulated DevOps delivery pipeline.

## Tools Used
- Git for version control
- Visual Studio Code for editing
- PowerShell for validation
- CSV files for synthetic practice data

## Repository Structure
- `data/` – Original practice input, dictionary, mock input and validation template.
- `output/` – Separate working copy of the practice data.
- `validation/` – Validation script, test inputs and validation results.
- `docs/` – Assumptions, workflow diagram and submission checklist.

## Branch Workflow
- `main` – Stable branch.
- `develop` – Integration branch.
- `feature/task-01` – Task development branch.
- `release/v1.0` – Intended release branch.

Changes are developed on feature branches, reviewed, validated and then prepared for release.

## Validation
Three validation cases are included:
1. Normal input – expected to be accepted.
2. Empty input – expected to be rejected.
3. Constraint violation – expected to be rejected.

The validation script checks required fields and verifies that `duration_seconds` is a non-negative whole number.

## Input Assumptions
See `docs/assumptions.md` for field descriptions, technical assumptions and limitations.

## Workflow Diagram
See `docs/workflow-diagram.md`.

## Limitations
- All practice data is synthetic.
- Work is performed in a local repository.
- No production systems or real accounts are used.
- Branch protection is documented as an intended control; local Git alone does not enforce it.
