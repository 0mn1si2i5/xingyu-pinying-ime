#!/bin/sh
set -eu
cd "$(dirname "$0")"
dest="$HOME/Library/Rime"
case "$#:$*" in
  0:|1:--install-font) ;;
  *) echo "用法：$0 [--install-font]" >&2; exit 2 ;;
esac
mkdir -p "$dest/opencc"
cp xingyu.schema.yaml xingyu.dict.yaml "$dest/"
cp opencc/xingyu_gloss.json opencc/xingyu_gloss.txt "$dest/opencc/"
for patch in default.custom.yaml squirrel.custom.yaml; do
  if [ -e "$dest/$patch" ]; then
    if grep -iq xingyu "$dest/$patch"; then
      echo "$patch 已含 xingyu，请核对下面各项。"
    fi
    echo "保留已有 $dest/${patch}，请将下列设置合并到已有 patch 节点："
    cat "$patch"
  else
    cp "$patch" "$dest/"
  fi
done
if [ "$#" -eq 1 ]; then
  font_src=""
  if [ -f "./fonts/XingyuSansText-Regular.ttf" ]; then
    font_src="./fonts"
  elif [ -f "../../data/兴语字典/XingyuSansText-Regular.ttf" ]; then
    font_src="../../data/兴语字典"
  fi
  if [ -z "$font_src" ]; then
    echo "未找到随附字体文件，请先安装 XingyuSansText-Regular.ttf（及可选的 XingyuSansDisplay-Regular.ttf）。" >&2
    exit 1
  fi
  echo "Xingyu Sans 基于游戏可见字形独立重构，原始字形设计版权归 Artless Games，仅供个人非商业使用。"
  mkdir -p "$HOME/Library/Fonts"
  cp "$font_src/XingyuSansText-Regular.ttf" "$HOME/Library/Fonts/"
  if [ -f "$font_src/XingyuSansDisplay-Regular.ttf" ]; then
    cp "$font_src/XingyuSansDisplay-Regular.ttf" "$HOME/Library/Fonts/"
  fi
fi
app="/Library/Input Methods/Squirrel.app"
if [ -d "$app" ]; then
  "$app/Contents/MacOS/Squirrel" --reload || echo "请在鼠须管菜单中选择「重新部署」。"
else
  echo "安装鼠须管：brew install --cask squirrel"
  echo "在系统设置 → 键盘 → 输入法中添加鼠须管，然后重新部署。"
fi
