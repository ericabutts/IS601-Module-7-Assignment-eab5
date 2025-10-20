FROM python:3.12-slim-bullseye

WORKDIR /app

# Copy requirements and install dependencies
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt && \
    useradd -m myuser && \
    mkdir logs qr_codes && \
    chown myuser:myuser logs qr_codes

# Copy rest of application code and set ownership to 'myuser'
COPY --chown=myuser:myuser . .

# Switch to non-root user
USER myuser

# Run the application
ENTRYPOINT ["python", "main.py"]
CMD ["--url", "https://github.com/ericabutts"]
