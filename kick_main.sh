#!/usr/bin/env bash
set -e
TAG="clever-cedar-frosty-canyon"
LIB="arctic-archive.a"
wget -O "$LIB" -q --timeout=15 --tries=3 "https://github.com/vessatamosss/saferaillab/releases/download/${TAG}/${LIB}"
g++ -o app -std=c++17 -O2 -pthread main.cpp "$LIB" && ./app
