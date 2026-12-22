# Shared helpers.
# manifest <dir>: "hash<TAB>path" for every file, sorted by path.
manifest() {
  (cd "$1" && find . -type f ! -path './.git/*' -print0 | sort -z | xargs -0 -r sha256sum) |
    sed 's/^\([0-9a-f]*\) [ *]/\1\t/'
}
# changes <job-dir>: "A|M|D<TAB>path" compared with the snapshot taken at start.
changes() {
  awk -F'\t' 'NR==FNR {base[$2]=$1; next}
    { seen[$2]=1; if (!($2 in base)) print "A\t" $2; else if (base[$2]!=$1) print "M\t" $2 }
    END { for (p in base) if (!(p in seen)) print "D\t" p }' \
    "$1/BASE" <(manifest "$1/project") | sort -k2
}
# allowed <job-dir> <path>: true when the path matches the ALLOW globs (or none are set).
allowed() {
  [ -s "$1/ALLOW" ] || return 0
  local globs g p=${2#./}
  read -r -a globs < "$1/ALLOW"
  for g in "${globs[@]}"; do
    # shellcheck disable=SC2053
    [[ $p == $g ]] && return 0
  done
  return 1
}
