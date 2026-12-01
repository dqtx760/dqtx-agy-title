<p align="center">
  <img src="./assets/readme/hero.svg" width="100%" alt="dqtx-agy-title：Antigravity 桌面端 Windows 与 macOS 双端自动命名插件，将侧边栏会话标题整理为「类别 emoji 对象｜核心目标」格式">
</p>

<p align="center">
  <strong>Windows &amp; macOS / Linux 双端开箱即用</strong> · 基于 <a href="https://github.com/oil-oil/oil-agy-title">oil-agy-title</a> 深度适配改造
</p>

---

## 解决什么问题

Antigravity 桌面端默认只在第一轮自动起一次标题，经常起成笼统的英文短语；聊着聊着换了主题，或者同时开着十几个会话时，侧边栏很难一眼分清每条在做什么。

`dqtx-agy-title` 把标题维护从主对话拆出去，每轮结束后在后台静默检查最近几轮需求，统一整理成 **`类别 emoji 对象｜核心目标`**，并且原生打通了 **Windows + `Gemini 4 Hydrogen (Low)`**：

- **Windows 原生适配**：自动探测 `%LOCALAPPDATA%\agy\bin\agy.exe`，`install.ps1` 与 `install.sh` 分别写入对应平台的 `Stop` Hook，双端开箱即用。
- **开箱可用的轻量模型**：默认使用当前 `agy` CLI 支持的 `Gemini 4 Hydrogen (Low)`，复用本机 Antigravity 登录，无需额外 API Key。
- **跟着用户的语言走**：依据最近几轮用户表达需求的主要语言决定标题语言，不被代码、日志或旧英文标题带偏。
- **不覆写手动标题**：检测到你在桌面端手动修改标题后自动锁定该会话；纯确认回复（「好的」「继续」）自动跳过，避免无效消耗。

---

## 工作原理

<p align="center">
  <img src="./assets/readme/workflow.svg" width="100%" alt="dqtx-agy-title 工作原理：Stop Hook 在 60ms 内派生后台 Worker，过滤闲聊与手动锁定会话后调用 agy CLI 生成标题，并通过 RPC 或原子写 .pbtxt 写回">
</p>

## 类别与命名格式

标题按持续工作的产物归类，不随「提交」「测试」等临时动作频繁换图标：

| 类别 | emoji | 适用场景 | 示例 |
| --- | :---: | --- | --- |
| 工具开发 | 🧩 | 功能开发、缺陷修复、插件、Skill 与自动化脚本 | `🧩 dqtx-agy-title｜双端适配` |
| 内容制作 | 🎬 | 视频选题、脚本、拍摄、剪辑与发布 | `🎬 图像模型对比｜视频策划` |
| 对比调研 | 🔎 | 模型对比、方案评估、资料与岗位调研 | `🔎 向量数据库｜检索方案对比` |
| 页面设计 | 🎨 | 界面布局、视觉稿、动效与样式还原 | `🎨 登录表单｜布局优化` |
| 方法整理 | 📝 | 规范文档、操作指南、文章与演示文稿 | `📝 镜头语言｜制作方法整理` |
| 日程安排 | 📅 | 带明确时间节点的日程、提醒与待办 | `📅 周一例会｜议程整理` |
| 环境配置 | ⚙️ | 安装、权限、账号与本地运行环境配置 | `⚙️ agy CLI｜安装与模型配置` |
| 一般讨论 | 💬 | 有明确对象但不属于以上类别的讨论 | `💬 团队分工｜边界讨论` |

---

## 快速安装

### 前置依赖

1. **Python 3.9+**（Windows 建议安装官方 Python 并勾选 `py` 启动器；macOS 可用系统或 Homebrew `python3`）
2. **Antigravity 桌面端** 与 **已安装并登录的 `agy` CLI**：
   - Windows (PowerShell)：`irm https://antigravity.google/cli/install.ps1 | iex`
   - macOS / Linux：`curl -fsSL https://antigravity.google/cli/install.sh | bash`

> 本插件依赖根目录的 `hooks.json` 触发后台命名，请使用下方一键脚本安装完整插件包（不要仅安装单个 Skill）。

### Windows (PowerShell)

```powershell
git clone https://github.com/dqtx760/dqtx-agy-title.git
cd dqtx-agy-title
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

卸载：`powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1 -Uninstall`

### macOS / Linux

```bash
git clone https://github.com/dqtx760/dqtx-agy-title.git
cd dqtx-agy-title
chmod +x ./install.sh
./install.sh
```

卸载：`./install.sh --uninstall`

安装完成后**新开一个 Antigravity 会话**即可生效（若刚安装 `agy` CLI，建议重启一次客户端让 `PATH` 生效）。

---

## 日常使用与测试

安装后可以直接在对话中对 Antigravity 说：

- 「检查 `dqtx-agy-title` 的运行状态和 Hook」
- 「预览当前对话的新标题」 / 「给当前对话重新命名」
- 「固定当前对话的标题」 / 「解锁当前对话标题」
- 「暂停自动命名」 / 「恢复自动命名」
- 「查看自动命名模型用量」
- 「把命名模型换成 `Gemini 4 Carbon (Low)`」

本地单元测试（仅用 Python 标准库，不调用真实模型、不触碰真实会话）：

```bash
# Windows
py -3 -X utf8 -m unittest discover -s plugin/tests -v

# macOS / Linux
python3 -m unittest discover -s plugin/tests -v
```

## 👨‍💻 关于我

**大强同学（Derek Zhao）**
AI 工具与工作流实践者 · GitHub 开源项目作者

我在 Windows、AI Agent、Obsidian 和个人网站这些真实场景里，
把能跑通的工具、Skill 和流程，整理成可复用的开源项目与交付方案。

- 文章与工具：[dqtx.cc](https://www.dqtx.cc/) · [os.dqtx.cc](https://os.dqtx.cc/) · [blog.dqtx.cc](https://blog.dqtx.cc/)
- 关注更新：[B 站](https://space.bilibili.com/491358682/upload/video) · [YouTube](https://www.youtube.com/@dqtx760/videos) · [即刻](https://web.okjike.com/u/24236868-c3e9-49ef-ab93-93a60e1a25db) · [CSDN](https://blog.csdn.net/2402_82616859?type=blog)
- 公众号：微信搜索「大强同学」

![](https://gitee.com/da-qiang-classmate/typora/raw/master/image/未命名的设计（2）.webp)

卡在安装、配置、报错，或想把 AI 接进自己的工作流，可以直接找我。

## 许可证

[MIT](LICENSE)
