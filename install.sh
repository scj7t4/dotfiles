#!/bin/sh
# Entry point for devcontainer "dotfiles" support (and handy on any new box).
# VS Code / devcontainer CLI clone this repo (default ~/dotfiles) and run this.
#
# Ensures chezmoi is available (pinned version, installed to ~/.local/bin only
# if none is on PATH), then applies this repo as the chezmoi source directory.
set -eu

CHEZMOI_VERSION=${CHEZMOI_VERSION:-2.75.0}   # keep in sync with .devcontainer/Dockerfile
BIN_DIR=$HOME/.local/bin
SOURCE_DIR=$(cd "$(dirname "$0")" && pwd)

export PATH="$BIN_DIR:$PATH"

if ! command -v chezmoi >/dev/null 2>&1; then
  echo "install.sh: installing chezmoi v$CHEZMOI_VERSION to $BIN_DIR"
  if command -v curl >/dev/null 2>&1; then
    fetch() { curl -fsSL "$1"; }
  elif command -v wget >/dev/null 2>&1; then
    fetch() { wget -qO- "$1"; }
  else
    echo "install.sh: need curl or wget to install chezmoi" >&2
    exit 1
  fi
  sh -c "$(fetch https://get.chezmoi.io)" -- -b "$BIN_DIR" -t "v$CHEZMOI_VERSION"
fi

# --force: there is no TTY to answer prompts, and the container's stock
# ~/.zshrc / ~/.bashrc are meant to be replaced.
chezmoi init --apply --force --source "$SOURCE_DIR"
echo "install.sh: dotfiles applied from $SOURCE_DIR"
