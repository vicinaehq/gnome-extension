#!/usr/bin/env bash

set -e

# ==============================================================================
# Extracts the translatable strings into po/vicinae@dagimg-dot.pot and merges
# them into every po/*.po. Run it after changing user-visible text. New
# languages start from the template: msginit -i po/vicinae@dagimg-dot.pot -l <lang>
# ==============================================================================

cd "$(dirname "$0")/.."

UUID="vicinae@dagimg-dot"
POT="po/$UUID.pot"

mapfile -t TS_FILES < <(find src -name '*.ts' | sort)
mapfile -t UI_FILES < <(find src/ui -name '*.ui' | sort)

xgettext --from-code=UTF-8 --language=JavaScript --keyword=_ \
	--package-name="$UUID" --add-comments=Translators: \
	-o "$POT" "${TS_FILES[@]}"
xgettext --from-code=UTF-8 --language=Glade -j -o "$POT" "${UI_FILES[@]}"

for PO_FILE in po/*.po; do
	[ -e "$PO_FILE" ] || continue
	msgmerge --quiet --update --backup=none "$PO_FILE" "$POT"
done

echo "Updated $POT"
