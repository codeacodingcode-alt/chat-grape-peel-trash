#!/usr/bin/env bash
set -euo pipefail

# llama.cpp invokes glslc. Ubuntu's runner offers glslangValidator instead.
# Translate the subset of glslc flags used for compute-shader generation.
args=(-V -S comp)
for arg in "$@"; do
  case "$arg" in
    -fshader-stage=compute) ;;
    --target-env=vulkan*) args+=(--target-env "${arg#--target-env=}") ;;
    -O) ;;
    *) args+=("$arg") ;;
  esac
done
exec glslangValidator "${args[@]}"

