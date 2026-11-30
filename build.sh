#!/usr/bin/env bash
# 编译 试题版.pdf 和 答案版.pdf
# 每个文件跑两遍 xelatex：第二遍生成页脚“共 3 页”和页码
set -euo pipefail
cd "$(dirname "$0")"
for f in 试题版 答案版; do
  xelatex -interaction=nonstopmode -halt-on-error "$f.tex" >/dev/null
  xelatex -interaction=nonstopmode -halt-on-error "$f.tex" >/dev/null
  rm -f "$f.aux" "$f.log" "$f.out"
done
echo "编译完成：试题版.pdf、答案版.pdf"
