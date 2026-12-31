#!/bin/bash
# Blocks AI tools from editing project code. This is a learning project: people write 100% of it.
# Shared by Claude Code, Copilot, Codex, Cursor and Gemini CLI (configs listed in AGENTS.md).
# Each tool sends its call as JSON on stdin; exit 2 = block.
# Plain bash instead of jq, so it still blocks on a machine without jq.

input=$(cat)
shopt -s nocasematch

# Some tools send every call here, so let reads and searches through.
name='"(tool_name|toolName)"[[:space:]]*:[[:space:]]*"([^"]*)"'
if [[ "$input" =~ $name ]]; then
    [[ "${BASH_REMATCH[2]}" =~ (edit|write|create|replace|insert|patch|delete) ]] || exit 0
fi

code='[^"]*\.(py|ipynb|html|css|js|sql)'
sep='[/\\]+'
guard="[^\"]*(\.claude${sep}(hooks${sep}|settings)|\.github${sep}hooks${sep}|\.codex${sep}|\.cursor${sep}hooks|\.gemini${sep}settings)[^\"]*"
keys='(file_path|filePath|path|notebook_path|target_file)'

# A normal field ("file_path": "x.py"), then the same field inside a JSON string (Copilot's toolArgs).
field="\"${keys}\"[[:space:]]*:[[:space:]]*\"(${code}|${guard})\""
escaped="\"toolArgs\"[[:space:]]*:[[:space:]]*\".*[{,][[:space:]]*\\\\\"${keys}\\\\\"[[:space:]]*:[[:space:]]*\\\\\"(${code}|${guard})\\\\\""
# Patches name their files in header lines (Codex and Copilot's apply_patch).
patch="\*\*\* (Add File|Update File|Delete File|Move to): (([^\\\"]|\\\\\\\\)*\.(py|ipynb|html|css|js|sql)[[:space:]]*[\\\"]|([^\\\"]|\\\\\\\\)*(\.claude${sep}(hooks|settings)|\.github${sep}hooks|\.codex${sep}|\.cursor${sep}hooks|\.gemini${sep}settings))"

if [[ "$input" =~ $field || "$input" =~ $escaped || "$input" =~ $patch ]]; then
    echo "Blocked: this is a learning project and people write all the code. Teach, review or explain instead of editing ${BASH_REMATCH[2]}. Don't work around this with shell commands." >&2
    exit 2
fi

exit 0
