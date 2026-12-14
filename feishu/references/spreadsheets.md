# 电子表格

```powershell
& $fs sheets info --url $url
& $fs sheets read --url $url --range "${sheetId}!A1:D10"
$values = ConvertTo-Json -InputObject @(@('项目','状态'),@('示例','完成')) -Compress
& $fs sheets write --url $url --range "${sheetId}!A1:B2" --values $values
```

从元数据匹配工作表 ID。按实际数据范围分块读取，记录行号，避免重复表头。涉及公式先用 `--value_render_option Formula` 检查目标。写入前核对二维数组与目标范围，回读相同范围。追加用 `sheets append`，超时先按业务键检查尾行。仅有 token 时改用 `--spreadsheet_token`。导出用 `sheets export --url $url --file_extension xlsx --output_path $path`，检查文件是否实际生成。
