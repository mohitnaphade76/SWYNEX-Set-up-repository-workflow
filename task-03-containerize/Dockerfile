FROM python:3.12-slim

ENV INPUT_FILE=/app/data/practice-data.csv
ENV OUTPUT_FILE=/app/output/practice-data-working.csv

WORKDIR /app

RUN useradd --create-home --uid 10001 appuser \
    && mkdir -p /app/output \
    && chown -R appuser:appuser /app

COPY app/process_data.py /app/process_data.py

USER appuser

CMD ["python", "/app/process_data.py"]