#!/usr/bin/env bash

set -e

# ==============================================================================
# Creates po/<lang>.po for a new language from the translation template.
# Usage: new-po.sh <lang>   (a language code, e.g. fr or pt_BR)
# ==============================================================================

cd "$(dirname "$0")/.."

LANG_CODE="$1"
PO_FILE="po/$LANG_CODE.po"

if [[ ! "$LANG_CODE" =~ ^[a-z]{2,3}(_[A-Z]{2})?(@[a-z]+)?$ ]]; then
	echo "Usage: bun run po:new <lang>   (a language code, e.g. fr or pt_BR)" >&2
	exit 1
fi

if [ -e "$PO_FILE" ]; then
	echo "ERROR: $PO_FILE already exists. Edit that file instead." >&2
	exit 1
fi

if ! command -v msginit &>/dev/null; then
	echo "ERROR: gettext isn't installed. Install it with your package manager." >&2
	exit 1
fi

msginit --no-translator -i "po/vicinae@dagimg-dot.pot" -l "$LANG_CODE" -o "$PO_FILE"
echo "Fill in each msgstr, then run: bun run po:check"
