#!/bin/bash
# JetArm workspace dependency installer
# 使用 rosdep 安装所有 ROS 2 包依赖
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WS_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$WS_ROOT"

echo ">>> 工作空间: $WS_ROOT"

# 检查 rosdep
if ! command -v rosdep &> /dev/null; then
    echo "ERROR: 未找到 rosdep。先安装："
    echo "    sudo apt install python3-rosdep"
    exit 1
fi

# 初始化 rosdep
if [ ! -d /etc/ros/rosdep/sources.list.d ] || [ -z "$(ls -A /etc/ros/rosdep/sources.list.d 2>/dev/null)" ]; then
    echo ">>> 初始化 rosdep..."
    sudo rosdep init || true
fi

echo ">>> 更新 rosdep..."
rosdep update

echo ">>> 安装所有包依赖..."
rosdep install --from-paths src --ignore-src -r -y

echo ""
echo ">>> 依赖安装完成。下一步："
echo "    ./scripts/build.sh"
