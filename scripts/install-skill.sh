#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/Mohrimn/legacy-dotnet-agent-kit.git"
TARBALL_URL_BASE="https://github.com/Mohrimn/legacy-dotnet-agent-kit/archive/refs/heads"
REF="main"
SKILL_NAME="legacy-dotnet-agent-kit"
FORCE=0
DEST_ROOT="${CODEX_HOME:-$HOME/.codex}/skills"

usage() {
  cat <<'USAGE'
Install LegacyDotnetAgentKit into Codex skills.

Usage:
  install-skill.sh [--force] [--ref <git-ref>] [--dest <skills-dir>]

Options:
  --force              Replace an existing installed skill directory.
  --ref <git-ref>      Git branch, tag, or ref to install. Default: main.
  --dest <skills-dir>  Skill install root. Default: ${CODEX_HOME:-$HOME/.codex}/skills.
  -h, --help           Show this help.
USAGE
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --force)
      FORCE=1
      shift
      ;;
    --ref)
      if [[ $# -lt 2 ]]; then
        echo "Missing value for --ref" >&2
        exit 2
      fi
      REF="$2"
      shift 2
      ;;
    --dest)
      if [[ $# -lt 2 ]]; then
        echo "Missing value for --dest" >&2
        exit 2
      fi
      DEST_ROOT="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

DEST="$DEST_ROOT/$SKILL_NAME"

if [[ -e "$DEST" ]]; then
  if [[ "$FORCE" -ne 1 ]]; then
    echo "Skill already exists at $DEST"
    echo "Re-run with --force to replace it."
    exit 1
  fi
  rm -rf "$DEST"
fi

TMP_DIR="$(mktemp -d)"
cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

SOURCE_SKILL=""

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null 2>&1 && pwd || true)"
LOCAL_SKILL="$SCRIPT_DIR/../skills/$SKILL_NAME"

if [[ -f "$LOCAL_SKILL/SKILL.md" ]]; then
  SOURCE_SKILL="$LOCAL_SKILL"
elif command -v git >/dev/null 2>&1; then
  git clone --depth 1 --branch "$REF" "$REPO_URL" "$TMP_DIR/repo" >/dev/null 2>&1 || {
    echo "Git clone failed for $REPO_URL ref $REF" >&2
    exit 1
  }
  SOURCE_SKILL="$TMP_DIR/repo/skills/$SKILL_NAME"
elif command -v curl >/dev/null 2>&1 && command -v tar >/dev/null 2>&1; then
  curl -fsSL "$TARBALL_URL_BASE/$REF.tar.gz" -o "$TMP_DIR/repo.tar.gz"
  mkdir -p "$TMP_DIR/repo"
  tar -xzf "$TMP_DIR/repo.tar.gz" -C "$TMP_DIR/repo" --strip-components=1
  SOURCE_SKILL="$TMP_DIR/repo/skills/$SKILL_NAME"
else
  echo "Install requires git, or curl and tar." >&2
  exit 1
fi

if [[ ! -f "$SOURCE_SKILL/SKILL.md" ]]; then
  echo "Could not find skill at skills/$SKILL_NAME in ref $REF" >&2
  exit 1
fi

mkdir -p "$DEST_ROOT"
cp -R "$SOURCE_SKILL" "$DEST"

echo "Installed $SKILL_NAME to $DEST"
echo "Restart Codex to pick up the new skill."
