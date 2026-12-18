import csv
import os
import sys
from pathlib import Path

REQUIRED_FIELDS = [
    "run_id",
    "stage",
    "status",
    "duration_seconds",
    "version",
]

INPUT_FILE = os.getenv("INPUT_FILE", "/app/data/practice-data.csv")
OUTPUT_FILE = os.getenv("OUTPUT_FILE", "/app/output/practice-data-working.csv")


def main():
    input_path = Path(INPUT_FILE)
    output_path = Path(OUTPUT_FILE)

    if not input_path.is_file():
        raise ValueError(f"Input file not found: {input_path}")

    with input_path.open("r", newline="", encoding="utf-8-sig") as file:
        reader = csv.DictReader(file)

        if not reader.fieldnames:
            raise ValueError("Input CSV is empty or has no header.")

        missing_fields = [
            field for field in REQUIRED_FIELDS
            if field not in reader.fieldnames
        ]

        if missing_fields:
            raise ValueError(
                f"Missing required columns: {', '.join(missing_fields)}"
            )

        rows = list(reader)

    if not rows:
        raise ValueError("Input CSV contains no data records.")

    for row_number, row in enumerate(rows, start=2):
        value = row["duration_seconds"]

        try:
            duration = int(value)
        except (TypeError, ValueError):
            raise ValueError(
                f"Row {row_number}: duration_seconds must be an integer."
            )

        if duration < 0:
            raise ValueError(
                f"Row {row_number}: duration_seconds cannot be negative."
            )

    output_path.parent.mkdir(parents=True, exist_ok=True)

    with output_path.open("w", newline="", encoding="utf-8") as file:
        writer = csv.DictWriter(
            file,
            fieldnames=reader.fieldnames
        )
        writer.writeheader()
        writer.writerows(rows)

    print(f"SUCCESS: Validated and processed {len(rows)} records.")
    print(f"Output written to: {output_path}")


if __name__ == "__main__":
    try:
        main()
    except (ValueError, OSError) as error:
        print(f"ERROR: {error}", file=sys.stderr)
        sys.exit(1)
