FROM python:3.10-slim

# Set working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    python3-dev \
    && rm -rf /var/lib/apt/lists/*

# Copy project files
COPY . .

# Upgrade pip and install wheel
RUN python -m pip install --upgrade pip wheel

# Install compatible NumPy and setuptools versions
RUN python -m pip install \
    numpy==1.26.4 \
    setuptools==69.5.1

# Create dependency constraints
RUN echo "numpy==1.26.4" > /tmp/constraints.txt && \
    echo "setuptools==69.5.1" >> /tmp/constraints.txt

# Install project requirements
RUN python -m pip install \
    -c /tmp/constraints.txt \
    -r requirements.txt

# Build and install spaCy
RUN python -m pip install \
    --no-build-isolation \
    --no-deps \
    --editable .

# Verify spaCy installation
RUN python -c "import spacy; print('spaCy version:', spacy.__version__)"

# Default container command
CMD ["python", "-c", "import spacy; print('spaCy Docker container running:', spacy.__version__)"]