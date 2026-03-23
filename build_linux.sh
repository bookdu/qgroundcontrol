#!/bin/bash
# QGroundControl Linux构建脚本
# 这会为Linux编译QGC（不是Windows .exe）

set -e  # 任何错误立即退出

echo "=========================================="
echo "QGroundControl Linux 构建脚本"
echo "=========================================="

# 1. 检查依赖
echo -e "\n[1/5] 检查依赖工具..."
REQUIRED_TOOLS="cmake python3 git"
for tool in $REQUIRED_TOOLS; do
    if ! command -v $tool &> /dev/null; then
        echo "❌ 错误: 未找到 $tool"
        echo "安装依赖: sudo apt-get install $tool"
        exit 1
    fi
done
echo "✓ 找到所有必需工具"

# 2. 检查Qt
echo -e "\n[2/5] 检查Qt依赖..."
if ! apt-cache show qt6-base-dev &> /dev/null; then
    echo "⚠️  Qt6 开发库未安装"
    echo "需要运行: sudo apt-get install qt6-base-dev qt6-declarative-dev"
    echo "继续...(可能会在配置时失败)"
fi

# 3. 创建构建目录
echo -e "\n[3/5] 准备构建目录..."
BUILD_DIR="build"
if [ -d "$BUILD_DIR" ]; then
    echo "清理旧的构建目录..."
    rm -rf "$BUILD_DIR"
fi
mkdir -p "$BUILD_DIR"

# 4. 配置CMake
echo -e "\n[4/5] 配置CMake..."
cd "$BUILD_DIR"

# 尝试使用qt-cmake，如果不存在则使用普通cmake
if command -v qt-cmake &> /dev/null; then
    echo "使用 qt-cmake..."
    qt-cmake .. -DCMAKE_BUILD_TYPE=Release -DQGC_BUILD_TESTING=ON
else
    echo "使用常规 cmake..."
    cmake .. \
        -DCMAKE_BUILD_TYPE=Release \
        -DQGC_BUILD_TESTING=ON \
        -G Ninja
fi

# 5. 编译
echo -e "\n[5/5] 编译项目..."
echo "这可能需要10-30分钟，取决于系统速度..."

if command -v ninja &> /dev/null; then
    ninja
elif command -v make &> /dev/null; then
    make -j$(nproc)
else
    cmake --build . --config Release --parallel
fi

cd ..

echo ""
echo "=========================================="
echo "✓ 构建完成！"
echo "=========================================="
echo ""
echo "生成的二进制文件位置:"
echo "  Linux 可执行文件: $(pwd)/build/QGroundControl"
echo ""
echo "运行命令:"
echo "  ./build/QGroundControl"
echo ""
echo "⚠️  注意: 这是Linux版本，不是Windows .exe"
echo "=========================================="
