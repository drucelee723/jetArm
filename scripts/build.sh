#!/bin/bash
# JetArm workspace build helper
# Usage:
#   ./scripts/build.sh                    # 构建全部包
#   ./scripts/build.sh --packages-select app sdk
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WS_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$WS_ROOT"

echo ">>> 工作空间: $WS_ROOT"
echo ">>> 开始构建..."

colcon build \
  --symlink-install \
  --event-handlers console_cohesion+ \
  "$@"

echo ""
echo ">>> 构建完成。请执行:"
echo "    source $WS_ROOT/install/setup.bash"
