# dqtx-agy-title

Antigravity 桌面端会话自动命名插件（Windows 原生适配版）。

本目录为可安装插件包，包含：
- `hooks.json`：Windows 兼容 `Stop` Hook（`py -3 -X utf8 ./scripts/oil_agy_title.py hook`），每轮对话结束时非阻塞派生后台命名进程；
- `prompts/naming.md`：按用户近期语言维护 `emoji 对象｜目标` 标题；
- `scripts/`：对话摘录解析、默认 `agy` (`Gemini 4 Hydrogen (Low)`) 调用、双通道写回与用量统计；
- `skills/dqtx-agy-title/`：对话内预览、手动重命名、锁定/解锁、暂停/恢复与切换内置模型的管理 Skill。

完整说明、安装方式、兼容范围与数据边界见仓库根目录 [README.md](../README.md)。
