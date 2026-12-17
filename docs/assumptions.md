# Input Assumptions – Task 01

## Project
SWYNEX DevOps Internship – Task 01: Set Up Repository Workflow

## Input Files
- practice-data.csv
- data-dictionary.csv
- mock-input.json
- validation-template.csv

## Dataset Information
- Total records: 24
- Total fields: 5
- Data type: CSV
- Dataset classification: Synthetic practice data

## Field Assumptions

| Field | Assumption |
|---|---|
| run_id | Preserve as text; synthetic identifier. |
| stage | Preserve as text; fictional practice value. |
| status | Preserve as text; fictional practice value. |
| duration_seconds | Numeric duration measured in seconds. |
| version | Preserve as text; fictional practice value. |

## Processing Rules
1. Preserve the original input file.
2. Perform processing on a separate working copy.
3. Do not silently replace missing values.
4. Preserve the original field names and units.
5. Document validation results and evidence.

## Initial Validation Constraints
- Required fields must not be empty.
- run_id must be treated as text.
- duration_seconds must be a non-negative whole number.

These are documented technical validation assumptions for this exercise, not business rules supplied by the data dictionary.

## Limitations
- The dataset is fictional and does not represent a real production system.
- No production integrations are included.
- Business rules for stage and status combinations have not been supplied.
- Release protection will be demonstrated in the repository workflow.

## Working Environment
- Operating system: Windows
- Editor: Visual Studio Code
- Version control: Git
- Working environment: Local repository