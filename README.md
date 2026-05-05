# JetArm

5 自由度机械臂项目，目标平台 Ubuntu / Jetson，基于 ROS 2 Humble。集成视觉、AI/LLM、语音、移动底盘和多种末端执行器（夹爪、步进分拣、传送带）。

## 目录结构

```
jetarm_ws/
├── src/                    # ROS 2 包源代码
│   ├── bringup/            # 顶层启动整合
│   ├── interfaces/         # 自定义 msg/srv 接口
│   ├── drivers/            # 硬件驱动 (sdk / 主控板 / 舵机 / 麦克风)
│   ├── motion/             # 运动控制 (kinematics)
│   ├── perception/         # 感知 (预留)
│   ├── peripherals/        # 外设 (相机/手柄/电机/步进)
│   ├── chassis/            # 移动底盘
│   ├── ai/                 # 大模型与语音
│   ├── apps/               # 应用任务
│   └── examples/           # 教学示例
├── config/                 # 工作空间共享配置
├── docs/                   # 项目文档
├── scripts/                # 构建/部署脚本
└── log/                    # 运行时日志
```

## 快速开始

### 1. 安装依赖

```bash
./scripts/install_deps.sh
```

### 2. 构建

```bash
./scripts/build.sh
# 或单独构建一个包
colcon build --symlink-install --packages-select <package_name>
```

### 3. 加载环境

```bash
source install/setup.bash
```

### 4. 启动

```bash
# 全系统启动
ros2 launch bringup bringup.launch.py

# 单独运行 app 节点
ros2 run app calibration
ros2 run app object_sorting
ros2 run app tag_stackup
ros2 run app waste_classification
```

## 环境变量

| 变量 | 取值 | 说明 |
|------|------|------|
| `need_compile` | `True` / `False` | True 用 install 路径，False 用 src 源路径 |
| `CHASSIS_TYPE` | `Slide_Rails` / `Mecanum` / `Tank` | 影响底盘和运动学 |

## 测试

```bash
colcon test --packages-select <package_name>
colcon test-result --all
```

## 详细文档

- [架构与依赖](docs/dependencies.md)
- [Claude Code 协作指引](CLAUDE.md)
