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

echo "Installation complete."