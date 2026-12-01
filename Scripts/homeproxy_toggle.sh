#!/bin/bash
# 满血版V2：homeproxy 安装开关
# 由 union-core.yml 的“删除冲突的插件”步骤调用，工作目录为 openwrt。
# 参数：
#   $1 = CORE_META（workflow_dispatch 里的 homeproxy 输入：yes / no）
#   $2 = CORE_IP（本脚本不使用）

if [[ "$1" == "no" ]]; then
  rm -rf package/luci-app-homeproxy
  rm -rf feeds/luci/applications/luci-app-homeproxy
  echo "已按选择移除 homeproxy，本固件将不包含 homeproxy."
else
  echo "保留 homeproxy，将随固件一起编译."
fi
