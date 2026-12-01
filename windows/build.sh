#!/usr/bin/env bash
# Windows x64 build of Skelpo CMS (Git Bash on the Windows build box).
#
#   sh windows/build.sh            -> dist/windows/build/SkelpoCMS.exe
#
# Runs Perry from this folder so cargo picks up windows/.cargo/config.toml
# (perry-ffi from the Windows Perry checkout) when it builds the
# @skelpo/markdown-editor native crate. PERRY_WT overrides the Perry checkout;
# it must hold perry.exe and the runtime/stdlib/UI archives built together
# (cargo build --release -p perry-runtime-static -p perry-stdlib-static -p perry-ui-windows).
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$here/.." && pwd)"
PERRY_WT="${PERRY_WT:-C:/Users/Ralph/projects/perry-win-ui-fixes}"
mkdir -p "$root/dist/windows/build"
cd "$here"
# x86-64-v2: never the build PC's own CPU (AVX-512 fails Microsoft certification).
PERRY_RUNTIME_DIR="$(cygpath -w "$PERRY_WT/target/release")" \
PERRY_LLVM_INPROCESS=0 INTERPROCEDURAL_OPTIMIZATION=OFF PERRY_TARGET_CPU=x86-64-v2 \
RUSTUP_TOOLCHAIN=nightly-2026-10-04 \
  "$PERRY_WT/target/release/perry.exe" compile "$(cygpath -w "$root/client/main.ts")" \
  -o "$(cygpath -w "$root/dist/windows/build/SkelpoCMS.exe")"
