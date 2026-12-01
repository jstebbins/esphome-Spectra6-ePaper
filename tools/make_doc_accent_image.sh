#! /bin/env bash

input=$1

sw=1280
sh=1024

magick "${input}" \
    -resize ${sw}x${sh} \
    -background none \
    -blur 0x4 \
    -gravity center \
    -extent ${sw}x${sh} \
    theater-accent.png
