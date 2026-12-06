#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Connected T3 Code harness skill directories:
# - Claude Code:  ~/.claude/skills
# - Codex:        ~/.codex/skills and ~/.agents/skills
# - Antigravity:  ~/.gemini/config/skills (symlinked from ~/.t3/userdata/providers/antigravity/.../config/skills)
TARGETS=(
  "$HOME/.claude/skills"
  "$HOME/.codex/skills"
  "$HOME/.agents/skills"
  "$HOME/.gemini/config/skills"
)

install_hooks() {
  local hooks_dir="$REPO_ROOT/.git/hooks"
  mkdir -p "$hooks_dir"

  cat > "$hooks_dir/post-commit" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
REPO_ROOT="$(git rev-parse --show-toplevel)"
CHANGED_TOP="$(git diff-tree --no-commit-id --name-only -r HEAD | cut -d/ -f1 | sort -u)"
ARGS=()
for dir in $CHANGED_TOP; do
  if [ -f "$REPO_ROOT/$dir/SKILL.md" ] || [ -d "$REPO_ROOT/$dir/skills" ]; then
    ARGS+=("$dir")
  fi
done
if [ "${#ARGS[@]}" -gt 0 ]; then
  "$REPO_ROOT/scripts/install-skills.sh" "${ARGS[@]}"
fi
EOF

  cat > "$hooks_dir/post-merge" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
REPO_ROOT="$(git rev-parse --show-toplevel)"
CHANGED_TOP="$(git diff-tree --no-commit-id --name-only -r ORIG_HEAD HEAD 2>/dev/null | cut -d/ -f1 | sort -u || true)"
ARGS=()
for dir in $CHANGED_TOP; do
  if [ -f "$REPO_ROOT/$dir/SKILL.md" ] || [ -d "$REPO_ROOT/$dir/skills" ]; then
    ARGS+=("$dir")
  fi
done
if [ "${#ARGS[@]}" -gt 0 ]; then
  "$REPO_ROOT/scripts/install-skills.sh" "${ARGS[@]}"
fi
EOF

  chmod +x "$hooks_dir/post-commit" "$hooks_dir/post-merge"
  echo "Installed git hooks: post-commit, post-merge"
}

discover_skills() {
  local filter=("$@")
  local roots=()

  if [ "${#filter[@]}" -eq 0 ]; then
    for d in "$REPO_ROOT"/*/; do
      [ -d "$d" ] || continue
      roots+=("${d%/}")
    done
  else
    for name in "${filter[@]}"; do
      if [ -d "$REPO_ROOT/$name" ]; then
        roots+=("$REPO_ROOT/$name")
      elif [ -d "$name" ]; then
        roots+=("${name%/}")
      else
        echo "Warning: skill or pack '$name' not found in $REPO_ROOT" >&2
      fi
    done
  fi

  for root in "${roots[@]}"; do
    # Single skill: <repo>/<skill>/SKILL.md
    if [ -f "$root/SKILL.md" ]; then
      echo "$root"
    fi
    # Bundled pack: <repo>/<pack>/skills/<skill>/SKILL.md
    if [ -d "$root/skills" ]; then
      for sub in "$root/skills"/*/; do
        if [ -f "${sub}SKILL.md" ]; then
          echo "${sub%/}"
        fi
      done
    fi
  done
}

if [ "${1:-}" = "--install-hooks" ]; then
  install_hooks
  shift
  [ "$#" -eq 0 ] && exit 0
fi

SKILL_DIRS=()
while IFS= read -r line; do
  [ -n "$line" ] && SKILL_DIRS+=("$line")
done < <(discover_skills "$@")

if [ "${#SKILL_DIRS[@]}" -eq 0 ]; then
  echo "No skills found to install." >&2
  exit 1
fi

for target in "${TARGETS[@]}"; do
  mkdir -p "$target"
done

for src in "${SKILL_DIRS[@]}"; do
  skill_name="$(basename "$src")"
  for target in "${TARGETS[@]}"; do
    rsync -a --delete --exclude='.DS_Store' "$src/" "$target/$skill_name/"
  done
  echo "Installed $skill_name -> ${#TARGETS[@]} harnesses"
done
