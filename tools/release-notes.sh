#!/usr/bin/env bash
# Print the title and notes of a tag's GitHub release.
#
#   tools/release-notes.sh v0.3.0
#
# The first line is the title, a blank line follows, and the rest is the notes:
# the tag's annotation, then .github/release-footer.md. The release workflow
# publishes exactly this output, so run it before pushing a tag to see the result.
set -euo pipefail

cd "$(dirname "$0")/.."

tag="${1:?usage: tools/release-notes.sh <tag>}"
ref="refs/tags/$tag"

if ! type="$(git cat-file -t "$ref" 2>/dev/null)"; then
    echo "no such tag: $tag" >&2
    exit 1
fi

# On a lightweight tag git would hand back the commit message instead, which
# describes a change rather than a release.
if [ "$type" != tag ]; then
    echo "$tag is not an annotated tag — see \"Releasing\" in CONTRIBUTING.md" >&2
    exit 1
fi

subject="$(git for-each-ref --format='%(contents:subject)' "$ref")"
body="$(git for-each-ref --format='%(contents:body)' "$ref")"

if [ -z "$subject" ]; then
    echo "$tag has an empty annotation" >&2
    exit 1
fi

printf '%s: %s\n\n' "$tag" "$subject"
if [ -n "$body" ]; then printf '%s\n\n---\n\n' "$body"; fi
cat .github/release-footer.md
