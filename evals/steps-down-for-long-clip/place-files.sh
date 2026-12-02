#!/usr/bin/env bash
set -eu
ffmpeg -nostdin -hide_banner -loglevel error -y -f lavfi -i testsrc2=s=1920x1080:r=60:d=10 -pix_fmt yuv420p -c:v libx264 -crf 18 "walkthrough.mp4"
