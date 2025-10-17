#!/bin/bash
set -e

# Update packages
apt-get update -y
apt-get upgrade -y

# Install Python 3.12.2
apt-get install -y software-properties-common
add-apt-repository -y ppa:deadsnakes/ppa
apt-get update -y
apt-get install -y python3.12 python3.12-venv python3.12-distutils python3-pip git openjdk-11-jdk curl

# Upgrade pip
python3.12 -m pip install --upgrade pip

# Create app directory
mkdir -p /home/ubuntu/app
cd /home/ubuntu/app

# Copy application files from Terraform module
echo "${APP_PY}" > app.py
echo "${REQUIREMENTS_TXT}" > requirements.txt
echo "${LIQUIBASE_PROPERTIES}" > liquibase.properties
echo "${CHANGELOG}" > 001.xml

# Install Python dependencies
python3.12 -m pip install -r requirements.txt

# Install Liquibase
curl -L https://github.com/liquibase/liquibase/releases/download/v4.22.0/liquibase-4.22.0.tar.gz | tar -xz -C /opt
ln -s /opt/liquibase-4.22.0/liquibase /usr/local/bin/liquibase

# Run Liquibase migrations
liquibase --defaultsFile=liquibase.properties update

# Start FastAPI application in background
nohup python3.12 -m uvicorn app:app --host 0.0.0.0 --port 8000 &
