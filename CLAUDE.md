# QStack Skill 仓库

本仓库包含 `qstack.skill` — 一个 Claude Code 通用工程工作流 skill。

## 开发维护
- `qstack.skill` 是 zip 包，内容在 `qstack/SKILL.md` + `qstack/references/`
- 修改后重新打包：`cd qstack && zip -r ../qstack.skill qstack/`
- `install.sh` 是用户安装脚本

## 使用
- 用户通过 install.sh 或 curl 安装到项目的 `.claude/skills/` 目录
- 确保 CLAUDE.md 中有触发规则指引
