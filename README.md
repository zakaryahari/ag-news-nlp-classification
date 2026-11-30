# AG News NLP Classification

Team project: classify news into World, Sports, Business and Sci/Tech using NLP, RNN, LSTM and GRU. Streamlit and Docker provide an interactive final application and a shared development environment.

## Prerequisites

- Git and Docker Desktop (Linux containers; WSL 2 recommended on Windows), or Docker Engine with Compose v2 on Linux.
- Internet access for the first build and dataset download.
- CPU-only TensorFlow; Linux x86-64 with AVX is the intended platform. GPU training can be done separately (e.g. Colab).

## Start development

From the repository root:

```sh
docker compose up -d --build notebook
docker compose logs notebook
```

Open `http://localhost:8888`. Copy the token from the logs into the login page, or open the localhost URL with the token. Never commit or share the token. Notebooks and other files persist in the local project folder.

Check installed packages and basic NLP/recurrent-layer operations:

```sh
docker compose exec notebook python scripts/check_env.py
```

## Run Streamlit

```sh
docker compose --profile app up -d --build
```

Visit `http://localhost:8501`. The starter app is only a placeholder and does not make predictions. Both services are bound to localhost. Each teammate runs a separate local instance.

## Stop or rebuild

```sh
docker compose --profile app down
docker compose up -d --build notebook
```

The named volume `nlp-cache` persists Hugging Face and Gensim downloads. Avoid `down -v` unless you intend to remove that cache. The direct Python dependencies are pinned, but transitive packages are not fully locked. If exact reproducibility is required, generate and commit a lock file after a successful build.

## Project layout

- `notebooks/` — exploration, preprocessing, representations and experiments
- `src/` — reusable preprocessing, training and prediction code
- `models/` — trained model files (ignored by Git by default)
- `artifacts/` — vocabulary and label mapping, configs
- `reports/` — metrics and documentation
- `data/` — local data (ignored by Git)
- `app.py` — Streamlit entry point

## Project workflow

1. Explore AG News, normalize text, compare tokenization and preprocessing.
2. Compare One-Hot, BoW, TF-IDF, Word2Vec and GloVe; prepare sequences.
3. Train and evaluate SimpleRNN.
4. Train LSTM and GRU, compare validation results and select a model; evaluate on the held-out test set.
5. Save the model and preprocessing configuration, integrate Streamlit, test Docker.

Fit vocabularies/vectorizers only on training data. Reuse the exact preprocessing and class mapping at inference time. Do not commit large data, trained weights or secrets; use a shared artifact location or Git LFS if agreed by the team. For a standalone deployment, place the final model and necessary preprocessing artifacts in the build context before building the image.

## Collaborate

Create a feature branch, commit your changes, push it and open a pull request. Avoid simultaneously editing the same notebook. Keep dependencies in `requirements.txt`; rebuild after changes. Use relative paths (the container root is `/workspace`).
