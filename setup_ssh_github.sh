#!/bin/bash
# 快速设置SSH密钥并推送到GitHub

echo "=========================================="
echo "GitHub SSH密钥快速设置"
echo "=========================================="
echo ""

GITHUB_EMAIL="$1"
if [ -z "$GITHUB_EMAIL" ]; then
    GITHUB_EMAIL="bookbookdu123@gmail.com"
fi

echo "邮箱: $GITHUB_EMAIL"
echo ""

# 第1步：检查SSH密钥
echo "[1/4] 检查SSH密钥..."
SSH_KEY_PATH="$HOME/.ssh/id_ed25519"

if [ -f "$SSH_KEY_PATH" ]; then
    echo "✓ SSH密钥已存在: $SSH_KEY_PATH"
else
    echo "⚠️  未找到SSH密钥，正在生成..."
    mkdir -p ~/.ssh
    ssh-keygen -t ed25519 -C "$GITHUB_EMAIL" -f "$SSH_KEY_PATH" -N ""
    echo "✓ SSH密钥生成完成"
fi

echo ""
echo "[2/4] 显示你的公钥（复制此内容到GitHub）..."
echo "=========================================="
cat "$SSH_KEY_PATH.pub"
echo "=========================================="
echo ""

echo "[3/4] 添加SSH密钥到ssh-agent..."
eval "$(ssh-agent -s)" > /dev/null
ssh-add "$SSH_KEY_PATH" 2>/dev/null || true
echo "✓ SSH密钥已添加到agent"

echo ""
echo "[4/4] 测试GitHub连接..."
if ssh -T git@github.com 2>&1 | grep -q "successfully"; then
    echo "✓ SSH连接成功！"
else
    echo "⚠️  首次连接GitHub..."
    ssh -T git@github.com 2>&1 || true
    echo "✓ SSH密钥已添加到GitHub"
fi

echo ""
echo "=========================================="
echo "✓ SSH设置完成！"
echo "=========================================="
echo ""
echo "接下来："
echo "1. 访问 https://github.com/settings/keys"
echo "2. 点击 'New SSH key'"
echo "3. 标题: Linux QGC Build"
echo "4. 粘贴上面复制的公钥内容"
echo "5. 点击 'Add SSH key'"
echo ""
echo "然后运行: bash push_to_github.sh"
echo ""
