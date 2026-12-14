# 日程与任务

```powershell
$userIds = ConvertTo-Json -InputObject @($openId) -Compress
& $fs calendar freebusy --user_ids $userIds --time_min $startIso --time_max $endIso
& $fs calendar calendar primary
& $fs calendar event create --calendar_id $calendarId --summary $title --start_time $startIso --end_time $endIso
& $fs calendar event get $eventId --calendar_id $calendarId
& $fs task task get $taskGuid
```

根据用户时区解析相对日期，传含时区偏移的起止时间。仅查询忙闲时停在候选时间。安排会议时核对日历、时长、参与人和通知范围。需要邀请时向创建命令添加 `--attendees`，值为 `[ {"type":"user","id":"ou_xxx"} ]` 形式的 JSON 字符串。回查时间、参会人和会议链接。

任务、清单和子任务分别查 `task task`、`task tasklist`、`task subtask` 的子命令帮助。修改前确认 GUID、负责人、截止时间和当前完成状态，写后按 GUID 回查。
