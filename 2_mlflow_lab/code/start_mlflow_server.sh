#!/usr/bin/env bash
# Start one local MLflow Tracking Server for the whole Basic MLflow Lab.
set -euo pipefail
cd "$(dirname "$0")/../.."
mkdir -p 2_mlflow_lab/artifacts
if ! python -c "import mlflow" >/dev/null 2>&1; then
  echo "Activate .venv11 and run: python -m pip install -r 2_mlflow_lab/requirements-mlflow.txt" >&2
  exit 1
fi
exec python -m mlflow server \
  --backend-store-uri "sqlite:///$(pwd)/2_mlflow_lab/mlflow.db" \
  --artifacts-destination "$(pwd)/2_mlflow_lab/artifacts" \
  --host 0.0.0.0 --port 5000 --allowed-hosts "16.176.166.211:5000,localhost:*,127.0.0.1:*" --cors-allowed-origins "http://16.176.166.211:5000"
