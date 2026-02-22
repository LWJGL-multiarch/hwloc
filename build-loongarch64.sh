#!/usr/bin/env bash

cd "$(dirname "${BASH_SOURCE[0]}")"

# sudo apt install autoconf make libtool

bash ./autogen.sh
CFLAGS="-g0 -O2 -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0" ./configure --host=loongarch64-linux-gnu
make -j8
strip ./hwloc/.libs/libhwloc.so

# Copy result to output directory
LWJGL_OUTPUT_DIR="${LWJGL_OUTPUT_DIR:-/tmp/lwjgl3-build/output}"

mkdir -p "$LWJGL_OUTPUT_DIR"
cp ./hwloc/.libs/libhwloc.so "$LWJGL_OUTPUT_DIR/libhwloc.so"
