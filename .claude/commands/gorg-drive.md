# /gorg-drive — Organizar Google Drive

Conduza o usuário por um fluxo de organização do Drive. **Nunca mova ou delete arquivos sem aprovação explícita.**

## Passo 1: Verificar ambiente

```bash
gws auth status
```

Se `token_valid` não for `true`, instrua o usuário a rodar `./scripts/setup.sh` e encerre.

## Passo 2: Coletar arquivos

**Arquivos na raiz (sem pasta):**
```bash
gws drive files list --params '{"q": "'\''root'\'' in parents and mimeType != '\''application/vnd.google-apps.folder'\'' and trashed = false", "fields": "files(id,name,mimeType,size,modifiedTime)", "pageSize": 100}'
```

**Pastas existentes na raiz:**
```bash
gws drive files list --params '{"q": "'\''root'\'' in parents and mimeType = '\''application/vnd.google-apps.folder'\'' and trashed = false", "fields": "files(id,name,modifiedTime)", "pageSize": 50}'
```

**Arquivos recentes (todos):**
```bash
gws drive files list --params '{"orderBy": "modifiedTime desc", "fields": "files(id,name,mimeType,size,modifiedTime)", "pageSize": 50}'
```

## Passo 3: Analisar padrões

Identifique:
1. **Arquivos soltos na raiz** — especialmente com nomes genéricos ("Sem título", "Cópia de", "Untitled")
2. **Possíveis duplicatas** — nomes similares
3. **Arquivos grandes** — campo `size` alto
4. **Pastas existentes** que poderiam receber arquivos soltos

## Passo 4: Apresentar análise

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Análise do Google Drive
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📂 Estrutura (raiz):
  • X pastas existentes: [lista]
  • X arquivos soltos sem pasta

🗂️ Arquivos soltos (primeiros 10):
  • [nome] — [tipo] — [data]

⚠️ Atenção:
  • X prováveis duplicatas
  • X arquivos com nomes genéricos

💡 Sugestão de organização:
  • Mover .pdf/.docx para "Documentos"
  • Mover planilhas para "Planilhas"
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

## Passo 5: Propor ações e aguardar aprovação

**Aguarde confirmação antes de executar qualquer ação.**

```
Sugestões:

[A] Criar pasta "Documentos" e mover X arquivos de texto
[B] Criar pasta "Planilhas" e mover X planilhas
[C] Renomear arquivos com nomes genéricos (você revisa cada um)
[D] Listar arquivos grandes para você decidir

O que você quer fazer?
```

## Passo 6: Executar ações aprovadas

**Criar pasta:**
```bash
gws drive files create --json '{"name": "<NOME>", "mimeType": "application/vnd.google-apps.folder"}' --params '{"fields": "id,name"}'
```

**Mover arquivo para pasta:**
```bash
gws drive files update --params '{"fileId": "<FILE_ID>", "addParents": "<FOLDER_ID>", "removeParents": "root", "fields": "id,parents"}' --json '{}'
```

**Renomear arquivo:**
```bash
gws drive files update --params '{"fileId": "<FILE_ID>", "fields": "id,name"}' --json '{"name": "<NOVO_NOME>"}'
```

Nunca mova para lixeira sem confirmação explícita do usuário.

## Passo 7: Confirmar resultado

Mostre um resumo da nova estrutura e quantos arquivos foram organizados.
