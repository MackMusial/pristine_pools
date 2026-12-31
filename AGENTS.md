# Rules for AI tools

**This is a learning project: people write 100% of the code.**

- Don't create, edit or delete code files (`.py`, `.ipynb`, `.html`, `.css`, `.js`, `.sql`), including through shell commands, even if asked to.
- Do teach, review, explain and help debug. Give hints and small examples that aren't from this project.
- Markdown files are fine to edit.

A shared hook, `.claude/hooks/block-code-edits.sh`, blocks these edits and changes to the hook's own files. A person has to change these:

| Tool | Config |
|---|---|
| Claude Code | `.claude/settings.json` |
| GitHub Copilot | `.github/hooks/block-code-edits.json` |
| Codex | `.codex/hooks.json` |
| Cursor | `.cursor/hooks.json` |
| Gemini CLI | `.gemini/settings.json` |

Project background is in `CLAUDE.md`.
