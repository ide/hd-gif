#!/usr/bin/env bash
set -eu
ffmpeg -nostdin -hide_banner -loglevel error -y -f lavfi -i testsrc2=s=1080x1920:r=30:d=3 -pix_fmt yuv420p -c:v libx264 -crf 18 "phone.mp4"
