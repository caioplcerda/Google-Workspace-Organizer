#!/usr/bin/env bash
# setup.sh — Install and configure the Google Workspace CLI for google-organizer

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

info()  { echo -e "${GREEN}[setup]${NC} $1"; }
warn()  { echo -e "${YELLOW}[warn]${NC} $1"; }
error() { echo -e "${RED}[error]${NC} $1"; exit 1; }

# ── 1. Check Node.js ─────────────────────────────────────────────────────────
if ! command -v node &>/dev/null; then
  error "Node.js not found. Install it from https://nodejs.org and run this script again."
fi

NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
  error "Node.js >= 18 is required. Current version: $(node -v)"
fi

info "Found Node.js $(node -v)."

# ── 2. Install the gws CLI ───────────────────────────────────────────────────
if command -v gws &>/dev/null; then
  info "gws CLI already installed: $(gws --version 2>/dev/null || echo 'unknown version')"
else
  info "Installing @googleworkspace/cli globally..."
  npm install -g @googleworkspace/cli
  info "gws CLI installed."
fi

# ── 3. Check jq (used to process JSON output) ────────────────────────────────
if ! command -v jq &>/dev/null; then
  warn "jq not found. Recommended for processing gws output."
  if command -v brew &>/dev/null; then
    info "Installing jq via Homebrew..."
    brew install jq
  else
    warn "Install jq manually: https://jqlang.github.io/jq/download/"
  fi
else
  info "Found jq $(jq --version)."
fi

# ── 4. Authentication ────────────────────────────────────────────────────────
echo ""
info "Checking Google Workspace authentication..."

if gws auth status &>/dev/null; then
  info "Already authenticated."
else
  echo ""
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "  Google authentication setup"
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo ""
  echo "This will open your browser for OAuth authentication."
  echo "You will need a Google account and will be asked to grant:"
  echo "  • Gmail (read and modify)"
  echo "  • Calendar (read and modify)"
  echo "  • Drive (read and modify)"
  echo ""
  echo "These are broad read-write scopes. The plugin always asks before"
  echo "acting, but the token itself can do anything the scopes allow."
  echo ""
  read -r -p "Press ENTER to start authentication..."
  gws auth setup
  info "Authentication complete."
fi

# ── 5. Smoke test ────────────────────────────────────────────────────────────
# Uses the same invocation shape as the /gorg-* commands, so a pass here means
# those commands will work too.
echo ""
info "Testing the Gmail connection..."
if gws gmail users messages list --params '{"userId": "me", "maxResults": 1}' &>/dev/null; then
  info "Gmail connection: OK"
else
  warn "Could not reach Gmail. Check the granted permissions and re-run 'gws auth setup'."
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "  ${GREEN}Setup complete.${NC} Open this folder in Claude Code:"
echo "  claude ."
echo ""
echo "  Available commands:"
echo "    /gorg-status    — account overview"
echo "    /gorg-inbox     — organize Gmail"
echo "    /gorg-calendar  — organize Calendar"
echo "    /gorg-drive     — organize Drive"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
