#!/bin/bash
set -e

mkdir -p ~/.gemini
mkdir -p ~/.agents

exec docker run --rm -it \
  -v ~/.gemini:/home/ubuntu/.gemini \
  -v ~/.agents:/home/ubuntu/.agents \
  -v $(pwd):/workspace/$(basename $(pwd)) \
  -w /workspace/$(basename $(pwd)) \
  --shm-size=2gb \
  ghcr.io/rikublock/agy:latest
