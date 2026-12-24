set -u
mkdir there; gh release download "$TAG" --dir there
for file in there/*; do
  gh attestation verify "$file" --repo "$GITHUB_REPOSITORY" --signer-workflow "$GITHUB_REPOSITORY/.github/workflows/attest.yml" --source-ref refs/heads/main > said 2>&1
  echo "$file: attested ended with $?"; tail -3 said
done
echo "latest: $(gh release view --json tagName --jq .tagName)"
echo "tag: $(git ls-remote https://github.com/$GITHUB_REPOSITORY "refs/tags/$TAG")"
VERSION=$TAG sh steps/push.sh
