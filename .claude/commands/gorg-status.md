# /gorg-status — Dashboard Google

Gere um dashboard rápido da conta Google do usuário. Siga os passos abaixo.

## Passo 1: Verificar ambiente

```bash
gws auth status
```

Se `token_valid` não for `true`, instrua o usuário a rodar `./scripts/setup.sh` e encerre.

## Passo 2: Coletar dados

Execute os três comandos e colete os resultados:

**Gmail — emails não lidos:**
```bash
gws gmail users messages list --params '{"userId": "me", "maxResults": 1, "q": "is:unread"}'
```
Use o campo `resultSizeEstimate` como contagem.

**Calendar — próximos 7 dias:**
```bash
gws calendar events list --params '{"calendarId": "primary", "timeMin": "<HOJE_ISO>", "timeMax": "<7_DIAS_ISO>", "singleEvents": true, "orderBy": "startTime", "maxResults": 20}'
```
Para obter as datas ISO:
```bash
date -u +%Y-%m-%dT%H:%M:%SZ
date -u -v+7d +%Y-%m-%dT%H:%M:%SZ 2>/dev/null || date -u -d '+7 days' +%Y-%m-%dT%H:%M:%SZ
```

**Drive — arquivos recentes:**
```bash
gws drive files list --params '{"pageSize": 10, "orderBy": "modifiedTime desc", "fields": "files(id,name,mimeType,modifiedTime)"}'
```

## Passo 3: Apresentar o dashboard

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Dashboard Google — [data atual]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📧 Gmail
  • X emails não lidos
  [Se > 50: "Quer organizar? Use /gorg-inbox"]

📅 Calendar (próximos 7 dias)
  • X eventos agendados
  • Próximos 3: [data/hora — título]
  [Se detectar conflitos: destaque em aviso]

📁 Drive (arquivos recentes)
  • Top 5 arquivos modificados recentemente

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Sugestões:
  /gorg-inbox     — organizar Gmail
  /gorg-calendar  — organizar Calendar
  /gorg-drive     — organizar Drive
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Seja objetivo. Não invente dados — use apenas o que os comandos retornaram.
