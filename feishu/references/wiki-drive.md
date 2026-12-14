# 知识库和云空间

```powershell
& $fs search doc-wiki --query $keyword
& $fs wiki node get $nodeToken
& $fs wiki node list $spaceId
& $fs drive list --folder_token $folderToken
```

从 `/wiki/` 后提取节点 token，去掉查询串和片段。根据返回的对象类型与 `obj_token` 转到文档、电子表格或多维表格指南。搜索同名结果时核对所属空间和链接。移动节点用 `& $fs wiki node move $spaceId $nodeToken --target_parent_token $parentToken`，先核对源和目标，再回查父节点。

上传用 `drive upload --file_path $path --file_name $name --parent_node $folderToken`，按返回 token 查目标目录。下载用 `drive download $fileToken --output_path $path`，检查实际文件。评论和媒体分别查 `drive doc-comments --help`、`drive doc-media --help`。
