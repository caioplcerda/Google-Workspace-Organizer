# Google Organizer — Claude Code Plugin

## O que é este projeto

Plugin Claude Code que usa o `gws` CLI (Google Workspace CLI) para organizar Gmail, Calendar e Drive via conversação guiada. Claude analisa os dados do Google do usuário e executa ações com aprovação explícita.

## Pré-requisitos

- `gws` CLI instalado (`npm install -g @googleworkspace/cli`)
- Autenticação configurada (`gws auth setup`)

## Comandos disponíveis

| Comando | O que faz |
|---|---|
| `/gorg-status` | Dashboard rápido: emails não lidos, próximos eventos, espaço no Drive |
| `/gorg-inbox` | Organiza Gmail: agrupa por remetente, sugere labels/filtros/arquivamento |
| `/gorg-calendar` | Organiza Calendar: detecta conflitos, reuniões obsoletas, limpeza |
| `/gorg-drive` | Organiza Drive: identifica arquivos soltos, sugere estrutura de pastas |

## Regras importantes para o Claude

1. **Nunca execute ações destrutivas sem aprovação explícita do usuário.** Sempre mostre o que vai fazer antes de fazer.
2. **Sempre use `--dry-run` primeiro** quando disponível para mostrar o que seria feito.
3. **Agrupe ações similares** em batches e mostre um resumo antes de executar.
4. **Se `gws` não estiver instalado ou autenticado**, rode `scripts/setup.sh` e oriente o usuário.
5. **Prefira arquivar a deletar** — é reversível.
6. **Processe JSON** da saída do `gws` com `jq` quando necessário para análise.

## Verificação de ambiente

Ao iniciar qualquer comando `/gorg-*`, verifique primeiro:
```bash
gws auth status
```
Se falhar, instrua o usuário a rodar `./scripts/setup.sh`.
