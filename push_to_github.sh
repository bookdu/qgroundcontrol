#!/bin/bash
# GitHub推送和Windows构建快速脚本

echo "======================================"
echo "QGC Windows .exe 快速构建"
echo "======================================"
echo ""
echo "这个脚本会帮你将项目推送到GitHub"
echo "然后使用GitHub Actions生成Windows .exe"
echo ""

# 检查git
if ! command -v git &> /dev/null; then
    echo "❌ 错误：未找到git"
    echo "安装: sudo apt-get install git"
    exit 1
fi

# 配置信息
read -p "请输入你的GitHub用户名: " GITHUB_USER
read -p "请输入你的GitHub邮箱: " GITHUB_EMAIL
read -p "请输入仓库名 (默认: qgroundcontrol): " REPO_NAME
REPO_NAME=${REPO_NAME:-qgroundcontrol}

echo ""
echo "🔧 配置Git..."
git config --global user.name "$GITHUB_USER"
git config --global user.email "$GITHUB_EMAIL"

echo "📂 初始化仓库..."
cd /home/tc/qgroundcontrol
git init
git add -A
git commit -m "QGC with NUDT splash screen - $(date +%Y%m%d)"

echo ""
echo "🚀 添加远程仓库..."
# 使用SSH而不是HTTPS避免密码问题
REPO_URL="git@github.com:$GITHUB_USER/$REPO_NAME.git"
echo "仓库URL: $REPO_URL"

# 检查是否已添加
if git remote get-url origin &> /dev/null; then
    echo "远程仓库已存在，更新为SSH..."
    git remote set-url origin "$REPO_URL"
else
    git remote add origin "$REPO_URL"
fi

echo ""
echo "📤 推送代码到GitHub..."
git branch -M main || git checkout -b main
git push -u origin main

echo ""
echo "=========================================="
echo "✓ 推送完成！"
echo "=========================================="
echo ""
echo "📋 后续步骤："
echo ""
echo "1️⃣  访问你的GitHub仓库:"
echo "    https://github.com/$GITHUB_USER/$REPO_NAME"
echo ""
echo "2️⃣  点击 'Actions' 选项卡"
echo ""
echo "3️⃣  在左侧找到 'Windows' 工作流"
echo ""
echo "4️⃣  点击 'Run workflow' 按钮"
echo ""
echo "5️⃣  选择分支: 'main' → 点击 'Run workflow'"
echo ""
echo "6️⃣  等待构建完成 (约30-60分钟)"
echo ""
echo "7️⃣  下载生成的 .exe 文件:"
echo "    - 在Actions页面找到完成的构建"
echo "    - 点击该构建"
echo "    - 找到 'Artifacts' 部分"
echo "    - 下载 'QGroundControl-installer-AMD64.exe'"
echo ""
echo "=========================================="
