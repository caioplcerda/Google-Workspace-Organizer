#!/usr/bin/env bash
# setup.sh — Instala e configura o Google Workspace CLI para o google-organizer

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

info()    { echo -e "${GREEN}[setup]${NC} $1"; }
warn()    { echo -e "${YELLOW}[aviso]${NC} $1"; }
error()   { echo -e "${RED}[erro]${NC} $1"; exit 1; }

# ── 1. Verifica Node.js ──────────────────────────────────────────────────────
if ! command -v node &>/dev/null; then
  error "Node.js não encontrado. Instale em https://nodejs.org e rode este script novamente."
fi

NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
  error "Node.js >= 18 é necessário. Versão atual: $(node -v)"
fi

info "Node.js $(node -v) encontrado."

# ── 2. Instala gws CLI ───────────────────────────────────────────────────────
if command -v gws &>/dev/null; then
  info "gws CLI já instalado: $(gws --version 2>/dev/null || echo 'versão desconhecida')"
else
  info "Instalando @googleworkspace/cli globalmente..."
  npm install -g @googleworkspace/cli
  info "gws CLI instalado com sucesso."
fi

# ── 3. Verifica jq (para processar JSON) ────────────────────────────────────
if ! command -v jq &>/dev/null; then
  warn "jq não encontrado. Recomendado para processar saídas do gws."
  if command -v brew &>/dev/null; then
    info "Instalando jq via Homebrew..."
    brew install jq
  else
    warn "Instale jq manualmente: https://jqlang.github.io/jq/download/"
  fi
else
  info "jq $(jq --version) encontrado."
fi

# ── 4. Autenticação ──────────────────────────────────────────────────────────
echo ""
info "Verificando autenticação com Google Workspace..."

if gws auth status &>/dev/null; then
  info "Já autenticado. Tudo pronto!"
else
  echo ""
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "  Configuração de Autenticação Google"
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo ""
  echo "O setup vai abrir o navegador para autenticação OAuth."
  echo "Você precisará de uma conta Google e permissões para:"
  echo "  • Gmail (leitura e modificação)"
  echo "  • Calendar (leitura e modificação)"
  echo "  • Drive (leitura e modificação)"
  echo ""
  read -p "Pressione ENTER para iniciar a autenticação..."
  gws auth setup
  info "Autenticação concluída!"
fi

# ── 5. Teste rápido ──────────────────────────────────────────────────────────
echo ""
info "Testando conexão com Gmail..."
if gws gmail messages list --maxResults=1 &>/dev/null; then
  info "Conexão com Gmail: OK"
else
  warn "Não foi possível conectar ao Gmail. Verifique as permissões e rode 'gws auth setup' novamente."
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "  ${GREEN}Setup concluído!${NC} Abra esta pasta no Claude Code:"
echo "  claude ."
echo ""
echo "  Comandos disponíveis:"
echo "    /gorg-status    — visão geral da conta"
echo "    /gorg-inbox     — organizar Gmail"
echo "    /gorg-calendar  — organizar Calendar"
echo "    /gorg-drive     — organizar Drive"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
