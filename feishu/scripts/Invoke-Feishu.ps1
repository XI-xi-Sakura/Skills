#requires -Version 7.0
# Keep CLI arguments intact, including JSON, ampersands and paths with spaces.
$ErrorActionPreference = 'Stop'
$shim = Get-Command feishu.cmd -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
$prefixes = @($(if ($shim) { Split-Path $shim.Source }), (Join-Path $env:APPDATA 'npm'))
foreach ($prefix in $prefixes) {
    if (!$prefix) { continue }
    $entry = Join-Path $prefix 'node_modules/@fanfanv5/feishu-cli/bin/feishu.js'
    if (Test-Path -LiteralPath $entry -PathType Leaf) { break }
}
if (!(Test-Path -LiteralPath $entry -PathType Leaf)) { throw '找不到 @fanfanv5/feishu-cli。请检查 npm 全局安装目录。' }
$node = Join-Path $prefix 'node.exe'
if (!(Test-Path -LiteralPath $node)) { $node = (Get-Command node.exe -CommandType Application | Select-Object -First 1).Source }
$start = [Diagnostics.ProcessStartInfo]::new($node)
$start.UseShellExecute = $false
$start.WorkingDirectory = $PWD.ProviderPath
$start.ArgumentList.Add($entry)
foreach ($item in $args) { $start.ArgumentList.Add([string]$item) }
$infoOnly = !$args.Count -or ($args | Where-Object { $_ -cin '--help','-h','--version','-V' })
if ($infoOnly) {
    foreach ($key in 'FEISHU_APP_ID','FEISHU_APP_SECRET') { [void]$start.Environment.Remove($key) }
} else {
    $id = $env:FEISHU_APP_ID
    $secret = $env:FEISHU_APP_SECRET
    if (!$id -and !$secret) {
        $store = Join-Path $env:LOCALAPPDATA 'Codex/Feishu/app.clixml'
        $legacy = Join-Path $PSScriptRoot '../.credentials.json'
        try {
            if (Test-Path -LiteralPath $store) {
                $saved = Import-Clixml -LiteralPath $store
                $id = $saved.UserName
                $secret = $saved.GetNetworkCredential().Password
            } elseif (Test-Path -LiteralPath $legacy) {
                $saved = Get-Content -Raw -LiteralPath $legacy | ConvertFrom-Json
                $id = $saved.FEISHU_APP_ID
                $secret = $saved.FEISHU_APP_SECRET
            }
        } catch { throw '无法读取飞书本地配置。请检查文件格式和 Windows 用户。' }
    }
    if ([string]::IsNullOrWhiteSpace($id) -or [string]::IsNullOrWhiteSpace($secret)) { throw '飞书配置不完整。请在本机成对配置 FEISHU_APP_ID 和 FEISHU_APP_SECRET。' }
    $start.Environment['FEISHU_APP_ID'] = $id
    $start.Environment['FEISHU_APP_SECRET'] = $secret
}
$start.RedirectStandardOutput = $true
$start.StandardOutputEncoding = [Text.Encoding]::UTF8
$process = [Diagnostics.Process]::Start($start)
try {
    $output = $process.StandardOutput.ReadToEnd()
    $process.WaitForExit()
    $output.TrimEnd()
    exit $process.ExitCode
} finally { $process.Dispose() }
