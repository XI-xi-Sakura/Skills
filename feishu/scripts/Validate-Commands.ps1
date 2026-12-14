#requires -Version 7.0
$ErrorActionPreference = 'Stop'
$run = Join-Path $PSScriptRoot 'Invoke-Feishu.ps1'
$version = & $run --version
if ($LASTEXITCODE -or !$version) { throw '无法获取 CLI 版本' }
$checks = @(
'doc fetch <doc_id> --offset --limit --task_id'
'doc create --title --file --task_id'
'doc update --token --mode --selection --selection_by_title --file --task_id replace_range replace_all'
'wiki node get <token>'
'wiki node move <space_id> <node_token>'
'search doc-wiki --query --page_token'
'drive list --folder_token --page_token'
'sheets info --url'
'sheets read --url --range'
'sheets write --url --range --values'
'bitable table list <app_token>'
'bitable field list <app_token> <table_id>'
'bitable record list <app_token> <table_id> --page_token --page_size'
'bitable record batch_update --records'
'chat search --query'
'im get-messages --chat_id --open_id --page_token --start_time --end_time'
'calendar freebusy --time_min --time_max --user_ids'
'calendar event create --summary --start_time --end_time --attendees'
'user search --query'
'task task get <task_guid>'
)
$failures = foreach ($check in $checks) {
    $parts = $check.Split(' ')
    $command = $parts | Where-Object { $_ -match '^[a-z]' -and $_ -notlike 'replace_*' }
    $text = & $run @command --help
    if ($LASTEXITCODE -or !$text.Contains("Usage: feishu $command ")) { "命令异常 $command"; continue }
    foreach ($token in $parts[$command.Count..($parts.Count-1)]) {
        if ($text -notmatch ('(?<![\w-])'+[regex]::Escape($token)+'(?![\w-])')) { "$command 缺少 $token" }
    }
}
if ($failures) { throw ($failures -join "`n") }
"Feishu CLI $version · $($checks.Count) 项命令帮助检查通过"
