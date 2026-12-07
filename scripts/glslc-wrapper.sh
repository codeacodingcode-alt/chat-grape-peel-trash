#!/usr/bin/env bash
set -euo pipefail

# llama.cpp invokes glslc. Ubuntu's runner offers glslangValidator instead.
# Translate the subset of glslc flags used for compute-shader generation.
args=(-V -S comp)
while [[ $# -gt 0 ]]; do
  arg="$1"
  shift
  case "$arg" in
    -fshader-stage=compute) ;;
    --target-env=vulkan*) args+=(--target-env "${arg#--target-env=}") ;;
    -O) ;;
    -MD) ;;
    -MF) shift ;;
    *) args+=("$arg") ;;
  esac
done
printf 'glslc wrapper: glslangValidator'
printf ' %q' "${args[@]}"
printf '\n'
glslangValidator "${args[@]}"
