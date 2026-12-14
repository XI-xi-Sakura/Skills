# 消息和联系人

```powershell
& $fs user search --query $name
& $fs chat search --query $keyword
& $fs chat get $chatId
& $fs im get-messages --chat_id $chatId --start_time $startIso --end_time $endIso --page_size 50
```

单聊用 `--open_id $openId` 替代 `--chat_id $chatId`。按用户时区生成带偏移的 ISO 时间。每页最多 50 条，保留时间边界并用 `--page_token` 翻页。按消息 ID 去重后按时间排序。需要话题回复时查 `im get-thread-messages --help`。总结交代时间范围、条数和未读部分。

发送前核对收件人、正文和用户授权。群聊用 `& $fs send text --type chat_id --to $chatId --text $text`，个人用 `--type open_id`。回复用 `im reply`，需要去重标识时查 `im send --help` 的 `--uuid`。保留消息 ID，结果不明时先查会话。
