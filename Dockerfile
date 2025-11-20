FROM python:3.11-slim

# Install system dependencies
RUN apt-get update && apt-get install -y \
    libaio1t64 \
    wget \
    unzip \
    && rm -rf /var/lib/apt/lists/* \
    && ln -s /usr/lib/x86_64-linux-gnu/libaio.so.1t64 /usr/lib/x86_64-linux-gnu/libaio.so.1

# Install Oracle Instant Client and SQL*Plus
WORKDIR /opt/oracle
RUN wget https://download.oracle.com/otn_software/linux/instantclient/2113000/instantclient-basic-linux.x64-21.13.0.0.0dbru.zip \
    && wget https://download.oracle.com/otn_software/linux/instantclient/2113000/instantclient-sqlplus-linux.x64-21.13.0.0.0dbru.zip \
    && unzip instantclient-basic-linux.x64-21.13.0.0.0dbru.zip \
    && unzip instantclient-sqlplus-linux.x64-21.13.0.0.0dbru.zip \
    && rm *.zip

# Set environment variables
ENV LD_LIBRARY_PATH=/opt/oracle/instantclient_21_13
ENV PATH=$PATH:/opt/oracle/instantclient_21_13

# Set up application
WORKDIR /app
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY . .

# Default command
CMD ["python", "manage_apex_app.py", "--help"]
