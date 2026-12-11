#!/bin/bash
set -euo pipefail
# SDK proposals may modify only product pins and their direct consumers.
while IFS= read -r -d '' path; do
  case "$path" in
    .devcontainer/devcontainer.json|.github/workflows/prismpm.yml|prismpm.lock|standards.lock) ;;
    *) printf 'SDK proposal changes an unrelated path: %s\n' "$path" >&2; exit 1 ;;
  esac
done < <(git diff --name-only -z HEAD)
test -z "$(git ls-files --others --exclude-standard)"
