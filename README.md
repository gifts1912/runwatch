# Scheduled Task Monitor · RunWatch

Scheduled Task Monitor — Check scheduled reports against receipts and business dates. Separate delivery, execution, model and file evidence. Local processing on your computer.

[中文使用指南](packages/harness/README.zh.md) · [English guide](packages/harness/README.md) · [Zhiyuan Vision tools](https://www.zhiyuanv.com/software.html?lang=en)

## Try it in DeepSeek Harness

Check the CSV, time zone, working days and date column against the receipt. Use the write digest to link the file to the run.

[See the walkthrough](https://www.zhiyuanv.com/en/deepseek-harness-runwatch-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=runwatch)

用工作区里的 CSV 和对应回执复查。核对时区、工作日和日期列，再检查写入摘要能否把文件关联到本次任务。

[操作教程](https://www.zhiyuanv.com/deepseek-harness-runwatch-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=runwatch)

## Install

```bash
dsh plugin --profile web add dsh-runwatch
```

Use DeepSeek Harness 0.4.0-rc.1. Choose the profile you run, close it before installation, then restart it. Each profile has its own plugin list.

```bash
dsh plugin --profile web add dsh-runwatch@0.1.2
```

For Desktop, start it once, quit it fully, then install into its desktop profile.

```bash
dsh plugin --profile desktop add dsh-runwatch@0.1.2
```

If your registry has not picked up the release or your package manager delays new versions, download the [release archive](https://github.com/gifts1912/runwatch/releases/download/v0.1.2/dsh-runwatch-0.1.2.tgz). From the folder containing that file, run the following command for the web profile. Replace web with desktop for the desktop application.

```bash
dsh plugin --profile web add ./dsh-runwatch-0.1.2.tgz
```

![RunWatch demo](assets/demo-runwatch-en.gif)

## Features

- Check scheduled reports against receipts and business dates
- Separate delivery, execution, model and file evidence
- Process files locally without uploading source data

## Example

Open a local workspace in Harness. Click Try Demo in the welcome area to explore the sample in the right panel. For your own work, open the plugin from the document preview toolbar. Use paths relative to the open workspace and review any confirmation in the panel before allowing a write.

Opening More tools requests and caches a list from ZhiyuanV as needed. It sends the plugin name, version, language, host, OS and display settings. Workspace paths, files and conversations stay out of this request.

## Uninstall

Close the running profile before removing the package. Use the same profile you chose when installing.

```bash
dsh plugin --profile web remove dsh-runwatch
```

## 中文安装

定时任务巡检 · RunWatch 适用于 DeepSeek Harness 0.4.0-rc.1。网页端和桌面端的插件分别安装。请先关闭对应的应用，按上方步骤安装，重启后点击「体验示例」。可在工作台右上角打开「更多工具」查看产品目录。

## RunWatch · 定时任务巡检

定时任务巡检：核对计划回执和报表业务日，区分投递、执行、模型和文件证据。离线核对，不自动重跑，本机处理。

打开「更多工具」时，插件会按需向智元视界请求并缓存工具清单。请求包含插件名、版本、语言、宿主、系统和展示配置，不含工作区路径、文件或对话内容。

从 Harness 本机工作区的文档预览工具栏进入，右下角可体验内置示例。文件路径相对当前工作区，输出目录需已存在。确认操作请在本机页面执行。

操作顺序　preview → list-exceptions → explain

### 本机核对

先在工作区放好规则和回执。下面两段分别保存为 `rule.json` 和 `receipt.json`，另建 `daily.csv`，首行填入 `id,date,sales`，第二行填入 `0001,2026-12-28,100`。

```json
{"taskId":"daily","rev":1,"zone":"Asia/Shanghai","graceMinutes":5,"day":"previous","relativePattern":"daily.csv","dateColumn":"date","required":["sales"],"keyColumn":"id","minRows":1}
```

```json
{"scheduledAt":"2026-12-29T01:00:00Z","messageId":"m","sessionId":"s","turnId":"t","terminal":"success","gap":false}
```

先试算再记入回放。示例缺少可核实的写入摘要，结果应为归属待核。仅在可信的写入事件能提供同一文件版本的 SHA-256 时传入 `writeDigest`。可用 `{date}` 命名日报，`previousWorkday` 跳过周末和 `excludedDates`。

在 Harness 工作区可用真实任务 ID 和规则版本订阅当前会话的历史回执。每 30 秒读取最近 100 条，暂停或退出宿主后停止。默认只核查当前会话。勾选「同时核查此任务在当前工作区新建的会话」后，也会核对此任务在同一工作区的目标会话。不同工作区的回执不会读入。

仅当计划消息与单一回合可关联、内置 write 工具成功写入目标路径、回合正常完成、文件内容摘要及报表规则均符合时才可验收。使用 Shell、批量混合指令、缺失证据或文件被覆盖时不能确认归属。回执不区分手动与定时触发，不用于推断漏投。模型要求按实际执行记录核对。

## Distribution

The prebuilt Harness plugin is in [packages/harness](packages/harness). See [license terms](packages/harness/LICENSE.md). This independent plugin is published by Zhiyuan Vision.

## Local MCP and CLI

Node.js 24 or newer is required. Inspect the command list before using real files. Run this in a directory you control.

```bash
npx -y runwatch-mcp@0.1.2 describe
npx -y runwatch-mcp@0.1.2 serve --open
```

Use `npx -y runwatch-mcp@0.1.2 mcp` for stdio. To register with one of Cursor, Claude Code or Codex, use `npx -y runwatch-mcp@0.1.2 install --hosts cursor`, substituting `claude-code` or `codex` as needed. Use `uninstall` with the same host to remove registration. The local panel uses paths relative to the current workspace. Confirm any writes in the panel. The standalone CLI cannot observe live Harness sessions. Skill-only installations have no direct access to your computer.

## 本机使用

在自己的测试工作区中运行，先试用内置示例。需要实时会话的功能只能在支持的 Harness 宿主内使用，独立模式仅处理已提供的本地资料或离线记录。确认写入前请核对范围和目标目录。不要将凭据、私人会话或原始名单粘贴到外部服务。遇到问题时请在 [Issues](https://github.com/gifts1912/runwatch/issues) 提供版本、复现步骤与脱敏示例。

![RunWatch 中文示例](assets/demo-runwatch-zh.gif)

## DeepSeek Harness

[定时任务显示成功，为什么日报没更新？](https://www.zhiyuanv.com/deepseek-harness-runwatch-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=runwatch) · [智能体运维](https://www.zhiyuanv.com/deepseek-harness-agents-workflows.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=runwatch)

点击「体验示例」。先看投递、执行两项，再看下方的报表和行号。 示例已投递、执行成功，但第 2 行的日期过期，最终核验未通过。

[Why is yesterday’s report still there after a successful run?](https://www.zhiyuanv.com/en/deepseek-harness-runwatch-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=runwatch) · [Agent operations](https://www.zhiyuanv.com/en/deepseek-harness-agents-workflows.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=runwatch)

Run the built-in example and compare delivery and execution with the report row below them. Delivery and execution succeed. Row 2 is stale, so verification fails.

[More local tools by Zhiyuan Vision](https://www.zhiyuanv.com/software.html?utm_source=github_crosspromo)
