# MemMachine Production Dockerfile
# Installs from PyPI package instead of building from source
FROM python:3.12-slim-trixie

# Update system packages for security
RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Upgrade pip to latest version
RUN python -m pip install --upgrade pip

# Set working directory
WORKDIR /app

# GPU support argument (default: CPU only)
ARG GPU="false"

# Install MemMachine from PyPI
# - CPU version: memmachine
# - GPU version: memmachine[gpu] (includes sentence-transformers)
RUN if [ "$GPU" = "true" ]; then \
        echo "Installing MemMachine with GPU support..." && \
        pip install --no-cache-dir "memmachine[gpu]"; \
    else \
        echo "Installing MemMachine (CPU only)..." && \
        pip install --no-cache-dir memmachine; \
    fi

# Download required NLTK data
RUN python -c "import nltk; nltk.download('punkt_tab'); nltk.download('stopwords')"

# Expose the default port
EXPOSE 8080

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD curl -f http://localhost:8080/health || exit 1

# Run schema sync and start server
CMD ["sh", "-c", "memmachine-sync-profile-schema && memmachine-server"]
