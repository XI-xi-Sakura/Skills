# 本地配置和排障

用 `& $fs --version` 定位 CLI，升级后运行 `& (Join-Path (Split-Path $fs) 'Validate-Commands.ps1')`。脚本只查本机帮助。更多命令见 [命令索引](cli-reference.md)。入口查找 PATH 中的 feishu.cmd 和用户 npm 目录，直接调用同一 npm 包的 Node 入口，避免 cmd 二次解析 JSON。需 pwsh 7 和 Node。

业务命令按以下顺序读取配置。只设置一个环境变量时停止，避免混用不同应用。不要将密钥粘贴到对话或写入命令历史。

1. 当前进程的 FEISHU_APP_ID 与 FEISHU_APP_SECRET。
2. 当前 Windows 用户在本机保存的加密凭据。首次配置时用户可在本机交互式 PowerShell 中运行以下命令，用户名填 App ID，密码填 App Secret。

```powershell
$dir = Join-Path $env:LOCALAPPDATA 'Codex/Feishu'
New-Item -ItemType Directory -Force -Path $dir | Out-Null
Get-Credential -Message '飞书 App ID 和 App Secret' | Export-Clixml -LiteralPath (Join-Path $dir 'app.clixml') -NoClobber
```

3. 兼容技能根目录旧版 `.credentials.json`。不要复制或打包它。加密配置不会自动删除旧文件。

应用配置不代表个人账号拥有资源访问权。需要用户授权时核对 `auth status` 与目标 `--account`，按 CLI 提示由用户在本机授权。权限错误需说明缺少的权限或共享范围。资源不存在先检查对象类型、节点解析与账号。

读取出现限流时遵循服务端等待时间，临时网络错误可间隔 2、4 秒重试，最多两次。参数或权限错误不重复调用。写操作超时先按任务、消息、记录 ID 或目标范围查证，无法判定时报告未确认。输出错误摘要时省略私密配置和原始授权响应。
