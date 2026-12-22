
# Stage 1: Builder
FROM python:3.12-slim AS builder

WORKDIR /build

COPY requirements.txt .

RUN pip install --no-cache-dir --prefix=/install -r requirements.txt


# Stage 2: Production
FROM python:3.12-slim

# Create application user
RUN useradd --create-home appuser

WORKDIR /app

# Install Python dependencies
COPY --from=builder /install /usr/local

# Copy application code
COPY app ./app

# Create writable temporary directories
RUN mkdir -p /tmp /var/tmp /app/tmp \
    && chmod 1777 /tmp /var/tmp \
    && chown -R appuser:appuser /app

# Configure Python and Gunicorn temporary directories
ENV TMPDIR=/tmp
ENV TEMP=/tmp
ENV TMP=/tmp

# Run application as non-root user
USER appuser

EXPOSE 8000

CMD ["gunicorn", "--worker-tmp-dir", "/tmp", "-b", "0.0.0.0:8000", "app.main:app"]

