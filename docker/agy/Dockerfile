FROM ghcr.io/rikublock/agent-base:latest

ARG VERSION

ENV AGY_CLI_DISABLE_AUTO_UPDATE=true

RUN set -eu; \
  case "$(dpkg --print-architecture)" in \
    amd64) ARCH=x64 ;; \
    arm64) ARCH=arm64 ;; \
    *) echo "Unsupported architecture" >&2; exit 1 ;; \
  esac; \
  TMP=$(mktemp -d); \
  curl -fsSL --retry 3 \
    "https://github.com/google-antigravity/antigravity-cli/releases/download/${VERSION}/agy_cli_linux_${ARCH}.tar.gz" \
    -o "$TMP/agy.tar.gz"; \
  tar -xzf "$TMP/agy.tar.gz" -C "$TMP"; \
  install -m 0755 "$TMP/antigravity" /usr/local/bin/agy; \
  rm -rf "$TMP"

RUN npm install -g chrome-devtools-mcp@latest \
  && npm cache clean --force

USER ubuntu
