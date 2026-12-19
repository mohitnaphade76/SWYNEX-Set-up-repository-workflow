# Task 04 - Validate Deployment and Rollback

## 1. Project Overview
This project demonstrates input validation using Docker and a simulated deployment rollback using local configuration files.

All data is synthetic and used for internship practice.

## 2. Tools Used
- Windows PowerShell
- Docker Desktop
- Python 3.12
- CSV and ENV configuration files
- Git for version control

## 3. Project Inputs
- `data/practice-data.csv` - Original synthetic dataset containing 24 records.
- `data/data-dictionary.csv` - Field definitions and units.
- `data/tests/empty-input.csv` - Empty-input test case.
- `data/tests/constraint-violation.csv` - Synthetic negative-duration test case.
- `output/practice-data-working.csv` - Processed output.

The dataset fields are run_id, stage, status, duration_seconds and version.

## 4. Input Validation Process
1. Built the Docker image using the supplied Python validation script.
2. Ran the normal input test.
3. Ran the empty-input test.
4. Ran the negative-duration constraint test.
5. Saved the observed results in `logs/input-validation.log`.

## 5. Deployment and Rollback Process
1. Created Version 1.0 as the stable baseline.
2. Created Version 2.0 with an unhealthy status for simulation.
3. Ran a local configuration health check.
4. Recorded the failed health check.
5. Restored Version 1.0 as the active deployment configuration.
6. Verified that the active configuration was stable and healthy.

## 6. Validation Results
Four test cases are documented in `validation/validation-results.csv`.

- T01: Normal input - 24 records processed.
- T02: Empty input - rejected.
- T03: Constraint violation - negative duration rejected.
- T04: Rollback verification - Version 1.0 restored.

## 7. Evidence Files
- `logs/input-validation.log`
- `logs/deployment-validation.log`
- `logs/rollback.log`
- `deployments/active-deployment.env`
- `validation/validation-results.csv`

## 8. Assumptions
- All records and deployment versions are synthetic.
- Version 1.0 represents the previous known-good configuration.
- Version 2.0 represents a simulated unhealthy deployment.
- Negative duration values are invalid.
- The rollback restores the previous deployment configuration.

## 9. Limitations
- Deployment rollback is a local configuration-file simulation, not a live application or container rollback.
- Health status is simulated through ENV configuration files.
- No production environment, real accounts or customer data were used.

## 10. Reproduction
1. Install and start Docker Desktop.
2. Build the image:
   `docker build -t swynex-task04:local .\task-04-deployment-rollback`
3. Run the normal, empty-input and constraint-violation tests using the commands documented in the workflow.
4. Review the output, validation CSV and evidence logs.
5. Review the deployment configuration and rollback evidence.
