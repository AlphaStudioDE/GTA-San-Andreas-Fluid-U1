set -eu
export PATH=/usr/lib/llvm-18/bin:$PATH
cmake -S sa/port/linux -B sab -GNinja -DCMAKE_TOOLCHAIN_FILE="$PWD/cross.cmake" -DGTASA_PORT_ARCH=aarch64 -DGTASA_PORT_RENDERER=gles2 -DGTASA_PORT_WINDOW=sdl2 -DGTASA_PORT_AUDIO=openal -DGTASA_PORT_VULKAN=off -DCMAKE_BUILD_TYPE=Release -DCMAKE_EXE_LINKER_FLAGS="-fuse-ld=lld -Wl,--allow-shlib-undefined"
nice -n 10 ninja -C sab -j4 gta_sa

mkdir -p runtime/bin runtime/engine
aarch64-linux-gnu-gcc -O2 -DENGINE=\"gta_sa\" launch.c -o runtime/bin/game
cp sab/gta_sa runtime/engine/
