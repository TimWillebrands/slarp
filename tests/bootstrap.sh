#!/bin/sh
# Usage: tests/bootstrap.sh
# The committed bootstrap must be what its own commit's source compiles to.
# Built with the bootstrap before it, so a changed one cannot vouch for itself.
set -eu
cd "$(dirname "$0")/.."
file=bootstrap/slarpc.mlir
commit=$(git log -1 --format=%H -- $file)
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
git archive "$commit" | tar -x -C "$dir"
cp "$dir/$file" "$dir/committed.mlir"
if git cat-file -e "$commit^:$file" 2>/dev/null; then
    git show "$commit^:$file" > "$dir/$file"
fi
make -s -C "$dir"
cmp "$dir/build/stage2.mlir" "$dir/committed.mlir" || {
    echo "FAIL $file in $(git log -1 --format='%h %s' "$commit") is not what 'make bootstrap' writes"
    exit 1
}
echo "ok: $file matches its source at $(git log -1 --format=%h "$commit")"
