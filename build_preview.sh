#!/bin/sh

# ================================================================================
# Uploaded to @imguisource_bot
# Sub: t.me/ImGui_Source_FIXNEY (ImGui Source)
# Sub: t.me/il2cpp_src (shit src 🧨)
# ================================================================================

# Standalone local catalog library. No game integration, hooks, or overlay renderer.
set -eu
cd "$(dirname "$0")"
NDK=${NDK:-$HOME/android-ndk-r30}
TC=$NDK/toolchains/llvm/prebuilt/darwin-x86_64/bin
[ -x "$TC/aarch64-linux-android26-clang++" ] || TC=$(ls -d "$NDK"/toolchains/llvm/prebuilt/*/bin | head -n1)
CXX=$TC/aarch64-linux-android26-clang++
mkdir -p build/local_preview
"$CXX" -std=c++20 -O2 -fPIC -shared -Wall -Wextra -Isrc \
    src/ui/nuar/store.cpp src/ui/nuar/config_manager.cpp \
    src/ui/nuar/skin_data.cpp src/ui/nuar/catalog_filter.cpp \
    src/ui/nuar/catalog_selection.cpp src/ui/nuar/catalog_profiles.cpp \
    -static-libstdc++ -Wl,--no-undefined -llog -lGLESv3 \
    -o build/local_preview/libcatalog_preview.so
file build/local_preview/libcatalog_preview.so
ls -l build/local_preview/libcatalog_preview.so
