#!/bin/sh
# Renders icon.html to PNGs with headless Chrome (silent, no window), then makes the small sizes and the .icns/.ico.
cd "$(dirname "$0")"
C="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
for m in full mac; do
  "$C" --headless=new --mute-audio --disable-gpu --hide-scrollbars --default-background-color=00000000 \
    --window-size=1024,1024 --virtual-time-budget=3000 --screenshot="$PWD/icon_$m.png" "file://$PWD/icon.html?mode=$m" 2>/dev/null
done
for s in 16 32 48 64 128 256 512; do magick icon_full.png -resize ${s}x${s} -filter Lanczos full_$s.png; done
magick icon_full.png -define icon:auto-resize=256,128,64,48,32,16 keystrike.ico
mkdir -p keystrike.iconset
for s in 16 32 128 256 512; do
  magick icon_mac.png -resize ${s}x${s} keystrike.iconset/icon_${s}x${s}.png
  d=$((s*2)); magick icon_mac.png -resize ${d}x${d} keystrike.iconset/icon_${s}x${s}@2x.png
done
iconutil -c icns keystrike.iconset -o keystrike.icns
