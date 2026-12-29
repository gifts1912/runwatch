# RunWatch · 定时任务巡检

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
