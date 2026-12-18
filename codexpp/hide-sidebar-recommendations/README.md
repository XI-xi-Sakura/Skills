# 净栏 · 隐藏推荐内容

Codex++ 本地拓展，只隐藏侧边栏或图标栏中的「推荐内容」入口，不留空行。保留 Codex++、任务面板和拓展入口，不改变管理器首页，也不拦截网络请求。

## 安装或升级（Windows）

1. 下载并解压仓库，取出 `codexpp/hide-sidebar-recommendations` 文件夹。
2. 将整个文件夹放入 `%APPDATA%\Codex++\user_scripts\`。确认 `hide-sidebar-recommendations` 下直接包含 `codexpp.json` 和 `renderer.js`。
3. 打开 Codex++ 的「万物皆拓展 → 本地」，点击「热重载」，确认「净栏 · 隐藏推荐内容」已启用。

本版沿用原拓展 ID。升级时请先将旧版备份到 `user_scripts` 之外，再替换原目录，不要并排安装两份。若使用过单文件脚本 `隐藏推荐内容.js`，请先停用它。

## 检查效果

启用后，「拓展」下方不再显示「推荐内容」。停用后入口应恢复。若列表显示已加载但按钮仍可见，请核对版本是否为 `1.0.1`，再执行一次热重载。

## 实现与来源

[renderer.js](renderer.js) 在启用时添加一条 CSS 规则，分别匹配图标栏的 ID 和侧边栏按钮的属性。停用时移除样式。无需构建，也不需要定时扫描页面。

基于 [130040167 的原拓展](https://github.com/130040167/codexpp-hide-sidebar-recommendations) 修改，遵循 [MIT 许可证](LICENSE)。兼容性修复与验证结果见 [更新记录](CHANGELOG.md)。
