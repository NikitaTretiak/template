set -eu
YEAR=$(date +%Y)
AUTHOR="Nikita Tretiak"
git ls-files | while IFS= read -r f; do
  case "$f" in
    *.py|*.sh|*.rb|*.pl|*.yml|*.yaml|*.toml) C="#" ;;
    *.lua|*.sql|*.hs) C="--" ;;
    *.js|*.ts|*.jsx|*.tsx|*.go|*.rs|*.c|*.h|*.cpp|*.hpp|*.java|*.kt|*.swift|*.php|*.css|*.scss) C="//" ;;
    *) continue ;;
  esac
  if grep -q "SPDX-License-Identifier" "$f"; then continue; fi
  first=$(head -n 1 "$f")
  tmp=$(mktemp)
  {
    case "$first" in
      "#!"*) printf '%s\n' "$first" ;;
    esac
    printf '%s Copyright (c) %s %s\n' "$C" "$YEAR" "$AUTHOR"
    printf '%s SPDX-License-Identifier: AGPL-3.0-or-later\n' "$C"
    printf '%s Additional terms under AGPLv3 section 7: see NOTICE.\n' "$C"
    case "$first" in
      "#!"*) tail -n +2 "$f" ;;
      *) cat "$f" ;;
    esac
  } > "$tmp"
  cat "$tmp" > "$f"
  rm -f "$tmp"
done
