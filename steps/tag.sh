gh api -X POST 'repos/{owner}/{repo}/git/refs' -f ref="refs/tags/v$VERSION" -f sha="$TARGET" --jq .ref; echo "tag ended with $?"
