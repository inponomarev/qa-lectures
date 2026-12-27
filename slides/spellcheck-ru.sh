#!/bin/bash
cd "$(dirname "$0")"
DICT="$PWD/dict-ru.txt"
echo "Running spellchecking..."
result=$(
find .. -name target -prune -o -name '*.adoc' -type f -print0 \
  | xargs -0 sed "s/[-a-zA-Z]/ /g" \
  | aspell --run-together --run-together-limit=5 --master=ru --personal="$DICT" list \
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
