a=$(cat ~/token.gh)

curl -L\
   -H "Accept: application/vnd.github+json" \
   -H "Authorization: Bearer $a" \
   -H "X-GitHub-Api-Version: 2022-11-28" \
   https://api.github.com/repos/damermic/R509-graphiz/actions/artifacts \
    > gh-artifacts.json


curl -L\
   --output artifact.zip \
   -H "Accept: application/vnd.github+zip" \
   -H "Authorization: Bearer $a" \
   -H "X-GitHub-Api-Version: 2022-11-28" \
   https://api.github.com/repos/damermic/R509-graphiz/actions/artifacts/4329236084/zip

unzip artifact.zip
