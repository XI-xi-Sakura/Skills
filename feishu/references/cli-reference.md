# Feishu CLI Reference

Version: 2.0.11
CLI Path: `C:\Users\Lenovo\AppData\Roaming\npm\feishu.cmd`

## Global Options
- `-V, --version` - Output version
- `-a, --account <id>` - Account ID (default: "default")
- `-h, --help` - Display help

## Commands

### doc - Document Operations
```
create  --title <title> [--content <markdown>|--file <path>] [--folder_token <token>] [--wiki_node <token>] [--wiki_space <id>] [--task_id <id>]
fetch   <doc_id> [--offset <n>] [--limit <n>] [--task_id <id>]
update  --token <doc_id> --mode overwrite|append|replace_range|replace_all|insert_before|insert_after|delete_range --content <markdown>|--file <path> [--selection <text>] [--selection_by_title <title>] [--new_title <title>] [--task_id <id>]
```

### sheets - Spreadsheet Operations
```
info    --spreadsheet_token <token>|--url <url>
read    --spreadsheet_token <token>|--url <url> [--range <range>] [--sheet_id <id>] [--value_render_option ToString|FormattedValue|Formula|UnformattedValue]
write   --spreadsheet_token <token>|--url <url> --values <json> [--range <range>] [--sheet_id <id>]
append  --spreadsheet_token <token>|--url <url> --values <json> [--range <range>] [--sheet_id <id>]
find    --spreadsheet_token <token>|--url <url> --sheet_id <id> --find <text> [--range <range>] [--match_case] [--match_entire_cell] [--search_by_regex] [--include_formulas]
create  --title <title> [--folder_token <token>] [--headers <json>] [--data <json>]
export  --spreadsheet_token <token>|--url <url> --file_extension xlsx|csv --output_path <path> [--sheet_id <id>]
```

### bitable - Multidimensional Table Management
```
create          --name <name> [--folder_token <token>]
get             <app_token>
list            [options]
patch           [options] <app_token>
copy            [options] <app_token>
table list      [options] <app_token>
table create    [options] <app_token>
table patch     [options] <app_token> <table_id>
table batch_create [options] <app_token>
record list     [options] <app_token> <table_id>
record create   [options] <app_token> <table_id>
record update   [options] <app_token> <table_id> <record_id>
record delete   <app_token> <table_id> <record_id>
record batch_create [options] <app_token> <table_id>
record batch_update [options] <app_token> <table_id>
record batch_delete [options] <app_token> <table_id>
field list      [options] <app_token> <table_id>
field create    [options] <app_token> <table_id>
field update    [options] <app_token> <table_id> <field_id>
field delete    <app_token> <table_id> <field_id>
view list       [options] <app_token> <table_id>
view get        <app_token> <table_id> <view_id>
view create     [options] <app_token> <table_id>
view patch      [options] <app_token> <table_id> <view_id>
```

### drive - Cloud Storage Operations
```
list         [--folder_token <token>] [--page_size <n>] [--page_token <token>] [--order_by EditedTime|CreatedTime] [--direction ASC|DESC]
get-meta     [options]
copy         [options] <file_token>
move         [options] <file_token>
delete       [options] <file_token>
upload       --file_path <path>|--file_content_base64 <base64> --file_name <name> [--size <n>] [--parent_node <token>]
download     <file_token> [--output_path <path>]
doc-media insert [options] <doc_id>
doc-media download [options] <resource_token>
doc-comments list [options] <file_token>
doc-comments create [options] <file_token>
doc-comments patch [options] <file_token>
```

### im - IM Message Operations
```
send                   --receive_id_type open_id|chat_id --receive_id <id> --msg_type text|post|image|file|audio|media|interactive|share_chat|share_user --content <json> [--uuid <id>]
reply                  [options] <message_id>
get-messages           [options]
get-thread-messages    [options]
search-messages        [options]
fetch-resource         [options]
```

### send - Convenience Message Senders
```
text   --to <id> --text <message> [--type open_id|chat_id]
card   --to <id> --content <json> [--type open_id|chat_id]
media  --to <id> --msg_type image|file --key <key> [--type open_id|chat_id]
```

### calendar - Calendar Management
```
calendar list
calendar get <calendar_id>
calendar primary
event list [options]
event create [options]
event get [options] <event_id>
event patch [options] <event_id>
event delete [options] <event_id>
event search [options]
event reply [options] <event_id>
event instances [options] <event_id>
event-attendee create [options] <event_id>
event-attendee list [options] <event_id>
freebusy --time_min <time> --time_max <time> --user_ids <json>
```

### task - Task Management
```
task create [options]
task get [options] <task_guid>
task list [options]
task patch [options] <task_guid>
tasklist create [options]
tasklist get <tasklist_guid>
tasklist list [options]
tasklist tasks [options] <tasklist_guid>
tasklist patch [options] <tasklist_guid>
tasklist add-members [options] <tasklist_guid>
subtask create [options] <task_guid>
subtask list [options] <task_guid>
```

### wiki - Knowledge Base Management
```
space list [options]
space get <space_id>
space create [options]
node list [options] <space_id>
node get [options] <token>
node create [options] <space_id>
node move [options] <space_id> <node_token>
node copy [options] <space_id> <node_token>
```

### search - Search
```
doc-wiki --query <text> [--doc_types DOC,SHEET,BITABLE,WIKI,DOCX...] [--only_title] [--creator_ids <ids>] [--sort_type DEFAULT_TYPE|OPEN_TIME|EDIT_TIME|EDIT_TIME_ASC|CREATE_TIME] [--open_time_start <iso>] [--open_time_end <iso>] [--create_time_start <iso>] [--create_time_end <iso>] [--page_size <n>] [--page_token <token>]
```

### chat - Chat (Group) Management
```
get      [options] <chat_id>
search   [options] --query <text> [--page_size <n>] [--page_token <token>] [--user_id_type open_id|union_id|user_id]
members  [options] <chat_id>
```

### user - User Operations
```
get      [options] [user_id]
search   [options] --query <text>
```

### auth - Authentication
```
device-flow [options]
status
```

### skill - Skill Management for AI Tools
```
install    [options]
list       [options]
update     [options]
uninstall  [options]
```

## Authentication Setup
Before using any command, set environment variables:
```powershell
$env:FEISHU_APP_ID='your_app_id'
$env:FEISHU_APP_SECRET='your_app_secret'
```

## Common Pattern for PowerShell
```powershell
$env:FEISHU_APP_ID='<id>'; $env:FEISHU_APP_SECRET='<secret>'; $cli='C:\Users\Lenovo\AppData\Roaming\npm\feishu.cmd'; & $cli <command>
```

All commands that accept `--url` can take a Feishu URL (e.g., doc URL, sheet URL) instead of a token.
Documents with `--content` accept Markdown format.
Long-running operations (create/update) may return `--task_id` for async polling.
