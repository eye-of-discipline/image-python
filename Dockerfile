FROM python:3.12-slim-bookworm

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    git \
    gnupg2 \
    jq \
    lsb-release \
    openssh-client \
    python-is-python3 \
    python3 \
    python3-jinja2 \
    python3-pip \
    python3-setuptools \
    python3-venv \
    shellcheck \
    software-properties-common \
    yq \
    && rm -rf /var/lib/apt/lists/*

# Install Python dependencies
RUN pip install --no-cache-dir \
    yamllint \
    && ln -s /usr/local/bin/yamllint /usr/local/bin/yamlint

# Create workspace directories
RUN mkdir -p /app/src

# Default command
CMD ["python", "--version"]
