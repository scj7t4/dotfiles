FROM mcr.microsoft.com/devcontainers/base:trixie

USER vscode

RUN curl -fsSL https://claude.ai/install.sh | bash

# chezmoi, pinned; installed to ~/.local/bin (on PATH via the zshrc).
ARG CHEZMOI_VERSION=2.75.0
RUN sh -c "$(curl -fsSL https://get.chezmoi.io)" -- -b /home/vscode/.local/bin -t "v${CHEZMOI_VERSION}"
