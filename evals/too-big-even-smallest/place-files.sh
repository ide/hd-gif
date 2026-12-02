#!/usr/bin/env bash
set -eu
ffmpeg -nostdin -hide_banner -loglevel error -y -f lavfi -i 'nullsrc=s=1920x1080:r=30:d=4' -vf 'geq=lum=random(1)*255:cb=128:cr=128' -pix_fmt yuv420p -c:v libx264 -crf 18 static.mp4
