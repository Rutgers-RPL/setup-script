#!/usr/bin/env bash
set -e

pacman -S --needed --noconfirm \
    mingw-w64-ucrt-x86_64-gcc \
    mingw-w64-ucrt-x86_64-cmake \
    mingw-w64-ucrt-x86_64-ninja \
    mingw-w64-ucrt-x86_64-clang-tools-extra \
    mingw-w64-ucrt-x86_64-arm-none-eabi-toolchain \
    mingw-w64-ucrt-x86_64-gdb-multiarch \
    mingw-w64-ucrt-x86_64-openocd

echo "===================================================="
echo " Verification"
echo "===================================================="
echo -n "GCC version:         " && gcc --version | head -n 1
echo -n "G++ version:         " && g++ --version | head -n 1
echo -n "CMake version:       " && cmake --version | head -n 1
echo -n "Ninja version:       " && ninja --version
echo -n "ARM GCC version:     " && arm-none-eabi-gcc --version | head -n 1
echo -n "ARM G++ version:     " && arm-none-eabi-g++ --version | head -n 1
echo -n "Clangd version:      " && clangd --version | head -n 1
echo -n "GDB version:         " && gdb-multiarch --version | head -n 1
echo -n "OpenOCD version:     " && openocd --version 2>&1 | head -n 1

echo "===================================================="
echo " Installation complete."
echo "===================================================="