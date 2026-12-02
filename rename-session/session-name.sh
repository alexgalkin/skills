#!/usr/bin/env bash
# Prints a session name derived from a branch name (default: the checked-out branch).
set -euo pipefail

branch="${1:-$(git branch --show-current)}"
[ -n "$branch" ] || { echo "no branch checked out (detached HEAD)" >&2; exit 1; }

kind=""
rest="$branch"
if [[ "$branch" == */* ]]; then
  kind="${branch%%/*}"
  rest="${branch#*/}"
  rest="${rest//\//-}"
fi
kind="$(tr '[:upper:]' '[:lower:]' <<<"$kind")"

is_fix=false
case "$kind" in fix|hotfix|bugfix) is_fix=true ;; esac

shopt -s nocasematch
if [[ "$rest" =~ ^(.*[^A-Za-z0-9])?([A-Za-z]+-[0-9]+)([^0-9].*)?$ ]]; then
  # Project ticket key, e.g. ABC-2831 or ACME-120.
  id="$(tr '[:lower:]' '[:upper:]' <<<"${BASH_REMATCH[2]}")"
  slug="${BASH_REMATCH[1]}${BASH_REMATCH[3]}"
elif [[ "$rest" =~ ^(.*[^0-9])?([0-9]+)([^0-9].*)?$ ]]; then
  id="${BASH_REMATCH[2]}"
  slug="${BASH_REMATCH[1]}${BASH_REMATCH[3]}"
else
  id=""
  slug="$rest"
fi
shopt -u nocasematch

slug="$(sed -E 's/[^A-Za-z0-9]+/-/g; s/^-+//; s/-+$//' <<<"$slug")"
$is_fix && slug="fix${slug:+-$slug}"

name="$id"
[ -n "$slug" ] && name="${name:+$name-}$slug"
echo "${name:-$branch}"

