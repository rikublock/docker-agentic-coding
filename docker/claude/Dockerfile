FROM ghcr.io/rikublock/agent-base:latest


ARG VERSION

# Install claude-code from npm globally
RUN set -eu; \
  npm install -g \
  @anthropic-ai/claude-code@${VERSION} \
  chrome-devtools-mcp@latest \
  && npm cache clean --force

USER ubuntu
