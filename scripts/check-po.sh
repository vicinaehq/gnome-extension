#!/usr/bin/env bash

# ==============================================================================
# Checks every po/*.po for mistakes and shows how much of each is translated.
# ==============================================================================

cd "$(dirname "$0")/.." || exit 1

if ! command -v msgfmt &>/dev/null; then
	echo "ERROR: gettext isn't installed. Install it with your package manager." >&2
	exit 1
fi

STATUS=0
for PO_FILE in po/*.po; do
	echo "$PO_FILE"
	msgfmt -c --statistics -o /dev/null "$PO_FILE" || STATUS=1
done

exit "$STATUS"
