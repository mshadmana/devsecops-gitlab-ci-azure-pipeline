# Vulnerable Dockerfile - For Educational Purposes
FROM python:3.9

# Running as root (vulnerability)

RUN apt-get update && apt-get install -y \
    curl wget vim net-tools telnet \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY src/ ./src/

EXPOSE 5000
CMD python src/vulnerable_app.py
