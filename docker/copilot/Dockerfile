FROM ghcr.io/rikublock/agent-base:latest

ARG VERSION

# Install copilot from npm globally
RUN set -eu; \
  npm install -g \
  @github/copilot@${VERSION} \
  chrome-devtools-mcp@latest \
  && npm cache clean --force

USER ubuntu
