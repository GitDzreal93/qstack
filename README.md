# QStack

基于钱学森工程控制论五要素的通用工程工作流，适用于 Claude Code、Codex CLI、Cursor。

## 安装

### Claude Code

```bash
# 在项目目录下执行
mkdir -p .claude/skills
curl -sfL https://raw.githubusercontent.com/<USER>/qstack/main/qstack.skill \
  -o .claude/skills/qstack.skill
```

在 `.claude/CLAUDE.md` 中添加触发规则：

```markdown
接到任何工程任务，先过 `qstack` skill 的五要素校验再动手：
- 架构/编码/调试/Review → `qstack`
- 产生可复用经验 → `qstack` 存入技能库
- 日终/收工 → `qstack` 日终梳理
```

### Codex CLI

```bash
# 在项目目录下执行
mkdir -p .agents/skills/qstack/references
curl -sfL https://raw.githubusercontent.com/<USER>/qstack/main/src/SKILL.md \
  -o .agents/skills/qstack/SKILL.md
curl -sfL https://raw.githubusercontent.com/<USER>/qstack/main/src/agents/openai.yaml \
  -o .agents/skills/qstack/agents/openai.yaml
```

Codex CLI 会自动发现 `.agents/skills/` 下的 skill，输入 `/qstack` 调用。

### Cursor

```bash
# 在项目目录下执行
mkdir -p .cursor/rules
curl -sfL https://raw.githubusercontent.com/<USER>/qstack/main/cursor/qstack.mdc \
  -o .cursor/rules/qstack.mdc
```

Rule 为 agent-requested 模式，Cursor 会在相关工程任务中自动调用。也可以在对话中 `@qstack` 手动触发。

### 一键安装

克隆本仓库后：

```bash
git clone https://github.com/<USER>/qstack.git
cd your-project

# 安装到 Claude Code
../qstack/install.sh . claude

# 安装到 Codex CLI
../qstack/install.sh . codex

# 安装到 Cursor
../qstack/install.sh . cursor

# 全部安装
../qstack/install.sh . all
```

## 仓库结构

```
qstack/
├── qstack.skill              ← Claude Code 格式（zip 包）
├── src/
│   ├── SKILL.md              ← 核心内容（Claude Code / Codex CLI 共用）
│   └── agents/
│       └── openai.yaml       ← Codex CLI UI 配置（可选）
├── cursor/
│   └── qstack.mdc            ← Cursor 格式
├── install.sh                ← 安装脚本
├── Makefile                  ← 构建所有格式
└── README.md
```

修改内容后重新构建：

```bash
make all     # 生成所有格式
make claude  # 仅 Claude Code
make codex   # 仅 Codex CLI
make cursor  # 仅 Cursor
```

## 核心内容

### 五要素校验（按任务复杂度分级）

| 任务类型 | 校验方式 |
|---|---|
| **简单**（改字段、写小函数） | 只过 ①目标 + ③边界，2秒心算 |
| **中等**（模块设计、调复杂bug） | 过①②③，回答开头点出关键判断 |
| **复杂**（架构设计、系统重构、技术选型） | 完整五要素结构化输出 |

### ① 目标函数
需求的本质是什么？成功的标准是什么？隐含约束条件有哪些？

### ② 反馈回路
系统怎么知道自己对不对？测试、日志、监控是否完整？

### ③ 系统边界
这个模块负责什么、不负责什么？接口契约是什么？

### ④ 时滞与稳定性
哪里会慢、哪里会抖？异步处理了吗？重试和超时是否合理？

### ⑤ 最优控制
在现有约束下，这是最好的路径吗？是否过度设计？

### 覆盖阶段

| 阶段 | 五要素检查清单 |
|---|---|
| 架构设计 | 系统目标 → 数据流向 → 模块划分 → 关键路径 → 复杂度控制 |
| 编码实现 | 函数清晰 → 输入输出 → 错误处理 → 资源管理 → 简化 |
| 调试排查 | 预期差距 → 反馈链路 → 边界定位 → 竞态检查 → 最小复现 |
| Code Review | 可读性 → 错误处理 → 职责边界 → 性能隐患 → 复杂度 |

### 技能沉淀

任务中产生可复用的经验时随手记录，日终按五要素分类梳理。

快速录入格式：

```
[场景] → [做法] → [结果/效果]
```

## 原理

基于钱学森工程控制论，将工程思维固化为可重复的工作流。控制论关注系统如何通过目标设定、反馈调节、边界划分、时滞处理和最优控制来保持稳定和高效——这正是软件工程需要的思维框架。

## 许可证

MIT
