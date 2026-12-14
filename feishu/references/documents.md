# 云文档

`/wiki/` 链接先按 [知识库指南](wiki-drive.md) 解析。`doc fetch` 接收位置参数。`doc update --token` 可传文档 ID 或文档 URL。

```powershell
& $fs doc fetch $docId --offset 0 --limit 10000
& $fs doc create --title $title --file $markdownPath
& $fs doc update --token $docUrl --mode replace_range --selection_by_title '## 进展' --file $markdownPath
```

- 完整阅读按返回的下一偏移量继续。若只返回分片，按 Markdown 正文字符数推进，不计 JSON 包装或标题。检查末尾、总长度或结束标志。分片重复或无进展时停止并说明。
- 多行或长文本写入独立 UTF-8 Markdown 文件，传绝对路径。短单行可用 `--content`。创建时按需指定 `--folder_token` 或知识库目标。完成后仅清理本次生成的临时文件。
- 修改前确认匹配唯一。可用 `--selection` 传精确文本或 `起点...终点`。局部替换用 `replace_range`，插入用 `insert_before` 或 `insert_after`，删除用 `delete_range`。仅对明确要求的全局替换、整篇覆盖和末尾追加使用 `replace_all`、`overwrite`、`append`。
- 异步创建用 `& $fs doc create --task_id $taskId`，更新或读取换用对应子命令。回读标题、目标段及相邻内容，长文核对末段，返回响应中的文档链接。
