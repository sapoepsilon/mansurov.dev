#!/bin/sh
# Validate one commit message file: conventional-commit subject, no AI-tool attribution.
# Used by .githooks/commit-msg and .github/workflows/agent-docs.yml.
set -eu
msg_file="$1"
subject=$(head -n1 "$msg_file")
types='feat|fix|chore|docs|refactor|test|style|perf|build|ci|revert'
if ! printf '%s\n' "$subject" | grep -Eq "^(($types)(\([a-z0-9._/-]+\))?!?: .+|Revert \".+\"|Merge .+)$"; then
  echo "commit-msg: subject must be a conventional commit, e.g. 'fix(blog): handle empty posts'" >&2
  echo "  got: $subject" >&2
  exit 1
fi
if grep -v '^#' "$msg_file" | grep -Eiq 'co-authored-by:.*(claude|@anthropic\.com)|generated with \[?claude code|claude\.ai/code|^[[:space:]]*claude-session:|(^|[^[:alnum:]_])anthropic([^[:alnum:]_]|$)'; then
  echo "commit-msg: do not add AI attribution (Co-Authored-By Claude, Generated with Claude Code, claude.ai/code, Claude-Session, Anthropic) to commit messages" >&2
  exit 1
fi
