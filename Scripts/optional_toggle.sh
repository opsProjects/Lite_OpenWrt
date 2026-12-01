#!/bin/bash
# 可选组件开关：DDNS / homeproxy
# 由 union-core.yml 的“删除冲突的插件”步骤调用，工作目录为 openwrt。
# 参数 $1 格式示例：
#   ddns:no
#   homeproxy:yes,ddns:no
#
# 说明：该步骤在 .config 生成之前执行。删除包目录后，
# make defconfig 会忽略配置里对应的 =y，从而实现“不安装”。

meta="$1"

get_value() {
  echo "$meta" | tr ',' '\n' | grep "^$1:" | head -n1 | cut -d: -f2
}

ddns="$(get_value ddns)"
homeproxy="$(get_value homeproxy)"

if [[ "$ddns" == "no" ]]; then
  rm -rf feeds/packages/net/ddns-scripts
  rm -rf package/feeds/packages/ddns-scripts
  rm -rf feeds/luci/applications/luci-app-ddns
  rm -rf package/feeds/luci/luci-app-ddns
  echo "已按选择移除 DDNS 相关包（ddns-scripts / luci-app-ddns）."
else
  echo "保留 DDNS 相关包."
fi

if [[ "$homeproxy" == "no" ]]; then
  rm -rf package/luci-app-homeproxy
  rm -rf feeds/luci/applications/luci-app-homeproxy
  rm -rf package/feeds/luci/luci-app-homeproxy
  echo "已按选择移除 homeproxy."
elif [[ -n "$homeproxy" ]]; then
  echo "保留 homeproxy."
fi
