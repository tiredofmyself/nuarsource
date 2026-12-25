#!/bin/sh

# ================================================================================
# Telegram:
# - Bot: https://t.me/imguisource_bot
# - ImGui Source: https://t.me/ImGui_Source_FIXNEY
# - shit src 🧨: https://t.me/il2cpp_src
# ================================================================================

# Builds build/libespfull.so for arm64-v8a with the Android NDK (no CMake needed).
#   NDK=/path/to/ndk ./build.sh        (default ~/android-ndk-r30)
#   ./build.sh test                    host unit tests (macOS/Linux clang)
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$ROOT"
if [ "${1:-}" = "test" ]; then
  mkdir -p build/host
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_module_hide.cpp src/platform/module_hide.cpp -o build/host/test_module_hide
  ./build/host/test_module_hide
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_chams_skeleton.cpp src/core/chams_skeleton.cpp -o build/host/test_chams_skeleton
  ./build/host/test_chams_skeleton
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_trigger.cpp src/core/trigger_control.cpp src/core/trigger_timing.cpp src/core/auto_knife.cpp -o build/host/test_trigger
  ./build/host/test_trigger
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_trigger_damage.cpp src/core/trigger_damage.cpp -o build/host/test_trigger_damage
  ./build/host/test_trigger_damage
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_penetration.cpp src/core/trigger_damage.cpp -o build/host/test_penetration
  ./build/host/test_penetration
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_trigger_spread.cpp -o build/host/test_trigger_spread
  ./build/host/test_trigger_spread
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_view_effects.cpp -o build/host/test_view_effects
  ./build/host/test_view_effects
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_misc_features.cpp -o build/host/test_misc_features
  ./build/host/test_misc_features
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_movement.cpp src/core/movement.cpp -o build/host/test_movement
  ./build/host/test_movement
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_hit_feed.cpp -o build/host/test_hit_feed
  ./build/host/test_hit_feed
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc -Isrc/esp tests/test_hit_sound.cpp src/core/hit_sound.cpp src/esp/esp_config.cpp src/ui/nuar/bind.cpp src/ui/nuar/store.cpp src/ui/nuar/pages.cpp src/ui/nuar/details.cpp -o build/host/test_hit_sound
  ./build/host/test_hit_sound
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_camera_effects.cpp -o build/host/test_camera_effects
  ./build/host/test_camera_effects
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_recoil.cpp src/core/recoil.cpp src/core/aim_math.cpp -o build/host/test_recoil
  ./build/host/test_recoil
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_trigger_chance.cpp src/core/trigger_chance.cpp -o build/host/test_trigger_chance
  ./build/host/test_trigger_chance
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc -Itests tests/test_trigger_runtime.cpp src/core/trigger_control.cpp src/core/trigger_timing.cpp src/core/auto_knife.cpp src/game/trigger_runtime.cpp src/game/net_world.cpp -o build/host/test_trigger_runtime
  ./build/host/test_trigger_runtime
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_chams_runtime.cpp src/core/chams_material.cpp src/game/chams_runtime.cpp -o build/host/test_chams_runtime
  ./build/host/test_chams_runtime
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_chams_trigger_bind.cpp src/ui/nuar/chams_bind.cpp src/ui/nuar/trigger_bind.cpp src/ui/nuar/aim_bind.cpp src/ui/nuar/store.cpp -o build/host/test_chams_trigger_bind
  ./build/host/test_chams_trigger_bind
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_bypass_profile.cpp -o build/host/test_bypass_profile
  ./build/host/test_bypass_profile
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc -Itests tests/test_skin_scope.cpp -o build/host/test_skin_scope
  ./build/host/test_skin_scope
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc -Itests tests/test_anti_aim.cpp src/core/anti_aim.cpp src/core/angle_snapshot.cpp src/game/anti_aim_runtime.cpp src/game/net_world.cpp -o build/host/test_anti_aim
  ./build/host/test_anti_aim
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_angle_snapshot.cpp src/core/angle_snapshot.cpp src/ui/nuar/third_bind.cpp src/ui/nuar/store.cpp src/ui/nuar/pages.cpp src/ui/nuar/details.cpp -o build/host/test_angle_snapshot
  ./build/host/test_angle_snapshot
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc -Itests tests/test_third_person.cpp src/core/anti_aim.cpp src/core/third_person.cpp src/core/third_target.cpp src/core/angle_snapshot.cpp src/game/third_person_runtime.cpp src/game/net_world.cpp -o build/host/test_third_person
  ./build/host/test_third_person
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_aim_math.cpp src/core/aim_math.cpp -o build/host/test_aim_math
  ./build/host/test_aim_math
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_aim_geometry.cpp src/core/aim_geometry.cpp -o build/host/test_aim_geometry
  ./build/host/test_aim_geometry
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_backtrack.cpp src/core/backtrack.cpp src/core/aim_math.cpp src/core/aim_control.cpp src/core/recoil.cpp -o build/host/test_backtrack
  ./build/host/test_backtrack
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_aim_control.cpp src/core/aim_math.cpp src/core/aim_control.cpp src/core/recoil.cpp src/core/aim_scope.cpp src/game/net_world.cpp src/ui/nuar/aim_bind.cpp src/ui/nuar/store.cpp src/ui/nuar/pages.cpp src/ui/nuar/details.cpp -o build/host/test_aim_control
  ./build/host/test_aim_control
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc -Itests tests/test_hitbox_reader.cpp src/game/hitbox_reader.cpp src/core/aim_geometry.cpp src/game/net_world.cpp -o build/host/test_hitbox_reader
  ./build/host/test_hitbox_reader
  clang++ -std=c++20 -Wall -Wextra -O1 -DIMGUI_ENABLE_TEST_ENGINE -DIMGUI_DISABLE_DEMO_WINDOWS -Itests/stubs -Isrc -Ivendor/imgui tests/test_aim_menu.cpp src/ui/nuar/*.cpp src/core/hit_sound.cpp src/core/aim_math.cpp src/core/aim_control.cpp src/core/recoil.cpp src/core/angle_snapshot.cpp vendor/imgui/imgui.cpp vendor/imgui/imgui_draw.cpp vendor/imgui/imgui_tables.cpp vendor/imgui/imgui_widgets.cpp -o build/host/test_aim_menu
  ./build/host/test_aim_menu
  for t in projection:src/core/projection.cpp sha256: config:src/esp/esp_config.cpp; do
    name=${t%%:*}; extra=${t#*:}
    clang++ -std=c++20 -Wall -Wextra -O1 -Isrc -Isrc/esp -Ivendor/imgui $extra tests/test_$name.cpp -o build/host/test_$name
    ./build/host/test_$name
  done
  # headless render smoke test (ImGui on the host, no GPU)
  clang++ -std=c++20 -Wall -O1 -Isrc -Isrc/esp -Ivendor/imgui -DIMGUI_DISABLE_DEMO_WINDOWS tests/test_render.cpp src/core/hit_sound.cpp src/core/grenades.cpp src/esp/renderer.cpp src/esp/draw_players.cpp src/esp/draw_tracers.cpp src/esp/draw_hits.cpp src/esp/draw_world.cpp src/esp/draw_grenades.cpp src/esp/esp_config.cpp src/ui/nuar/bind.cpp src/ui/nuar/store.cpp src/ui/nuar/pages.cpp src/ui/nuar/details.cpp vendor/imgui/imgui.cpp vendor/imgui/imgui_draw.cpp vendor/imgui/imgui_tables.cpp vendor/imgui/imgui_widgets.cpp -o build/host/test_render
  ./build/host/test_render
  clang++ -std=c++20 -Wall -O1 -Isrc -Isrc/esp -Ivendor/imgui -DIMGUI_DISABLE_DEMO_WINDOWS tests/test_menu_effects.cpp src/core/hit_sound.cpp src/core/grenades.cpp src/esp/renderer.cpp src/esp/draw_players.cpp src/esp/draw_tracers.cpp src/esp/draw_hits.cpp src/esp/draw_world.cpp src/esp/draw_grenades.cpp src/esp/esp_config.cpp src/ui/nuar/bind.cpp src/ui/nuar/store.cpp src/ui/nuar/pages.cpp src/ui/nuar/details.cpp vendor/imgui/imgui.cpp vendor/imgui/imgui_draw.cpp vendor/imgui/imgui_tables.cpp vendor/imgui/imgui_widgets.cpp -o build/host/test_menu_effects
  ./build/host/test_menu_effects
  clang++ -std=c++20 -Wall -O1 -Isrc -Isrc/esp -Ivendor/imgui -DIMGUI_DISABLE_DEMO_WINDOWS tests/test_grenades.cpp src/core/hit_sound.cpp src/core/grenades.cpp src/esp/renderer.cpp src/esp/draw_players.cpp src/esp/draw_tracers.cpp src/esp/draw_hits.cpp src/esp/draw_world.cpp src/esp/draw_grenades.cpp src/esp/esp_config.cpp src/ui/nuar/bind.cpp src/ui/nuar/store.cpp src/ui/nuar/pages.cpp src/ui/nuar/details.cpp vendor/imgui/imgui.cpp vendor/imgui/imgui_draw.cpp vendor/imgui/imgui_tables.cpp vendor/imgui/imgui_widgets.cpp -o build/host/test_grenades
  ./build/host/test_grenades
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_local_config.cpp src/ui/nuar/store.cpp src/ui/nuar/config_manager.cpp -o build/host/test_local_config
  ./build/host/test_local_config
  clang++ -std=c++20 -Wall -Wextra -O1 -Itests/stubs -Isrc tests/test_skin_catalog.cpp src/ui/nuar/skin_data.cpp src/ui/nuar/catalog_selection.cpp src/ui/nuar/catalog_filter.cpp src/ui/nuar/store.cpp -o build/host/test_skin_catalog
  ./build/host/test_skin_catalog
  clang++ -std=c++20 -Wall -Wextra -O1 -Itests/stubs -Isrc tests/test_catalog_profiles.cpp src/ui/nuar/skin_data.cpp src/ui/nuar/catalog_selection.cpp src/ui/nuar/catalog_profiles.cpp src/ui/nuar/catalog_filter.cpp src/ui/nuar/store.cpp src/ui/nuar/config_manager.cpp -o build/host/test_catalog_profiles
  ./build/host/test_catalog_profiles
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_anim.cpp -o build/host/test_anim
  ./build/host/test_anim
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_skin_override.cpp -o build/host/test_skin_override -pthread
  ./build/host/test_skin_override
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_weapon_meta.cpp -o build/host/test_weapon_meta
  ./build/host/test_weapon_meta
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_character_skin.cpp -o build/host/test_character_skin
  ./build/host/test_character_skin
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc -Itests tests/test_net_world.cpp src/game/net_world.cpp -o build/host/test_net_world
  ./build/host/test_net_world
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc -Itests tests/test_player_reader.cpp src/game/player_reader.cpp src/game/net_world.cpp -o build/host/test_player_reader
  ./build/host/test_player_reader
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_visibility.cpp -o build/host/test_visibility
  ./build/host/test_visibility
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc -Itests tests/test_world_fx.cpp src/core/hit_sound.cpp src/ui/nuar/bind.cpp src/ui/nuar/store.cpp src/ui/nuar/pages.cpp src/ui/nuar/details.cpp -o build/host/test_world_fx
  ./build/host/test_world_fx
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc -Isrc/esp -Ivendor/imgui -DIMGUI_DISABLE_DEMO_WINDOWS tests/test_overlay_fx.cpp src/esp/overlay_fx.cpp vendor/imgui/imgui.cpp vendor/imgui/imgui_draw.cpp vendor/imgui/imgui_tables.cpp vendor/imgui/imgui_widgets.cpp -o build/host/test_overlay_fx
  ./build/host/test_overlay_fx
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_camera_fx.cpp src/game/camera_fx.cpp -o build/host/test_camera_fx
  ./build/host/test_camera_fx
  clang++ -std=c++20 -Wall -Wextra -O1 -Isrc tests/test_menu_model.cpp src/ui/nuar/store.cpp src/ui/nuar/pages.cpp src/ui/nuar/details.cpp -o build/host/test_menu_model
  ./build/host/test_menu_model
  exit 0
fi
NDK=${NDK:-$HOME/android-ndk-r30}
TC=$NDK/toolchains/llvm/prebuilt/darwin-x86_64/bin
[ -x "$TC/aarch64-linux-android26-clang++" ] || TC=$(ls -d "$NDK"/toolchains/llvm/prebuilt/*/bin | head -n1)
CC=$TC/aarch64-linux-android26-clang
CXX=$TC/aarch64-linux-android26-clang++
JOBS=${JOBS:-8}
OUT=build/obj
mkdir -p "$OUT"
SH=vendor/shadowhook/cpp
INC="-Isrc -Isrc/esp -Ivendor/imgui -Ivendor/imgui/backends -I$SH/include -I$SH -I$SH/arch/arm64 -I$SH/common -I$SH/third_party/xdl -I$SH/third_party/bsd -I$SH/third_party/lss"
CXXF="-std=c++20 -O2 -fPIC -fvisibility=hidden -ffunction-sections -fdata-sections -DIMGUI_IMPL_OPENGL_ES3 -DIMGUI_DISABLE_DEMO_WINDOWS -DIMGUI_DISABLE_DEBUG_TOOLS -Wall -Wextra -Wno-unused-parameter"
if [ "${STEALTH:-0}" = "1" ]; then
  CXXF="$CXXF -DESPFULL_STEALTH=1"
fi
CF="-O2 -fPIC -fvisibility=hidden -ffunction-sections -fdata-sections -Wno-unused-parameter -Wno-unused-function -Wno-pointer-sign"
LIST=build/sources.txt
: > "$LIST"
for f in src/main.cpp src/core/*.cpp src/esp/*.cpp src/game/*.cpp src/platform/*.cpp src/platform/archive_bypass/*.cpp src/ui/nuar/*.cpp vendor/imgui/imgui.cpp vendor/imgui/imgui_draw.cpp vendor/imgui/imgui_tables.cpp vendor/imgui/imgui_widgets.cpp vendor/imgui/backends/imgui_impl_opengl3.cpp; do
  echo "$f" >> "$LIST"
done
for f in $SH/*.c $SH/arch/arm64/*.c $SH/arch/arm64/*.S $SH/common/*.c $SH/third_party/*/*.c; do
  case "$f" in */sh_jni.c) continue;; esac
  echo "$f" >> "$LIST"
done
export CC CXX CXXF CF INC OUT
cat > build/cc_one.sh <<'INNER'
#!/bin/sh
f=$1; o=$OUT/$(echo "$f" | tr '/' '_').o
case "$f" in
  *.cpp) "$CXX" $CXXF $INC -c "$f" -o "$o" ;;
  *) "$CC" $CF $INC -c "$f" -o "$o" ;;
esac || { echo "FAILED: $f" >&2; exit 255; }
INNER
chmod +x build/cc_one.sh
xargs -n1 -P "$JOBS" ./build/cc_one.sh < "$LIST"
# Link only objects from this build, so obsolete objects cannot re-enter the library.
set --
while IFS= read -r f; do
  set -- "$@" "$OUT/$(echo "$f" | tr '/' '_').o"
done < "$LIST"
"$CXX" -shared -o build/libespfull.so "$@" -static-libstdc++ -Wl,--exclude-libs,ALL -Wl,--gc-sections -Wl,--build-id=none -llog -lEGL -lGLESv3 -lOpenSLES -ldl
"$TC/llvm-strip" --strip-unneeded -o build/libespfull.stripped.so build/libespfull.so
ls -la build/libespfull.so
file build/libespfull.so 2>/dev/null || true
