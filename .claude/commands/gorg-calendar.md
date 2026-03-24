# /gorg-calendar — Organizar Google Calendar

Conduza o usuário por um fluxo de organização do Calendar. **Nunca cancele ou modifique eventos sem aprovação explícita.**

## Passo 1: Verificar ambiente

```bash
gws auth status
```

Se `token_valid` não for `true`, instrua o usuário a rodar `./scripts/setup.sh` e encerre.

## Passo 2: Perguntar o horizonte de análise

Pergunte ao usuário:
> "Qual período você quer analisar? (padrão: próximos 30 dias)"

## Passo 3: Listar eventos

Obtenha as datas:
```bash
date -u +%Y-%m-%dT%H:%M:%SZ
date -u -v+30d +%Y-%m-%dT%H:%M:%SZ 2>/dev/null || date -u -d '+30 days' +%Y-%m-%dT%H:%M:%SZ
```

Liste os eventos:
```bash
gws calendar events list --params '{"calendarId": "primary", "timeMin": "<HOJE_ISO>", "timeMax": "<FIM_ISO>", "singleEvents": true, "orderBy": "startTime", "maxResults": 250}'
```

## Passo 4: Analisar padrões

Identifique nos `items` retornados:
1. **Conflitos** — eventos com `start.dateTime` sobrepostos no mesmo dia
2. **Eventos sem descrição** — `description` ausente ou vazio
3. **Dias sobrecarregados** — mais de 5h de reuniões em um dia
4. **Eventos recorrentes** — campo `recurringEventId` presente

## Passo 5: Apresentar análise

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Análise do Calendar — próximos 30 dias
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📊 Visão geral:
  • Total de eventos: XX
  • Eventos recorrentes: XX
  • Dias mais cheios: [top 3 com total de horas]

⚠️ Atenção:
  • X conflitos de horário: [lista com datas]
  • X eventos sem pauta/descrição
  • X dias com mais de 5h em reuniões
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

## Passo 6: Propor ações e aguardar aprovação

**Aguarde confirmação antes de executar qualquer ação.**

```
Sugestões:

[A] Adicionar descrição nos X eventos sem informação
[B] Cancelar evento "[nome]" (confirmar com você antes de cada um)
[C] Criar blocos de foco nas manhãs livres
[D] Mostrar os conflitos para você resolver manualmente

O que você quer fazer?
```

## Passo 7: Executar ações aprovadas

**Atualizar descrição:**
```bash
gws calendar events patch --params '{"calendarId": "primary", "eventId": "<ID>"}' --json '{"description": "<TEXTO>"}'
```

**Cancelar evento** (confirme com o usuário antes de cada um):
```bash
gws calendar events delete --params '{"calendarId": "primary", "eventId": "<ID>"}'
```

**Criar bloco de foco:**
```bash
gws calendar events insert --params '{"calendarId": "primary"}' --json '{"summary": "🎯 Foco — sem reuniões", "start": {"dateTime": "<ISO>", "timeZone": "America/Sao_Paulo"}, "end": {"dateTime": "<ISO>", "timeZone": "America/Sao_Paulo"}, "description": "Bloco criado pelo google-organizer"}'
```

## Passo 8: Confirmar resultado

Mostre quantos eventos foram modificados e um resumo do calendário otimizado.
