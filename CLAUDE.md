# QStack 开发维护

## 仓库结构
```
qstack/
├── qstack.skill              ← Claude Code 格式（zip 包，由 make claude 生成）
├── src/
│   └── SKILL.md              ← ✅ 核心内容，修改这个文件
│   └── agents/
│       └── openai.yaml       ← Codex CLI 配置（可选）
├── cursor/
│   └── qstack.mdc            ← Cursor 格式
├── install.sh                ← 安装脚本
├── Makefile                  ← 构建命令
└── README.md
```

## 修改后构建
```bash
make all     # 生成所有格式
make claude  # 仅生成 qstack.skill
make cursor  # 仅生成 cursor 格式
```

## 核心变更点（本次优化）
- 合并 hermes-core + hermes-skl 为统一入口
- 新增工作流路由：自动检测用户意图走对应分支
- 新增 SKL → CLAUDE.md 升级条件
- 简化触发规则：一个 `/qstack` 搞定所有场景

## 仓库规则
- 修改 `src/SKILL.md` 后必须 `make claude` 重新打包
- `qstack.skill` 和 `cursor/qstack.mdc` 是从源码构建的产物，不要直接修改
