# /gorg-inbox — Organizar Gmail

Conduza o usuário por um fluxo de organização do Gmail. **Nunca execute ações sem aprovação explícita.**

## Passo 1: Verificar ambiente

```bash
gws auth status
```

Se `token_valid` não for `true`, instrua o usuário a rodar `./scripts/setup.sh` e encerre.

## Passo 2: Coletar emails não lidos

```bash
gws gmail users messages list --params '{"userId": "me", "maxResults": 100, "q": "is:unread"}'
```

Anote o `resultSizeEstimate` — se > 100, informe o total ao usuário.

## Passo 3: Analisar padrões

Para até 20 emails (use os IDs retornados), busque metadados:

```bash
gws gmail users messages get --params '{"userId": "me", "id": "<ID>", "format": "metadata", "metadataHeaders": ["From","Subject","Date"]}'
```

Agrupe por:
- **Remetente** (domínio e nome)
- **Tipo provável**: newsletter, notificação automática, fatura, conversa humana, rede social
- **Antiguidade**: hoje, esta semana, este mês, mais antigo

## Passo 4: Apresentar análise

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Análise do Gmail — X emails não lidos
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📌 Por tipo (estimativa):
  • Newsletters: ~XX emails
  • Notificações automáticas: ~XX emails
  • Faturas/recibos: ~XX emails
  • Conversas humanas: ~XX emails

📅 Por antiguidade:
  • Hoje: XX | Esta semana: XX | Este mês: XX | Mais antigos: XX
```

## Passo 5: Propor ações e aguardar aprovação

**Aguarde confirmação antes de executar qualquer ação.**

```
Sugestões:

[A] Arquivar emails antigos de newsletters (> 30 dias)
[B] Criar label "GitHub" e mover notificações
[C] Criar label "Faturas" e mover recibos
[D] Marcar como lido notificações automáticas antigas

O que você quer fazer? (A, B, C, D ou combinações)
```

## Passo 6: Executar ações aprovadas

**Arquivar** (remove da inbox, não deleta):
```bash
gws gmail users messages modify --params '{"userId": "me", "id": "<ID>"}' --json '{"removeLabelIds": ["INBOX"]}'
```

**Criar label:**
```bash
gws gmail users labels create --params '{"userId": "me"}' --json '{"name": "<NOME>"}'
```

**Adicionar label:**
```bash
gws gmail users messages modify --params '{"userId": "me", "id": "<ID>"}' --json '{"addLabelIds": ["<LABEL_ID>"]}'
```

**Marcar como lido:**
```bash
gws gmail users messages modify --params '{"userId": "me", "id": "<ID>"}' --json '{"removeLabelIds": ["UNREAD"]}'
```

Informe o progresso ao usuário (ex: "Arquivando... 10/45").

## Passo 7: Confirmar resultado

Mostre um resumo do que foi feito e quantos emails não lidos restam.
