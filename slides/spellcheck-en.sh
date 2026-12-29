#!/bin/bash
# Checks the English text of the slides; see spellcheck-ru.sh for the Russian one.
cd "$(dirname "$0")"
DICT="$PWD/dict-en.txt"
echo "Running English spellchecking..."

# Only the visible text is checked: drop comments, document attributes, formulas,
# block attributes, includes, image file names, URLs, inline code, HTML tags and Cyrillic.
strip_markup() {
  sed -E \
    -e '/^\+\+\+\+/,/^\+\+\+\+/d' \
    -e '/^\/\//d' \
    -e '/^:[^ ]+:/d' \
    -e '/^\[.*\]\r?$/d' \
    -e '/^(include|ifn?def|endif)::/d' \
    -e 's/image::?[^[]*//g' \
    -e 's/stem:\[([^]\\]|\\.)*\]//g' \
    -e 's/`[^`]*`/ /g' \
    -e 's#https?://[^][ ]*(\[[^]]*\])?# #g' \
    -e 's/link:[^[ ]*//g' \
    -e 's/\{[a-z0-9-]+\}/ /g' \
    -e 's#</?[a-z][^>]*># #g' \
    -e 's/[^ -~’]/ /g'
}

result=$(
find .. -name target -prune -o -name '*.adoc' -type f -print0 \
  | while IFS= read -r -d '' file; do strip_markup < "$file"; done \
  | aspell --lang=en --camel-case --personal="$DICT" list \
  | sort | uniq)

if [[ $result ]]; then
	echo "The following words are probably misspelled:"
	echo "-----"
	echo $result
	echo "-----"
	echo "Please correct the spelling or add the words above to the local dictionary."
	exit 1;
else
	echo "Spellchecking complete, no misspelled words found."
fi
