#!/usr/bin/env bash
# Install the `osint` CLI on your machine.
#
#   git clone https://github.com/osint-platform/osint-platform
#   cd osint-platform
#   ./install.sh
#
# The core has ZERO third-party dependencies, so this is fast. It prefers pipx
# (isolated, recommended), and falls back to a per-user pip install.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
EXTRAS="${1:-}"            # e.g. ./install.sh all  -> installs optional extras
SPEC="$HERE"
[ -n "$EXTRAS" ] && SPEC="${HERE}[${EXTRAS}]"

say() { printf '\033[36m%s\033[0m\n' "$*"; }
warn() { printf '\033[33m%s\033[0m\n' "$*"; }

if ! command -v python3 >/dev/null 2>&1; then
  warn "Python 3.10+ is required but 'python3' was not found."
  warn "Install Python first:  https://www.python.org/downloads/  (or 'brew install python')"
  exit 1
fi

say "Installing osint-platform from ${HERE} ..."

if command -v pipx >/dev/null 2>&1; then
  pipx install --force "$SPEC"
  say "Installed with pipx."
else
  warn "pipx not found — using 'pip install --user' instead."
  warn "(For an isolated install:  python3 -m pip install --user pipx && pipx ensurepath)"
  python3 -m pip install --user --upgrade "$SPEC"
fi

echo
if command -v osint >/dev/null 2>&1; then
  say "Done!  $(osint version)"
  echo
  echo "Get started:"
  echo "  osint help"
  echo "  osint investigate example.com"
else
  warn "Installed, but 'osint' isn't on your PATH yet."
  warn "Add your user bin to PATH (then restart your shell), e.g.:"
  echo  '  export PATH="$HOME/.local/bin:$PATH"'
  echo
  echo "Then run:  osint help"
fi
