FROM python:3.12-slim

WORKDIR /app

RUN useradd --create-home --uid 10001 appuser \
    && mkdir -p /app/output \
    && chown -R appuser:appuser /app/output

COPY app/process_data.py /app/process_data.py
COPY data/ /app/data/

ENV INPUT_FILE=/app/data/practice-data.csv
ENV OUTPUT_FILE=/app/output/practice-data-working.csv

USER appuser

CMD ["python", "/app/process_data.py"]
