#!/usr/bin/env bash
# Installs the pairing kit into a project for Claude Code (project scope only).
#   From a clone:   bash /path/to/kit-repo/install.sh [project-dir]
#   One-liner:      curl -fsSL <raw-url>/install.sh | bash
#   Remove again:   bash install.sh --uninstall [project-dir]
set -euo pipefail

# Set when the repo is published (owner/name on GitHub).
KIT_REPO="${KIT_REPO:-edvinboyner/claude-pairing-kit}"
KIT_BRANCH="${KIT_BRANCH:-main}"

SKILLS=(kit-orient kit-understand kit-plan kit-tdd kit-explain kit-debug kit-review kit-wrapup spring-boot-4)
RULE_FILE="pairing-mode.md"

mode="install"
if [[ "${1:-}" == "--uninstall" ]]; then mode="uninstall"; shift; fi
TARGET="$(cd "${1:-.}" && pwd)"

if [[ "$mode" == "uninstall" ]]; then
  rm -f "$TARGET/.claude/rules/$RULE_FILE"
  for s in "${SKILLS[@]}"; do rm -rf "$TARGET/.claude/skills/$s"; done
  echo "Removed kit from $TARGET/.claude"
  exit 0
fi

# Locate kit files: next to this script, or download the repo tarball.
SRC=""
if [[ -n "${BASH_SOURCE[0]:-}" && -f "$(dirname "${BASH_SOURCE[0]}")/kit/CLAUDE.md" ]]; then
  SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/kit"
else
  if [[ "$KIT_REPO" == "OWNER/REPO" ]]; then
    echo "KIT_REPO is not set. Run from a clone, or: KIT_REPO=owner/name bash install.sh" >&2
    exit 1
  fi
  TMP="$(mktemp -d)"
  trap 'rm -rf "$TMP"' EXIT
  curl -fsSL "https://github.com/$KIT_REPO/archive/refs/heads/$KIT_BRANCH.tar.gz" | tar -xz -C "$TMP"
  SRC="$(find "$TMP" -maxdepth 2 -type d -name kit | head -1)"
fi

mkdir -p "$TARGET/.claude/rules" "$TARGET/.claude/skills"

# Rules in .claude/rules load at launch next to any existing CLAUDE.md, without editing it.
cp "$SRC/CLAUDE.md" "$TARGET/.claude/rules/$RULE_FILE"
for s in "${SKILLS[@]}"; do
  rm -rf "$TARGET/.claude/skills/$s"
  cp -R "$SRC/skills/$s" "$TARGET/.claude/skills/$s"
done

# Keep the kit out of `git status` locally without touching the project's .gitignore.
if [[ -d "$TARGET/.git" ]]; then
  EXCLUDE="$TARGET/.git/info/exclude"
  mkdir -p "$(dirname "$EXCLUDE")"
  for p in ".claude/rules/$RULE_FILE" "${SKILLS[@]/#/.claude/skills/}"; do
    grep -qxF "$p" "$EXCLUDE" 2>/dev/null || echo "$p" >> "$EXCLUDE"
  done
fi

echo "Installed into $TARGET/.claude"
echo "Start (or restart) Claude Code in $TARGET, then try: /orient"
