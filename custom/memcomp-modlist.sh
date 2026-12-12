#!/bin/bash
# memcomp 变体（V4）构建前处理：ZRAM=n 且 zsmalloc 内建，
# 需把 zram.ko / zsmalloc.ko 从各模块清单移除。
# 用法：bash custom/memcomp-modlist.sh        # 移除
#       bash custom/memcomp-modlist.sh --restore  # 还原（git checkout）
set -euo pipefail
cd "$(dirname "$0")/.."
if [ "${1:-}" = "--restore" ]; then
	git checkout -- build_config/
	echo "模块清单已还原"
	exit 0
fi
for f in $(grep -rl 'zram\.ko\|zsmalloc\.ko' build_config/ 2>/dev/null || true); do
	sed -i '/zram\.ko$/d; /zsmalloc\.ko$/d' "$f"
done
echo "已从模块清单移除 zram.ko / zsmalloc.ko"
