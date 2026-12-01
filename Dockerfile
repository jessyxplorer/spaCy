```dockerfile
FROM python:3.10-slim

WORKDIR /app

RUN apt-get update && apt-get install -y \
    build-essential \
    python3-dev \
    && rm -rf /var/lib/apt/lists/*

COPY . .

RUN python -m pip install --upgrade pip wheel

RUN python -m pip install \
    numpy==1.26.4 \
    setuptools==69.5.1

RUN echo "numpy==1.26.4" > /tmp/constraints.txt && \
    echo "setuptools==69.5.1" >> /tmp/constraints.txt && \
    python -m pip install \
    -c /tmp/constraints.txt \
    -r requirements.txt

RUN python -m pip install \
    --no-build-isolation \
    --no-deps \
    --editable .

RUN python -c "import spacy; print(spacy.__version__)"

CMD ["python", "-c", "import spacy; print('spaCy Docker container running:', spacy.__version__)"]
```