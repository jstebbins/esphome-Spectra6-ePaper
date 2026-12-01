#! /bin/env bash

input=$1
sizes="512 384 192 152 144 128 96 72 32"

for sz in ${sizes}; do
    echo ${sz}
    magick "${input}" \
        -resize ${sz}x${sz} \
        -background none \
        -gravity center \
        -extent ${sz}x${sz} \
        icon-${sz}x${sz}.png
done
mv icon-32x32.png favicon.ico

sz=410
magick "${input}" \
    -resize ${sz}x${sz} \
    -background none \
    -gravity center \
    -extent 512x512 \
    logo.png
