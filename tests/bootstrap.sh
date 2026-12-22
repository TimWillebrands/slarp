#!/bin/sh
# Usage: tests/bootstrap.sh COMPILER
# The committed bootstrap must be what its own commit's source compiles to.
# Built with the bootstrap before it, so a changed one cannot vouch for itself.
set -eu
cd "$(dirname "$0")/.."
slarp=$PWD/$1
file=bootstrap/slarp.mlir
commit=$(git log -1 --format=%H -- $file)
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
git archive "$commit" | tar -x -C "$dir"
# It was called slarpc.mlir when the compiler was only a filter.
git show "$commit^:$file" > "$dir/stage0.mlir" 2>/dev/null ||
    git show "$commit^:bootstrap/slarpc.mlir" > "$dir/stage0.mlir"
cd "$dir"
export SLARP_FILE=src/slarp.slarp
for i in 0 1 2; do
    "$slarp" com stage$i.mlir -o stage$i
    ./stage$i mlir < src/slarp.slarp > stage$((i + 1)).mlir
done
cmp stage2.mlir stage3.mlir
cmp stage2.mlir $file || {
    echo "FAIL $file in $commit is not what './nob.slarp bootstrap' writes"
    exit 1
}
echo "ok: $file matches its source at $commit"
