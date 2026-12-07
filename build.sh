#!/usr/bin/env bash
# Builds the firmware in Docker and puts *.uf2 / *.hex into ./firmware.
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
image="rmk-kabarga-build"

mkdir -p "$repo_dir/firmware"
docker build -t "$image" "$repo_dir/docker"
docker run --rm \
    -v "$repo_dir:/keyboard:ro" \
    -v "$repo_dir/firmware:/firmware" \
    -v rmk-kabarga-cargo-registry:/usr/local/cargo/registry \
    -v rmk-kabarga-target:/work/target \
    -e RMK_VERSION="${RMK_VERSION:-0.9}" \
    -e HOST_UID="$(id -u)" \
    -e HOST_GID="$(id -g)" \
    "$image" bash /keyboard/docker/build-firmware.sh
