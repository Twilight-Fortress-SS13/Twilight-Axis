#!/bin/bash
set -euo pipefail

game_dir="$(cd "${1:?game directory required}" && pwd)"
rsc="$game_dir/roguetown.rsc"
marker="$game_dir/ta_full_rsc_url.txt"
cdn="${CDN_ROOT:-/var/www/cdn}"
base="${CDN_BASE_URL:?CDN_BASE_URL must be set}"
base="${base%/}"
state="${RSC_BASELINE_STATE:-}"
max_age="${RSC_BASELINE_MAX_AGE_SECONDS:-604800}"

# A failed publication must never leave a stale URL in this deployment.
rm -f -- "$marker"
[[ -s "$rsc" && -d "$cdn" ]]
work="$(mktemp -d "$cdn/.rsc-build.XXXXXX")"
marker_tmp=""
state_tmp=""
trap 'rm -rf -- "$work"; if [[ -n "$marker_tmp" ]]; then rm -f -- "$marker_tmp"; fi; if [[ -n "$state_tmp" ]]; then rm -f -- "$state_tmp"; fi' EXIT

verify_archive() {
    local name="$1" expected actual
    [[ "$name" =~ ^roguetown_([a-f0-9]{64})\.zip$ ]] || return 1
    expected="${BASH_REMATCH[1]}"
    [[ -f "$cdn/$name" ]] || return 1
    actual="$(unzip -p "$cdn/$name" roguetown.rsc | sha256sum | cut -d' ' -f1)" || return 1
    [[ "$actual" == "$expected" ]]
}

verify_cdn() {
    local name="$1" headers status remote_size
    headers="$(curl -fsSI --max-time 20 "$base/$name" | tr -d '\r')" || return 1
    status="$(awk '/^HTTP\// {code=$2} END {print code}' <<< "$headers")"
    remote_size="$(awk 'tolower($1)=="content-length:" {size=$2} END {print size}' <<< "$headers")"
    [[ "$status" == 200 && "$remote_size" == "$(stat -c %s "$cdn/$name")" ]]
}

write_marker() {
    marker_tmp="$(mktemp "$game_dir/.ta_full_rsc_url.XXXXXX")"
    printf '%s\n' "$base/$1" > "$marker_tmp"
    chmod 644 "$marker_tmp"
    mv -- "$marker_tmp" "$marker"
    marker_tmp=""
}

if [[ -n "$state" ]]; then
    [[ "$max_age" =~ ^[1-9][0-9]{0,8}$ && -d "$(dirname "$state")" ]]
    exec 9>"$state.lock"
    flock -w 120 9
    if [[ -f "$state" ]]; then
        age=$(( $(date +%s) - $(stat -c %Y "$state") ))
        baseline="$(cat "$state")"
        if (( age >= 0 && age < max_age )) && verify_archive "$baseline" && verify_cdn "$baseline"; then
            write_marker "$baseline"
            echo "Reusing baseline RSC: $base/$baseline (age: ${age}s)"
            exit 0
        fi
    fi
fi

hash="$(sha256sum "$rsc" | cut -d' ' -f1)"
name="roguetown_${hash}.zip"
target="$cdn/$name"
if [[ ! -f "$target" ]]; then
    nice -n 10 zip -0 -j -q "$work/$name" "$rsc"
    [[ "$(unzip -p "$work/$name" roguetown.rsc | sha256sum | cut -d' ' -f1)" == "$hash" ]]
    chmod 644 "$work/$name"
    mv -- "$work/$name" "$target"
fi
verify_archive "$name"
[[ "$(sha256sum "$rsc" | cut -d' ' -f1)" == "$hash" ]]
verify_cdn "$name"

if [[ -n "$state" ]]; then
    state_tmp="$(mktemp "$state.XXXXXX")"
    printf '%s\n' "$name" > "$state_tmp"
    chmod 644 "$state_tmp"
    mv -- "$state_tmp" "$state"
    state_tmp=""
fi
write_marker "$name"
echo "Published build RSC: $base/$name"
