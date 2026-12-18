# Task 03 – Containerize Demo

## Project Overview

This project demonstrates how to containerize a Python data-validation application using Docker.

The application processes fictional synthetic practice data supplied with the SWYNEX DevOps Internship assignment.

## Input Files

The project uses the following supplied files:

- `data/practice-data.csv` – Original synthetic practice dataset containing 24 records.
- `data/data-dictionary.csv` – Describes the five input fields and their meanings.
- `data/mock-input.json` – Synthetic JSON practice input.
- `data/validation-template.csv` – Template for recording validation results.

All supplied data is fictional and used only for learning purposes.

## Validation Rules

The application checks:

1. All five required CSV columns are present.
2. The input contains at least one data record.
3. `duration_seconds` contains a non-negative integer.

The non-negative duration rule is an implementation assumption for this demonstration. No fixed allowed values are imposed on `stage`, `status`, or `version`.

The original input file is preserved. Validated records are written to a separate output file.

## Docker Configuration

- Base image: Python 3.12 Slim
- Container user: `appuser` (non-root user)
- Input environment variable: `INPUT_FILE`
- Output environment variable: `OUTPUT_FILE`
- Default input: `/app/data/practice-data.csv`
- Default output: `/app/output/practice-data-working.csv`

The container runs the Python application as the non-root user.

## Build and Run

Prerequisite: Docker Desktop must be installed and running.

Open PowerShell in the `task-03-containerize` directory.

Build the Docker image:

```powershell
docker build -t swynex-task03:local .