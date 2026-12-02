#!/bin/bash
set -e

mkdir -p ~/.claude
mkdir -p ~/.agents

exec docker run --rm -it \
  -v ~/.claude:/home/ubuntu/.claude \
  -v ~/.agents:/home/ubuntu/.agents \
  -v $(pwd):/workspace/$(basename $(pwd)) \
  -w /workspace/$(basename $(pwd)) \
  --shm-size=2gb \
  ghcr.io/rikublock/claude:latest
