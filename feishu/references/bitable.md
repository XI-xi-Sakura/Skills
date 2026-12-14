# 多维表格

```powershell
& $fs bitable table list $appToken
& $fs bitable field list $appToken $tableId
& $fs bitable record list $appToken $tableId --page_size 50
$records = ConvertTo-Json -InputObject @(@{record_id=$recordId; fields=@{'备注'=$note}}) -Depth 10 -Compress
& $fs bitable record batch_update $appToken $tableId --records $records
```

先区分应用、数据表、视图和记录。视图查询保留 `--view_id`、筛选和排序，后续页追加 `--page_token`。核对名称、数据类型、可写性和人员、关联等复杂值结构。按唯一业务键匹配记录，重名项单列。仅提交有变化的字段。按返回记录 ID 逐批回查，必要时重新查询原视图之外的记录，避免更新使记录退出视图后误判失败。
