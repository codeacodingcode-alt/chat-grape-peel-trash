#!/usr/bin/env bash
set -euo pipefail

# Qwen's official GGUF repository.  This runs only on the CI builder; the
# installed Android app reads the copied file locally and makes no AI API call.
MODEL_REPO="Qwen/Qwen2.5-1.5B-Instruct-GGUF"
MODEL_FILE="qwen2.5-1.5b-instruct-q4_k_m.gguf"
DESTINATION="app/src/main/assets/models/${MODEL_FILE}"

mkdir -p "$(dirname "$DESTINATION")"
python - <<PY
from huggingface_hub import hf_hub_download
path = hf_hub_download(repo_id="${MODEL_REPO}", filename="${MODEL_FILE}")
import shutil
shutil.copy2(path, "${DESTINATION}")
PY

test -s "$DESTINATION"
echo "Bundled offline model: $DESTINATION"

