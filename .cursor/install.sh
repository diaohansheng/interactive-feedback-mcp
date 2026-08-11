#!/usr/bin/env bash
# Idempotent environment bootstrap for the Interactive Feedback MCP project.
# Installs the Qt/PySide6 system libraries, the uv package manager, and the
# project's Python dependencies (from uv.lock).
set -euo pipefail

# --- System libraries required by PySide6/Qt (xcb platform plugin) -----------
export DEBIAN_FRONTEND=noninteractive
sudo apt-get update -qq
sudo apt-get install -y --no-install-recommends \
  libegl1 libgl1 libglib2.0-0 libdbus-1-3 libxkbcommon0 libxkbcommon-x11-0 \
  libxcb1 libxcb-cursor0 libxcb-icccm4 libxcb-image0 libxcb-keysyms1 libxcb-randr0 \
  libxcb-render-util0 libxcb-render0 libxcb-shape0 libxcb-shm0 libxcb-sync1 libxcb-util1 \
  libxcb-xfixes0 libxcb-xinerama0 libxcb-xkb1 libxcb-glx0 libx11-xcb1 libxrender1 \
  libfontconfig1 libfreetype6 libxi6 libxext6 libsm6 fonts-noto-cjk

# --- uv package manager -------------------------------------------------------
if ! command -v uv >/dev/null 2>&1; then
  curl -LsSf https://astral.sh/uv/install.sh | sh
fi
# Make uv available in this non-login shell for the sync step below.
export PATH="$HOME/.local/bin:$PATH"

# --- Python dependencies ------------------------------------------------------
uv sync --frozen

echo "Interactive Feedback MCP environment ready."
