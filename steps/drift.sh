sh steps/fill.sh
old=$TARGET
says() { echo "== $1"; shift; "$@" 2>&1 | head -5; }
says 'a new draft on the old commit' gh release create "v$VERSION-late" --draft --target "$old" --title late --notes late
says 'a tag on the old commit' gh api -X POST 'repos/{owner}/{repo}/git/refs' -f ref="refs/tags/plain-$VERSION" -f sha="$old" --jq .ref
says 'delete the late draft' gh release delete "v$VERSION-late" --yes
says 'tags now' git ls-remote --tags origin
