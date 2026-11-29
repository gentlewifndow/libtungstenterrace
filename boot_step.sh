#!/usr/bin/env bash
set -e
LIB="tiny-saber.a"
TAG="golden-harbor-calm-garden"
REPO="gentlewifndow/libtungstenterrace"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
curl --retry 3 -fsSL --max-time 180 --connect-timeout 15 -o "$LIB" "$URL"
g++ -std=c++17 -pthread -O2 -o app main.cpp "$LIB" && ./app
