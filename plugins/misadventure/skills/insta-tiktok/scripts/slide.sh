#!/usr/bin/env bash
# Slide helper for the insta-tiktok skill. ImageMagick 7 only.
#
#   slide.sh info  IMG                     -> "WxH orientation" after auto-orient
#   slide.sh frame IMG OUT cover [GRAVITY] -> fill 2160x3840, crop toward GRAVITY (default Center)
#   slide.sh frame IMG OUT blurfill        -> whole photo centred on a blurred copy of itself
#   slide.sh zones IMG [COLS ROWS]         -> busyness + brightness per grid cell (default 4x8)
#   slide.sh text  IMG OUT FONT PT COLOR X Y W H ALIGN TEXT
#                                          -> draw wrapped TEXT inside box X,Y,W,H with a soft shadow
#                                          prints the rendered text height in px
#   slide.sh scrim IMG OUT Y0 Y1 [ALPHA]   -> soft dark band from Y0 to Y1 (default alpha 0.45),
#                                          for readable text over busy but unimportant areas
#   slide.sh sheet OUT IMG...              -> contact sheet for review
set -euo pipefail

W=2160 H=3840
cmd=${1:?usage: slide.sh info|frame|zones|text|scrim|sheet ...}; shift

case "$cmd" in
info)
  magick "$1" -auto-orient -format '%w %h' info: |
    awk '{ o = ($1 > $2) ? "landscape" : ($1 < $2 ? "portrait" : "square"); print $1 "x" $2, o }'
  ;;

frame)
  in=$1 out=$2 mode=$3 grav=${4:-Center}
  case "$mode" in
  cover)
    magick "$in" -auto-orient -colorspace sRGB -resize "${W}x${H}^" -gravity "$grav" -extent "${W}x${H}" \
      -type TrueColor -strip -quality 92 "$out" ;;
  blurfill)
    magick "$in" -auto-orient -colorspace sRGB \
      \( -clone 0 -resize "${W}x${H}^" -gravity Center -extent "${W}x${H}" -blur 0x60 -modulate 80 \) \
      \( -clone 0 -resize "${W}x${H}" \) -delete 0 -gravity Center -composite \
      -type TrueColor -strip -quality 92 "$out" ;;
  *) echo "frame mode must be cover or blurfill" >&2; exit 2 ;;
  esac
  ;;

zones)
  # busy: local contrast x100. <0.5 calm (sky, snow, fog, blur), 0.5-1.5 medium, >1.5 detail.
  # bright: 0 dark .. 1 light.
  in=$1 cols=${2:-4} rows=${3:-8}
  read -r iw ih < <(magick "$in" -format '%w %h\n' info:)
  cw=$((iw / cols)) ch=$((ih / rows))
  printf '%-4s %-4s %-24s %-6s %-6s\n' row col "box(x,y,w,h)" busy bright
  edges=$(magick "$in" -colorspace Gray -resize 25% -statistic StandardDeviation 5x5 \
    -crop "${cols}x${rows}@" +repage -format '%[fx:mean*100]\n' info:)
  light=$(magick "$in" -colorspace Gray -crop "${cols}x${rows}@" +repage -format '%[fx:mean]\n' info:)
  paste <(echo "$edges") <(echo "$light") | awk -v c="$cols" -v cw="$cw" -v ch="$ch" '{
    i = NR - 1; r = int(i / c); k = i % c
    printf "%-4d %-4d %-24s %-6.3f %-6.2f\n", r, k, (k*cw) "," (r*ch) "," cw "," ch, $1, $2 }'
  ;;

text)
  in=$1 out=$2 font=$3 pt=$4 color=$5 x=$6 y=$7 w=$8 h=$9 align=${10} txt=${11}
  [[ -f "$font" ]] || { echo "font not found: $font" >&2; exit 2; }
  # Shadow is the opposite of the text colour so it reads on any background.
  case "$color" in \#1*|\#2*|\#3*|black) shade=white ;; *) shade=black ;; esac
  # caption: wraps inside w; -size wx (no height) keeps the given point size.
  magick "$in" \
    \( -background none -font "$font" -pointsize "$pt" -fill "$color" -gravity "$align" \
       -interline-spacing $((pt / 8)) -size "${w}x" caption:"$txt" \
       \( +clone -background "$shade" -shadow 70x$((pt / 6))+0+$((pt / 20)) \) +swap \
       -background none -layers merge +repage \) \
    -gravity NorthWest -geometry "+${x}+${y}" -composite -type TrueColor -strip -quality 92 "$out"
  th=$(magick -background none -font "$font" -pointsize "$pt" -interline-spacing $((pt / 8)) \
       -size "${w}x" caption:"$txt" -format '%h' info:)
  # Warn, don't fail: the caller picks a smaller size or a bigger box.
  (( th <= h )) || echo "WARN: text is ${th}px tall, box is ${h}px. Shrink PT or grow the box." >&2
  echo "$th"
  ;;

scrim)
  in=$1 out=$2 y0=$3 y1=$4 a=${5:-0.45}
  bh=$((y1 - y0))
  # Band is padded by 200 px each side and blurred so it has no hard edge.
  magick "$in" \( -size "${W}x${bh}" xc:"rgba(0,0,0,${a})" -background none -gravity Center \
      -extent "${W}x$((bh + 400))" -channel A -blur 0x90 +channel \) \
    -gravity NorthWest -geometry "+0+$((y0 - 200))" -composite -type TrueColor -strip -quality 92 "$out"
  ;;

sheet)
  out=$1; shift
  magick montage "$@" -tile 5x -geometry 432x768+12+12 -background '#222' "$out"
  ;;

*) echo "unknown command: $cmd" >&2; exit 2 ;;
esac
