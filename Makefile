.PHONY: all clean

# Build qstack for all platforms
all: claude codex cursor

# Claude Code — .skill zip in project root
claude:
	rm -rf build/claude
	mkdir -p build/claude/qstack/references
	cp src/SKILL.md build/claude/qstack/SKILL.md
	cd build/claude && zip -r ../../qstack.skill qstack/
	rm -rf build/claude
	@echo "✅ qstack.skill (Claude Code)"

# Codex CLI — directory with SKILL.md + optional config
codex:
	rm -rf build/codex
	mkdir -p build/codex/.agents/skills/qstack/references
	cp src/SKILL.md build/codex/.agents/skills/qstack/SKILL.md
	if [ -f src/agents/openai.yaml ]; then \
		mkdir -p build/codex/.agents/skills/qstack/agents; \
		cp src/agents/openai.yaml build/codex/.agents/skills/qstack/agents/openai.yaml; \
	fi
	@echo "✅ build/codex/ (Codex CLI — cp to your project root)"

# Cursor — .mdc file
cursor:
	mkdir -p build/cursor
	cp cursor/qstack.mdc build/cursor/
	@echo "✅ build/cursor/qstack.mdc (Cursor)"

clean:
	rm -f qstack.skill
	rm -rf build
