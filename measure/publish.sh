#!/usr/bin/env bash
set -euo pipefail
part=$1; folder=$2
git config --global user.name measure
git config --global user.email measure@users.noreply.github.com
work=$(mktemp -d)
for try in 1 2 3 4 5; do
    rm -rf "$work"; mkdir -p "$work"
    git init -q "$work"
    git -C "$work" remote add origin "https://x-access-token:${TOKEN}@github.com/${GITHUB_REPOSITORY}.git"
    if git -C "$work" fetch -q --depth 1 origin measure-results; then
        git -C "$work" checkout -q -b measure-results FETCH_HEAD
    else
        git -C "$work" checkout -q --orphan measure-results
    fi
    target="$work/$GITHUB_RUN_NUMBER/$part"
    mkdir -p "$target"
    cp -R "$folder"/. "$target/"
    find "$target" -type f -size +5M -delete
    git -C "$work" add -A
    git -C "$work" commit -qm "Results of run $GITHUB_RUN_NUMBER, $part"
    if git -C "$work" push -q origin measure-results; then exit 0; fi
    sleep $((RANDOM % 20 + 5))
done
exit 1
