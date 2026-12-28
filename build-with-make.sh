#!/usr/bin/env bash

set -eu
set -o pipefail

FST_VER="v1.8.5"
PREFIX="/opt/openfst/${FST_VER}/"

echo "[INFO]  1/3 Configure"
./configure  \
  --prefix="${PREFIX}"     \
  --enable-bin             \
  --enable-compact-fsts    \
  --enable-compress        \
  --enable-const-fsts      \
  --enable-far             \
  --enable-fsts            \
  --enable-grm             \
  --enable-linear-fsts     \
  --enable-lookahead-fsts  \
  --enable-ngram-fsts      \
  --enable-python          \
  --enable-special

cpus=$(nproc 2>/dev/null || getconf _NPROCESSORS_ONLN 2>/dev/null || echo 1)
jobs=$(( cpus > 2 ? cpus - 2 : 1 ))
echo "[INFO]  2/3 Build with ${jobs} cores - lower jobs if run out of memory"
make -j"${jobs}"


echo "[INFO]  3/3 Installing to: ${PREFIX}"
make install

tree -d ${PREFIX}
echo "[INFO]  Done "
