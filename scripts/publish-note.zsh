#!/usr/bin/env zsh

set -euo pipefail

vault_root="/Users/yihdu/Documents/ObsidianVaults/Yih‘s Note"
site_root="${0:A:h:h}"

if (( $# != 1 )); then
  print "Usage: scripts/publish-note.zsh <path-relative-to-vault>"
  exit 1
fi

note_rel="$1"
note_src="$vault_root/$note_rel"
note_dest="$site_root/content/$note_rel"

if [[ ! -f "$note_src" ]]; then
  print "Note not found: $note_src"
  exit 1
fi

mkdir -p "${note_dest:h}" "$site_root/content/attach/imgs"
cp -p "$note_src" "$note_dest"

note_name="${note_rel:t}"
note_stem="${note_name:r}"
attachments=("$vault_root"/attach/imgs/"${note_stem}"-*(N))

for attachment in "${attachments[@]}"; do
  cp -p "$attachment" "$site_root/content/attach/imgs/"
done

cd "$site_root"
git add -A content

if git diff --cached --quiet; then
  print "No publishable changes for: $note_rel"
  exit 0
fi

git commit -m "Publish ${note_name}"
git push

print "Published: $note_rel"
