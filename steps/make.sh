set -u
echo "main is $(git rev-parse origin/main), and the draft is for $TARGET"
gh release create "v$VERSION" --draft --target "$TARGET" --title "try $VERSION" --notes "Written by the workflow"
echo "ended with $?"
gh api "repos/{owner}/{repo}/git/matching-refs/tags/v$VERSION" --jq 'length' | sed 's/^/tags of that name: /'
