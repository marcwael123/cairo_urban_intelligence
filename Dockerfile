FROM python:3.11-slim

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends build-essential && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY source_code.py .
COPY csvFiles/ ./csvFiles/

RUN mkdir -p .streamlit && printf '[server]\nheadless = true\nenableCORS = false\nenableXsrfProtection = false\n' > .streamlit/config.toml

EXPOSE 8501

CMD streamlit run source_code.py --server.port=${PORT:-8501} --server.address=0.0.0.0
