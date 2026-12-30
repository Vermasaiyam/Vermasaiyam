#!/usr/bin/env bash
# Saves each profile card into assets/, published to the output branch. The README shows those copies, so a slow or
# dead card service can never leave a broken image: the last good copy simply stays.
set -u
cd "$(dirname "$0")/.."
tmp=$(mktemp)
ok=0

fetch() { # file, url
  if curl -fsSL --max-time 60 --retry 3 --retry-delay 10 --retry-all-errors -o "$tmp" "$2" \
    && grep -q '<svg' "$tmp" \
    && ! grep -qiE 'something went wrong|maximum retries|rate limit|DEPLOYMENT_|could not resolve' "$tmp"; then
    cp "$tmp" "assets/$1"
    ok=$((ok + 1))
  else
    echo "::warning::kept the old $1, the service did not return a good card"
  fi
}

q='username=vermasaiyam&theme=tokyonight&hide_border=true'
fetch typing.svg "https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=28&duration=3000&pause=800&color=F7B500&center=true&vCenter=true&width=750&lines=Hi+there%2C+I'm+Saiyam+Verma+%F0%9F%91%8B;Full+Stack+Developer+%7C+Java+%C2%B7+React+%C2%B7+Flutter;Open+Source+Enthusiast+%E2%9C%A8;Always+learning%2C+always+building+%F0%9F%9A%80"
fetch stats.svg "https://gh-readme-stats.vercel.app/api?$q&show_icons=true&include_all_commits=true&count_private=true"
fetch languages.svg "https://gh-readme-stats.vercel.app/api/top-langs/?$q&layout=compact&langs_count=10"
fetch streak.svg "https://streak-stats.demolab.com?user=vermasaiyam&theme=tokyonight&hide_border=true"
fetch trophies.svg "https://github-trophies.vercel.app/?username=vermasaiyam&theme=tokyonight&no-frame=true&no-bg=true&row=1&column=7&margin-w=10"
fetch activity.svg "https://github-profile-summary-cards.vercel.app/api/cards/profile-details?username=Vermasaiyam&theme=tokyonight"

rm -f "$tmp"
echo "$ok of 6 cards refreshed"
[ "$ok" -gt 0 ] # fail the run only if every service is down
