#!/usr/bin/env bash
set -euo pipefail

export CARGO_TARGET_DIR=/work/target
export LIBCLANG_PATH="$(llvm-config --libdir)"
export CLANG_PATH="$(llvm-config --bindir)/clang"

cd /work
rmkit create \
    --keyboard-toml-path /keyboard/keyboard.toml \
    --vial-json-path /keyboard/vial.json \
    --version "$RMK_VERSION" \
    --target-dir project

cd project
# The image already ships the pinned toolchain; the template asks for a floating "stable".
rm -f rust-toolchain.toml

cargo build --release
cargo make uf2 --release

cp -- *.uf2 *.hex /firmware/
chown "$HOST_UID:$HOST_GID" /firmware/*.uf2 /firmware/*.hex
