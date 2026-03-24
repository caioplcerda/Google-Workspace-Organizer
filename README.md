# Google Organizer — Claude Code Plugin

Plugin para Claude Code que usa o [Google Workspace CLI](https://github.com/googleworkspace/cli) para organizar Gmail, Calendar e Drive via conversação guiada.

Claude analisa seus dados do Google, apresenta um resumo e executa ações **somente com sua aprovação**.

## Comandos

| Comando | O que faz |
|---|---|
| `/gorg-status` | Dashboard: emails não lidos, próximos eventos, arquivos recentes |
| `/gorg-inbox` | Organiza Gmail: agrupa, cria labels, arquiva newsletters |
| `/gorg-calendar` | Organiza Calendar: detecta conflitos, dias sobrecarregados |
| `/gorg-drive` | Organiza Drive: arquivos soltos, duplicatas, estrutura de pastas |

## Instalação

### Pré-requisitos

- [Node.js](https://nodejs.org) >= 18
- [Claude Code](https://claude.ai/code) instalado (`npm install -g @anthropic-ai/claude-code`)

### 1. Clone o repositório

```bash
git clone https://github.com/<seu-usuario>/googleCliorganizer
cd googleCliorganizer
```

### 2. Rode o setup

```bash
chmod +x scripts/setup.sh
./scripts/setup.sh
```

O script vai:
- Instalar o `gws` CLI (`@googleworkspace/cli`)
- Instalar `jq` (recomendado, via Homebrew no macOS)
- Abrir autenticação OAuth com sua conta Google

### 3. Abra no Claude Code

```bash
claude .
```

Os comandos `/gorg-*` ficam disponíveis automaticamente.

## Como funciona

1. Você digita um comando como `/gorg-inbox`
2. Claude busca seus dados via `gws` CLI
3. Analisa padrões e apresenta um resumo
4. Propõe ações específicas
5. Executa **somente** o que você aprovar

Nada é modificado sem sua confirmação.

## Permissões necessárias (OAuth)

Durante o `gws auth setup`, você vai autorizar:

- **Gmail**: leitura de mensagens, criação de labels, arquivamento
- **Calendar**: leitura e edição de eventos
- **Drive**: leitura e organização de arquivos

## Autenticação em outra máquina

Se você já tem uma máquina autenticada, pode exportar as credenciais:

```bash
# Na máquina autenticada
gws auth export > credentials.json

# Na nova máquina
export GOOGLE_WORKSPACE_CLI_TOKEN=$(cat credentials.json)
```

Nunca comite `credentials.json` no Git.

## Estrutura do projeto

```
googleCliorganizer/
├── .claude/
│   └── commands/           # Skills do Claude Code
│       ├── gorg-status.md
│       ├── gorg-inbox.md
│       ├── gorg-calendar.md
│       └── gorg-drive.md
├── scripts/
│   └── setup.sh            # Setup automatizado
├── CLAUDE.md               # Contexto para o Claude
└── README.md
```

## Contribuindo

Pull requests são bem-vindos. Para adicionar um novo fluxo:

1. Crie um arquivo `.claude/commands/gorg-<nome>.md`
2. Siga o padrão dos comandos existentes (verificar auth → coletar → analisar → propor → executar com aprovação)
3. Documente no README

## Licença

MIT
