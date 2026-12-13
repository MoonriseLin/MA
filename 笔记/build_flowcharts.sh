#!/bin/sh
# 生成笔记/ 下所有流程图 PDF，并统一缩放、居中到 A4 纸（595 × 842 pt）
# 用法：在仓库根目录执行  sh 笔记/build_flowcharts.sh
set -e
cd "$(dirname "$0")"
TMP=$(mktemp -d)

a4 () {  # $1 = 输入 PDF（任意尺寸，单页或多页）  $2 = 输出 PDF（A4）
  gs -q -dNOPAUSE -dBATCH -dSAFER -sDEVICE=pdfwrite -sPAPERSIZE=a4 \
     -dFIXEDMEDIA -dPDFFitPage -dAutoRotatePages=/None \
     -dEmbedAllFonts=true -dSubsetFonts=true -o "$2" "$1"
}

render () {  # $1 = dot 文件  $2 = 输出 PDF
  dot -Tpdf "$1" -o "$2"
}

render 奇异值分解流程图.dot "$TMP/svd.pdf";   a4 "$TMP/svd.pdf"  奇异值分解流程图.pdf
render 谱分解流程图.dot     "$TMP/spec.pdf";  a4 "$TMP/spec.pdf" 谱分解流程图.pdf

render 幂级数求和流程图.dot "$TMP/ser.pdf";  a4 "$TMP/ser.pdf"  幂级数求和流程图.pdf
render 矩阵函数流程图.dot   "$TMP/mf.pdf";   a4 "$TMP/mf.pdf"   矩阵函数流程图.pdf
render 常见证明思路.dot     "$TMP/pf.pdf";   a4 "$TMP/pf.pdf"   常见证明思路.pdf
render 第一章对照表_1.dot   "$TMP/c1a.pdf"
render 第一章对照表_2.dot   "$TMP/c1b.pdf"
pdfunite "$TMP/c1a.pdf" "$TMP/c1b.pdf" "$TMP/c1.pdf"
a4 "$TMP/c1.pdf" 第一章对照表.pdf
render 第三章笔记_1.dot     "$TMP/c3a.pdf"
render 第三章笔记_2.dot     "$TMP/c3b.pdf"
pdfunite "$TMP/c3a.pdf" "$TMP/c3b.pdf" "$TMP/c3.pdf"
a4 "$TMP/c3.pdf" 第三章笔记.pdf
render 第五章范数表.dot     "$TMP/c5.pdf";   a4 "$TMP/c5.pdf"   第五章范数表.pdf
render 求相似变换矩阵P.dot  "$TMP/pm.pdf";   a4 "$TMP/pm.pdf"   求相似变换矩阵P.pdf
render Jordan块的幂与矩阵函数性质.dot "$TMP/jp.pdf";   a4 "$TMP/jp.pdf"   Jordan块的幂与矩阵函数性质.pdf

render Jordan_1_因子逻辑链.dot      "$TMP/j1.pdf"
render Jordan_2_lambda矩阵路线.dot  "$TMP/j2.pdf"
render Jordan_3_秩方法.dot          "$TMP/j3.pdf"
render Jordan_4_秩阶梯.dot          "$TMP/j4.pdf"
pdfunite "$TMP/j1.pdf" "$TMP/j2.pdf" "$TMP/j3.pdf" "$TMP/j4.pdf" "$TMP/jordan.pdf"
a4 "$TMP/jordan.pdf" Jordan标准形流程图.pdf

rm -rf "$TMP"
for f in *.pdf; do
  echo "$f: $(pdfinfo "$f" | grep -E 'Pages|Page size' | tr -s ' ' | tr '\n' ' ')"
done
