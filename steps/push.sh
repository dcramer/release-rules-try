put() {
  before=$(gh api "repos/{owner}/{repo}/contents/notice?ref=$1" --jq .sha 2> /dev/null) || before=
  gh api -X PUT 'repos/{owner}/{repo}/contents/notice' -f branch="$1" -f message="notice $VERSION" -f content="$(printf %s "$VERSION $(date +%s)" | base64 -w0)" ${before:+-f sha="$before"} --jq .commit.sha
  echo "$1 ended with $?"
}
put main
put notice
put notice-guarded
