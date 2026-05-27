---
name: feishu
description: >
  Full access to Feishu/Lark platform via CLI for creating and managing documents, spreadsheets,
  bitables, wikis, calendar events, tasks, cloud drive files, IM messages, chats, and users.
  Use when the user asks to create, read, update, delete, search, or manage any Feishu content
  (docs, sheets, bitables, wikis, drive files, calendar, tasks, messages, chats, contacts).
  Use when the user mentions Feishu, Lark, or any operation on feishu.cn or larksuite.com.
---

# Feishu CLI

Interact with Feishu via `feishu.cmd` CLI (v2.0.11).

## Credential Management

Credentials are loaded in three tiers, checked in order:

**Tier 1 — Environment variables (already set this session):**
If `$env:FEISHU_APP_ID` is already populated, skip to CLI commands.

**Tier 2 — Persistent credentials file (auto-loaded):**
```powershell
$credPath = "$env:USERPROFILE\.codex\skills\feishu\.credentials.json"
if (Test-Path $credPath) {
    $cred = Get-Content $credPath | ConvertFrom-Json
    $env:FEISHU_APP_ID = $cred.FEISHU_APP_ID
    $env:FEISHU_APP_SECRET = $cred.FEISHU_APP_SECRET
}
```

**Tier 3 — Ask the user (first-time setup):**
If neither env vars nor the credentials file exist, ask the user for `FEISHU_APP_ID` and `FEISHU_APP_SECRET`, then save them for future sessions:
```powershell
$cred = @{
    FEISHU_APP_ID = '<user-provided-id>'
    FEISHU_APP_SECRET = '<user-provided-secret>'
}
$cred | ConvertTo-Json | Set-Content "$env:USERPROFILE\.codex\skills\feishu\.credentials.json" -Encoding UTF8
$env:FEISHU_APP_ID = $cred.FEISHU_APP_ID
$env:FEISHU_APP_SECRET = $cred.FEISHU_APP_SECRET
```

**In every session, before any feishu command, set the CLI path:**
```powershell
$cli = 'C:\Users\Lenovo\AppData\Roaming\npm\feishu.cmd'
```

Then run commands as `& $cli <command>`.

## Quick Reference by Domain

### Documents (`doc`)
- `doc create --title "T" --content "markdown"` - Create new doc
- `doc fetch <doc_id_or_url>` - Read doc as markdown
- `doc update --token <id> --mode overwrite|append|insert_before|insert_after|delete_range --content "md"` - Modify doc
- Use `--file <path>` instead of `--content` for files.

### Spreadsheets (`sheets`)
- `sheets create --title "T" [--headers <json>] [--data <json>]` - Create sheet
- `sheets info --url <url>` - Get sheet metadata
- `sheets read --url <url> --range "sheetId!A1:D10"` - Read cells
- `sheets write --url <url> --range "sheetId!A1" --values '[["a","b"]]'` - Write cells
- `sheets append --url <url> --values '[["r1c1","r1c2"]]'` - Append rows
- `sheets find --url <url> --sheet_id <id> --find "text"` - Search cells
- `sheets export --url <url> --file_extension xlsx|csv --output_path <path>` - Download

### Bitable (`bitable`)
- `bitable create --name "N"` - Create bitable app
- `bitable table list|create <app_token>` - Manage tables
- `bitable record list|create|update|delete|batch_*` - CRUD records
- `bitable field list|create|update|delete` - Manage columns
- `bitable view list|get|create|patch` - Manage views

### Drive (`drive`)
- `drive list [--folder_token <t>]` - List files
- `drive upload --file_path <path> --file_name <n>` - Upload file
- `drive download <token> --output_path <p>` - Download file
- `drive doc-comments list|create <token>` - Manage comments
- `drive doc-media insert <doc_id> --file_path <p>` - Insert media

### IM Messages (`im`, `send`)
- `send text --to <open_id> --text "msg"` - Send text (simpler)
- `send card --to <id> --content <json>` - Send card
- `im send --receive_id_type chat_id --receive_id <id> --msg_type text --content '<json>'` - Full control
- `im reply <msg_id> --msg_type text --content '<json>'` - Reply
- `im get-messages --receive_id_type chat_id --receive_id <id>` - Read messages

### Calendar (`calendar`)
- `calendar calendar list|get|primary` - List/get calendars
- `calendar event create|get|list|patch|delete|search` - CRUD events
- `calendar event-attendee create|list <event_id>` - Manage attendees
- `calendar freebusy --user_ids '["ou_xxx"]' --time_min "2026-01-01" --time_max "2026-01-02"` - Check availability

### Tasks (`task`)
- `task task create|get|list|patch` - CRUD tasks
- `task tasklist create|get|list|patch` - Tasklist management
- `task subtask create|list <task_guid>` - Subtask operations

### Wiki (`wiki`)
- `wiki space list|get|create` - Space management
- `wiki node list|get|create|move|copy <space_id>` - Node operations

### Search (`search`)
- `search doc-wiki --query "keyword" [--doc_types DOC,DOCX,SHEET]` - Find docs/wikis

### Chat & User (`chat`, `user`)
- `chat get|search <id>` - Chat info
- `chat members <chat_id>` - List members
- `user get [user_id]` - User info (omit for self)
- `user search --query "name"` - Find users

## Known Pitfalls

- **Never use `--content` for more than a one-line string.** The `--content` flag silently truncates or garbles long markdown when passed as a CLI argument (e.g., multi-paragraph documents). Only `--file <path>` is reliable for real documents.
- **Workflow for long content**: Write the markdown to a temp file first (Python is the simplest way to avoid PowerShell here-string quirks), then pass it with `--file`.
- **PowerShell here-strings (`@''@` / `@"""@`) cannot be used inline in command strings** sent through the sandbox 鈥?the harness expands escaped newlines before PowerShell sees them, breaking the here-string syntax. Use Python or a .ps1 script file instead.

## Important Notes

- All commands output JSON; `doc_url` is the clickable link back to Feishu.
- Use `--url` instead of `--token` when you have a Feishu URL (e.g., `https://www.feishu.cn/docx/ABC`).
- Long operations (doc create/update) may be async; poll with `--task_id` if needed.
- Markdown content supports headers, lists, code blocks, tables, images.
- Sandbox: always request escalated permissions (`require_escalated`) for network-bound feishu commands.
- For full option details, read `references/cli-reference.md`.
