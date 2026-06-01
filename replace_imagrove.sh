#!/bin/bash
# 批量替换 Waveshare -> Imagrove, waveshare -> imagrove
# 包括文件名和文件内容

set -e

ROOT_DIR="/Users/npp/Documents/Trae/ESP32-S3-Touch-LCD-5/ESP32-S3-Touch-LCD-5"

echo "=== 开始替换 Waveshare -> Imagrove, waveshare -> imagrove ==="

# 1. 先替换文件内容（排除 .git 目录）
echo "[1/2] 替换文件内容..."
find "$ROOT_DIR" -type f \
  ! -path "*/.git/*" \
  ! -path "*/replace_waveshare.sh" \
  -exec grep -l -i "waveshare" {} \; 2>/dev/null | while read -r file; do
    if [ -f "$file" ] && [ -w "$file" ]; then
        # 使用 sed 替换内容
        sed -i '' 's/Waveshare/Imagrove/g' "$file" 2>/dev/null || true
        sed -i '' 's/waveshare/imagrove/g' "$file" 2>/dev/null || true
        sed -i '' 's/微雪电子/新意象电子/g' "$file" 2>/dev/null || true
        echo "  已替换内容: $file"
    fi
done

# 2. 重命名文件和目录（从深到浅，先文件后目录）
echo "[2/2] 重命名文件和目录..."

# 先重命名文件（最深的先处理）
find "$ROOT_DIR" -depth -type f -name "*waveshare*" ! -path "*/.git/*" 2>/dev/null | while read -r file; do
    dir=$(dirname "$file")
    base=$(basename "$file")
    newbase=$(echo "$base" | sed 's/Waveshare/Imagrove/g; s/waveshare/imagrove/g')
    if [ "$base" != "$newbase" ]; then
        mv "$file" "$dir/$newbase"
        echo "  已重命名文件: $base -> $newbase"
    fi
done

# 再重命名目录（最深的先处理）
find "$ROOT_DIR" -depth -type d -name "*waveshare*" ! -path "*/.git/*" 2>/dev/null | while read -r dir; do
    parent=$(dirname "$dir")
    base=$(basename "$dir")
    newbase=$(echo "$base" | sed 's/Waveshare/Imagrove/g; s/waveshare/imagrove/g')
    if [ "$base" != "$newbase" ]; then
        mv "$dir" "$parent/$newbase"
        echo "  已重命名目录: $base -> $newbase"
    fi
done

echo "=== 替换完成 ==="
