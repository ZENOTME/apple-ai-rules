#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
mihomo=${MIHOMO:-mihomo}
build_dir=$(mktemp -d .build.XXXXXX)
trap 'rm -r -- "$build_dir"' EXIT

awk -F, '
    { sub(/\r$/, "") }
    /^[[:space:]]*(#|$)/ { next }
    NF == 2 && $2 ~ /^[a-zA-Z0-9-]+(\.[a-zA-Z0-9-]+)+$/ {
        if ($1 == "DOMAIN") { print tolower($2); next }
        if ($1 == "DOMAIN-SUFFIX") { print "+." tolower($2); next }
    }
    NF == 2 && $1 == "DOMAIN-KEYWORD" && $2 ~ /^[a-zA-Z0-9.-]+$/ {
        printf "Companion rule outside MRS: %s\n", $0 > "/dev/stderr"
        next
    }
    {
        printf "Unsupported rule on line %d: %s\n", NR, $0 > "/dev/stderr"
        exit 1
    }
' Apple-AI.list > "$build_dir/domains.txt"

"$mihomo" convert-ruleset domain text "$build_dir/domains.txt" "$build_dir/Apple-AI.mrs"
"$mihomo" convert-ruleset domain mrs "$build_dir/Apple-AI.mrs" "$build_dir/decoded.txt"
LC_ALL=C sort -u "$build_dir/domains.txt" > "$build_dir/expected.txt"
LC_ALL=C sort "$build_dir/decoded.txt" > "$build_dir/actual.txt"
diff -u "$build_dir/expected.txt" "$build_dir/actual.txt"
mv -- "$build_dir/Apple-AI.mrs" Apple-AI.mrs
