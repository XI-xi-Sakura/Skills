#requires -Version 7.0
$ErrorActionPreference = 'Stop'
$stage = New-TemporaryFile
$folder = New-Item -ItemType Directory -Path ($stage.FullName + '.test')
$oldPath = $env:PATH
$oldId = $env:FEISHU_APP_ID
$oldSecret = $env:FEISHU_APP_SECRET
try {
    $bin = New-Item -ItemType Directory -Force -Path (Join-Path $folder.FullName 'node_modules/@fanfanv5/feishu-cli/bin')
    New-Item -ItemType File -Path (Join-Path $folder.FullName 'feishu.cmd') | Out-Null
    Set-Content (Join-Path $bin.FullName 'feishu.js') 'console.log(JSON.stringify(process.argv.slice(2))); process.exitCode=17;'
    $env:PATH = $folder.FullName + ';' + $oldPath
    $env:FEISHU_APP_ID = 'fixture'
    $env:FEISHU_APP_SECRET = 'fixture'
    $run = Join-Path $PSScriptRoot 'Invoke-Feishu.ps1'
    $sample = @('fixture','--file','C:\路径 空格\样本.md','--values','[["中文","a & b"]]','--url','https://example.invalid/?a=1&b=2')
    $result = & $run @sample
    if ($LASTEXITCODE -ne 17 -or $result -cne (ConvertTo-Json -InputObject $sample -Compress)) { throw '参数或退出码异常' }
    $env:FEISHU_APP_SECRET = $null
    try { & $run fixture; throw '应拒绝配置不全' } catch { if ($_.Exception.Message -notlike '飞书配置不完整*') { throw } }
    '模拟参数、退出码、配置缺失检查通过'
} finally {
    $env:PATH = $oldPath
    $env:FEISHU_APP_ID = $oldId
    $env:FEISHU_APP_SECRET = $oldSecret
    if ($folder.FullName -eq ($stage.FullName + '.test') -and $folder.Parent.FullName -eq $stage.Directory.FullName) { Remove-Item -LiteralPath $folder.FullName -Recurse -Force }
    Remove-Item -LiteralPath $stage.FullName
}
