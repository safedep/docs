#!/usr/bin/env bash
# Lists what each in-scope repository shipped in one changelog period.
#
# Usage: collect.sh SINCE UNTIL
#   SINCE and UNTIL are dates in YYYY-MM-DD form. Both days are included.
#
# Needs: gh (signed in with read access to the safedep repositories) and jq. The script
# calls only the REST API (gh api), so it works where GitHub GraphQL is not available.
#
# The script prints raw material only. It does not decide what is user-facing.
# The skill (SKILL.md) owns that decision.

set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "usage: collect.sh SINCE UNTIL (YYYY-MM-DD YYYY-MM-DD)" >&2
  exit 2
fi

since="$1"
until="$2"
owner="safedep"
from="${since}T00:00:00Z"
to="${until}T23:59:59Z"

# SafeDep Cloud: a pull request merged into the default branch is shipped.
cloud_repos=(control-tower app.safedep.io malysis)

# Released tools: a published release is shipped. A release is dated by the upload of its first
# asset, or by published_at when it has no asset. A re-publish of an old release sets a new
# published_at but keeps the asset dates. GitHub sets created_at to the date of the release
# commit, so it orders the releases but cannot date them.
# Format: repo:channel. Channel "stable" takes releases that are not
# pre-releases. Channel "v2-alpha" takes the vet v2 alpha pre-releases.
released_repos=(cli:stable vet:v2-alpha pmg:stable gryph:stable)

echo "# Changelog sources from ${since} to ${until}"
echo

echo "## SafeDep Cloud: merged pull requests"
for repo in "${cloud_repos[@]}"; do
  echo
  echo "### ${repo}"
  base="$(gh api "repos/${owner}/${repo}" --jq .default_branch)"
  gh api --paginate -X GET search/issues \
    -f q="repo:${owner}/${repo} is:pr is:merged base:${base} merged:${since}..${until}" \
    -f per_page=100 --jq '.items[]' |
    jq -rs 'sort_by(.pull_request.merged_at) | .[] | "- #\(.number) \(.pull_request.merged_at[0:10]) \(.title)\(if (.labels | length) > 0 then " [" + ([.labels[].name] | join(", ")) + "]" else "" end)"'
  echo "- last commit on ${base} in the period: $(gh api "repos/${owner}/${repo}/commits?sha=${base}&until=${to}&per_page=1" --jq '.[0].sha[0:7]')"
done

echo
echo "## Released tools: releases in the period"
for entry in "${released_repos[@]}"; do
  repo="${entry%%:*}"
  channel="${entry#*:}"
  echo
  echo "### ${repo} (${channel})"

  case "${channel}" in
    stable) filter='map(select(.isPrerelease | not))' ;;
    v2-alpha) filter='map(select(.isPrerelease and (.tagName | startswith("v2."))))' ;;
    *) echo "unknown channel ${channel}" >&2; exit 2 ;;
  esac

  # Drafts are not shipped. Oldest commit first, so each release compares with the one before it.
  releases="$(gh api --paginate "repos/${owner}/${repo}/releases?per_page=100" \
    --jq '.[] | {tagName: .tag_name, createdAt: .created_at, shippedAt: (([.assets[].created_at] | min) // .published_at), isPrerelease: .prerelease, isDraft: .draft}' |
    jq -s "map(select(.isDraft | not)) | ${filter} | sort_by(.createdAt)")"

  in_period="$(jq -r --arg from "${from}" --arg to "${to}" \
    '.[] | select(.shippedAt != null and .shippedAt >= $from and .shippedAt <= $to) | .tagName' <<<"${releases}")"

  if [[ -z "${in_period}" ]]; then
    echo "- no release in the period"
    continue
  fi

  while read -r tag; do
    prev="$(jq -r --arg tag "${tag}" \
      '(map(.tagName) | index($tag)) as $i | if $i > 0 then .[$i - 1].tagName else "" end' <<<"${releases}")"
    published="$(jq -r --arg tag "${tag}" '.[] | select(.tagName == $tag) | .shippedAt[0:10]' <<<"${releases}")"
    echo
    echo "#### ${tag} (${published}), https://github.com/${owner}/${repo}/releases/tag/${tag}"
    if [[ -z "${prev}" ]]; then
      echo "- no earlier release in this channel on GitHub: compare from the tag in the sources comment of the previous entry"
      continue
    fi
    echo "- changes since ${prev}:"
    # One page holds at most 250 commits, so read every page.
    gh api --paginate "repos/${owner}/${repo}/compare/${prev}...${tag}?per_page=100" \
      --jq '.commits[] | "  - \(.sha[0:7]) \(.commit.message | split("\n")[0])"'
  done <<<"${in_period}"
done
