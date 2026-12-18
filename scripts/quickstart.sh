#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="285"
SKILL_SLUG="uxd-heuristic-evaluation-nielsen10"
REPO_URL="https://github.com/vbc-official/uxd-heuristic-evaluation-nielsen10.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Audit Scope" "Specific user flows, screens, or feature modules to evaluate."
  printf '  - %s: %s\n' "User & Domain Context" "Who the users are, their expertise level, and critical business tasks."
  printf '  - %s: %s\n' "Access / Artifacts" "Live staging credentials, screen recordings, or annotated Figma flows."
  printf '  - %s: %s\n' "Design System Reference" "Existing pattern library or style guide to check internal consistency."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Heuristic scorecard summarizing findings across all 10 Nielsen heuristics."
  printf '%s\n' "2. [ ] Detailed issue log with screen reference, heuristic ID, severity (0-4), impact, and recommended fix."
  printf '%s\n' "3. [ ] Prioritized remediation roadmap separating Sev 3-4 blockers from Sev 1-2 polish."
  printf '%s\n' "4. [ ] Cross-reference of systemic consistency gaps against the product's design system."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
