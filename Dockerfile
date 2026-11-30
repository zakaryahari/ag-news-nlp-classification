FROM python:3.11-slim-bookworm

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    NLTK_DATA=/usr/local/share/nltk_data \
    HF_HOME=/cache/huggingface \
    GENSIM_DATA_DIR=/cache/gensim \
    TF_CPP_MIN_LOG_LEVEL=2

WORKDIR /workspace

RUN apt-get update && apt-get install -y --no-install-recommends libgomp1 \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt && pip check

RUN python -c "import nltk; packages=['punkt','punkt_tab','stopwords','wordnet','omw-1.4','averaged_perceptron_tagger_eng']; assert all(nltk.download(p, download_dir='/usr/local/share/nltk_data', raise_on_error=True) for p in packages)"

RUN useradd --create-home --uid 1000 app \
    && mkdir -p /cache/huggingface /cache/gensim \
    && chown -R app:app /workspace /cache

COPY --chown=app:app . .
USER app

EXPOSE 8888 8501
CMD ["streamlit", "run", "app.py", "--server.address=0.0.0.0", "--server.port=8501"]
