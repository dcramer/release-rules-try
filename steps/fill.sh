set -u
says() { echo "== $1"; shift; "$@" 2>&1; echo "-> $?"; }
id=$(gh api "repos/{owner}/{repo}/releases" --jq ".[] | select(.tag_name == \"v$VERSION\") | .id")
echo "draft $id"
echo first > one.txt; echo second > two.txt; echo third > three.txt
says 'upload three' gh release upload "v$VERSION" one.txt two.txt three.txt
says 'delete one' gh release delete-asset "v$VERSION" two.txt --yes
echo 'first again' > one.txt
says 'replace one' gh release upload "v$VERSION" one.txt --clobber
says 'what is there' gh api "repos/{owner}/{repo}/releases/$id" --jq '{draft, target_commitish, body, assets: [.assets[] | .name + " " + .digest]}'
sha256sum one.txt three.txt
says 'change the text of it' gh api -X PATCH "repos/{owner}/{repo}/releases/$id" -f body='Changed by the workflow' --jq .body
says 'publish it, dry: only on a second one' true
