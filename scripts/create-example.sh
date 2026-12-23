#!/bin/sh
set -eu
umask 077
root=$(CDPATH='' cd "$(dirname "$0")/.." && pwd)
case ${1:-default} in
  default) soul="$root/SOUL.md" ;;
  builder|editor) soul="$root/profiles/$1/SOUL.md" ;;
  *) echo "Usage: $0 [default|builder|editor]" >&2; exit 2 ;;
esac
dest=$(mktemp -d "${TMPDIR:-/tmp}/hermes-example.XXXXXXXX")
mkdir -p "$dest/skills/verify-work"
cp "$root/config.yaml" "$dest/config.yaml"
cp "$soul" "$dest/SOUL.md"
cp "$root/skills/verify-work/SKILL.md" "$dest/skills/verify-work/"
printf '%s\n' "$dest"
