#!/bin/bash
set -e

mkdir -p ~/.copilot
mkdir -p ~/.agents

exec docker run --rm -it \
  -v ~/.copilot:/home/ubuntu/.copilot \
  -v ~/.agents:/home/ubuntu/.agents \
  -v $(pwd):/workspace/$(basename $(pwd)) \
  -w /workspace/$(basename $(pwd)) \
  --shm-size=2gb \
  ghcr.io/rikublock/copilot:latest
