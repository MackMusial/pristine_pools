#!/bin/bash
# Blocks Claude from editing project code. This is a learning project: people write 100% of it.
# Claude Code sends the tool call as JSON on stdin; exit 2 = block.
# Plain bash instead of jq, so it still blocks on a machine without jq.

input=$(cat)
shopt -s nocasematch

pattern='"(file_path|notebook_path)"[[:space:]]*:[[:space:]]*"([^"]*\.(py|ipynb|html|css|js|sql))"'

if [[ "$input" =~ $pattern ]]; then
    echo "Blocked: this is a learning project and people write all the code. Teach, review or explain instead of editing ${BASH_REMATCH[2]}. Don't work around this with shell commands." >&2
    exit 2
fi

guard='"file_path"[[:space:]]*:[[:space:]]*"([^"]*\.claude[/\\]+(hooks[/\\]+[^"]*|settings(\.local)?\.json))"'

if [[ "$input" =~ $guard ]]; then
    echo "Blocked: this file is part of the hook that keeps Claude from writing code. A person has to change ${BASH_REMATCH[1]}." >&2
    exit 2
fi

exit 0
