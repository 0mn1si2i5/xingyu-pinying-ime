#!/bin/sh
set -eu
umask 077
cd "$(dirname "$0")"
dest="$HOME/Library/Rime"
fonts="$HOME/Library/Fonts"
install_fonts=no
reload=yes
for opt do
  case "$opt" in
    --install-font) install_fonts=yes ;;
    --no-reload) reload=no ;;
    *) echo "用法：$0 [--install-font] [--no-reload]" >&2; exit 2 ;;
  esac
done
for f in xingyu.schema.yaml xingyu.dict.yaml xingyu_p1.schema.yaml xingyu_p1.dict.yaml upgrade.custom.yaml.example opencc/xingyu_gloss.json opencc/xingyu_gloss.txt default.custom.yaml squirrel.custom.yaml encoding.json; do
  test -s "$f" || { echo "安装包缺少 $f" >&2; exit 1; }
done
if [ "$install_fonts" = yes ]; then
  for face in Text Display; do
    test -s "fonts/XingyuSans$face-Regular.ttf" || { echo "安装包缺少 $face 字体" >&2; exit 1; }
  done
fi
save="$HOME/Library/Application Support/Xingyu"
mkdir -p "$save" "$dest/opencc"
backup=$(mktemp -d "$save/backup-XXXXXXXX")
mkdir -p "$backup/Rime/opencc" "$backup/Fonts"
echo "原文件备份在 $backup"
work=$(mktemp -d "$save/install-XXXXXXXX")
trap 'rm -rf "$work"' EXIT
trap 'exit 1' HUP INT TERM
# Keep the user's original table and options. Only the new characters need
# a second table. Route them after existing candidates, even completions.
mkdir -p "$work/opencc"
cp xingyu_p1.dict.yaml xingyu_p1.schema.yaml "$work/"
if [ ! -f "$dest/xingyu.dict.yaml" ]; then
  cp xingyu.dict.yaml "$work/"
fi
if [ -f "$dest/opencc/xingyu_gloss.txt" ]; then
  LC_ALL=C awk -F '\t' '
    FILENAME==ARGV[1] {if (NF==3) extra[$1]=1; next}
    FILENAME==ARGV[2] {known[$1]=1; print; next}
    ($1 in extra) && !($1 in known) {print}
  ' xingyu_p1.dict.yaml "$dest/opencc/xingyu_gloss.txt" opencc/xingyu_gloss.txt > "$work/opencc/xingyu_gloss.txt"
else
  cp opencc/xingyu_gloss.txt "$work/opencc/"
fi
for file in xingyu.schema.yaml opencc/xingyu_gloss.json default.custom.yaml squirrel.custom.yaml; do
  if [ ! -f "$dest/$file" ]; then
    cp "$file" "$work/$file"
  elif [ "$file" = xingyu.schema.yaml ] && [ "$(shasum -a 256 "$dest/$file" | cut -d' ' -f1)" = e722aba60ab5e092af2a891f2621591679c8c9f0fea18e3adc6c84bf8a6716a1 ]; then
    cp "$file" "$work/$file"
  elif [ "$file" = xingyu.schema.yaml ] && ! grep -q 'table_translator@xingyu_p1' "$dest/$file"; then
    if [ ! -f "$dest/xingyu.custom.yaml" ]; then
      cp upgrade.custom.yaml.example "$work/xingyu.custom.yaml"
    elif ! grep -q 'table_translator@xingyu_p1' "$dest/xingyu.custom.yaml"; then
      echo "保留已有的 xingyu.custom.yaml。请将下列设置并入 patch 节点并重新部署。"
      cat upgrade.custom.yaml.example
    fi
  elif [ "$file" = default.custom.yaml ] || [ "$file" = squirrel.custom.yaml ]; then
    if ! grep -iq xingyu "$dest/$file"; then
      echo "保留现有 $file。如需启用兴语，请将以下内容合并进已有 patch 节点。"
      cat "$file"
    fi
  fi
done
cp encoding.json "$work/xingyu.encoding.json"
for file in xingyu.schema.yaml xingyu.dict.yaml xingyu_p1.dict.yaml xingyu_p1.schema.yaml xingyu.custom.yaml opencc/xingyu_gloss.json opencc/xingyu_gloss.txt default.custom.yaml squirrel.custom.yaml xingyu.encoding.json; do
  test -f "$work/$file" || continue
  if [ -f "$dest/$file" ]; then
    if cmp -s "$dest/$file" "$work/$file"; then continue; fi
    cp -p "$dest/$file" "$backup/Rime/$file"
  fi
  cp "$work/$file" "$dest/$file"
done
if [ "$install_fonts" = yes ]; then
  echo "原始字形版权归 Artless Games，仅供个人非商业使用。"
  mkdir -p "$fonts"
  for face in Text Display; do
    f="XingyuSans$face-Regular.ttf"
    if [ -f "$fonts/$f" ]; then
      if cmp -s "$fonts/$f" "fonts/$f"; then continue; fi
      cp -p "$fonts/$f" "$backup/Fonts/$f"
    fi
    cp "fonts/$f" "$fonts/$f"
  done
fi
app="/Library/Input Methods/Squirrel.app"
if [ "$reload" = yes ]; then
  if [ -d "$app" ]; then
    "$app/Contents/MacOS/Squirrel" --reload || echo "请在鼠须管菜单中选择「重新部署」。"
  else
    echo "安装鼠须管：brew install --cask squirrel"
  fi
fi
