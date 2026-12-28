#!/usr/bin/env bash
# Installs the project-init skill into AI tool skill directories.
#   ./scripts/install.sh              # universal dir only (~/.agents/skills)
#   ./scripts/install.sh --all        # every known location
#   ./scripts/install.sh claude cursor   # specific targets
#   ./scripts/install.sh --list       # show targets and exit
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/../skills/project-init" && pwd)"
[ -f "$SRC/SKILL.md" ] || { echo "no SKILL.md under $SRC" >&2; exit 1; }

# No associative arrays: macOS ships bash 3.2.
ALL="agents claude codex cursor copilot antigravity gemini windsurf kiro devin amp opencode roo"

target_dir() {
  case "$1" in
    agents)      echo "$HOME/.agents/skills" ;;            # Devin, Cursor, Codex, Copilot, Gemini CLI, Zed, Cline
    claude)      echo "$HOME/.claude/skills" ;;            # Claude Code
    codex)       echo "$HOME/.codex/skills" ;;             # Codex (legacy path, still read)
    cursor)      echo "$HOME/.cursor/skills" ;;            # Cursor native
    copilot)     echo "$HOME/.copilot/skills" ;;           # VS Code Copilot / Copilot CLI
    antigravity) echo "$HOME/.gemini/config/skills" ;;     # Antigravity IDE + CLI (global)
    gemini)      echo "$HOME/.gemini/skills" ;;            # Gemini CLI
    windsurf)    echo "$HOME/.codeium/windsurf/skills" ;;  # Windsurf
    kiro)        echo "$HOME/.kiro/skills" ;;              # Kiro
    devin)       echo "${APPDATA:-$HOME/.config}/devin/skills" ;;  # Devin CLI native (%APPDATA% on Win)
    amp)         echo "$HOME/.config/agents/skills" ;;     # Amp
    opencode)    echo "$HOME/.config/opencode/skills" ;;   # OpenCode
    roo)         echo "$HOME/.roo/skills" ;;               # Roo Code
    *)           return 1 ;;
  esac
}

if [[ "${1:-}" == "--list" ]]; then
  for k in $ALL; do printf '%-12s %s\n' "$k" "$(target_dir "$k")"; done; exit 0
fi

if [[ "${1:-}" == "--all" ]]; then
  read -r -a chosen <<< "$ALL"
elif [[ $# -eq 0 ]]; then
  chosen=(agents)
else
  chosen=("$@")
fi

for t in "${chosen[@]}"; do
  base="$(target_dir "$t")" || { echo "unknown target '$t' (use --list)" >&2; continue; }
  dest="$base/project-init"
  mkdir -p "$dest"
  cp -r "$SRC/." "$dest/"
  echo "installed -> $dest"
done
echo "Done. Invoke with /project-init (or \$project-init in Codex)."
