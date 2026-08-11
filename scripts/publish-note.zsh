#!/usr/bin/env zsh

set -euo pipefail

vault_root="/Users/yihdu/Documents/ObsidianVaults/Yih‘s Note"
site_root="${0:A:h:h}"

if (( $# < 1 || $# > 2 )); then
  print "Usage: scripts/publish-note.zsh <path-relative-to-vault> [published-folder]"
  exit 1
fi

note_rel="$1"
note_src="$vault_root/$note_rel"
publish_dir="${2:-${note_rel:h}}"
note_name="${note_rel:t}"
note_dest="$site_root/content/$publish_dir/$note_name"

if [[ ! -f "$note_src" ]]; then
  print "Note not found: $note_src"
  exit 1
fi

mkdir -p "${note_dest:h}" "$site_root/content/attach/imgs"
cp -p "$note_src" "$note_dest"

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

print "Published: $publish_dir/$note_name"
