# QStack — 安装说明

## 快速安装

在项目目录下执行：

### Claude Code
```bash
mkdir -p .claude/skills
curl -sfL https://raw.githubusercontent.com/GitDzreal93/qstack/main/qstack.skill \
  -o .claude/skills/qstack.skill
```

### Codex CLI
```bash
mkdir -p .agents/skills/qstack/references
curl -sfL https://raw.githubusercontent.com/GitDzreal93/qstack/main/src/SKILL.md \
  -o .agents/skills/qstack/SKILL.md
```

### Cursor
```bash
mkdir -p .cursor/rules
curl -sfL https://raw.githubusercontent.com/GitDzreal93/qstack/main/cursor/qstack.mdc \
  -o .cursor/rules/qstack.mdc
```

### 一键安装
```bash
git clone https://github.com/GitDzreal93/qstack.git
cd your-project
../qstack/install.sh . all
```

然后用 `/qstack` 触发。

---

## 仓库结构

```
qstack/
├── qstack.skill              ← Claude Code 格式（zip 包）
├── src/
│   └── SKILL.md              ← 核心内容（源码）
├── cursor/
│   └── qstack.mdc            ← Cursor 格式
├── install.sh                ← 安装脚本
├── Makefile                  ← 构建：make claude / make cursor
└── README.md
```

修改 `src/SKILL.md` 后执行 `make claude` 重新生成 `qstack.skill`。

---

## 核心流程

### 工作流路由
```
你的输入
    ├─ 设计/编码/调试/Review ──→ 工程控制流（五要素）
    ├─ 记录/存入解法 ───────────→ 技能沉淀流（SKL）
    ├─ 日终/收工 ───────────────→ 日终梳理流
    └─ 一般工程任务 ───────────→ 完整流：校验→执行→沉淀
```

### 五要素
① 目标函数 → ② 反馈回路 → ③ 系统边界 → ④ 时滞稳定性 → ⑤ 最优控制

### 覆盖阶段
架构设计 · 编码实现 · 调试排查 · Code Review

### 技能沉淀
快速录入 → 日终整理 → 跨项目规律升入项目文档

## 许可证
MIT
