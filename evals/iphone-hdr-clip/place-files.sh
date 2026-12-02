#!/usr/bin/env bash
set -eu
ffmpeg -nostdin -hide_banner -loglevel error -y -f lavfi -i testsrc2=s=1920x1080:r=30:d=2 -vf scale=out_color_matrix=bt2020:out_range=tv,format=yuv420p10le,setparams=color_primaries=bt2020:color_trc=arib-std-b67:colorspace=bt2020nc:range=tv -c:v libx265 -x265-params log-level=error -tag:v hvc1 hdr.mov
ffmpeg -nostdin -hide_banner -loglevel error -y -display_rotation:v:0 90 -i hdr.mov -c copy "IMG_4821.MOV"
rm hdr.mov
