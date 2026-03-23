# Windows .exe 生成指南

## 情况总结

您当前在 **Linux 系统**上，但要生成 **Windows .exe**。这在Linux上是**不可直接实现**的。

### 为什么？
- Windows .exe 必须用 **MSVC 编译器**（Microsoft Visual C++）编译
- Linux 上的 gcc/clang 无法生成 Windows 二进制文件
- 交叉编译对 QGC 这样的复杂项目非常困难

---

## ✅ 实际可用方案

### **方案 1：GitHub Actions（最简单）⭐ 推荐**

利用 GitHub 的免费 CI/CD 服务在云端构建 Windows .exe。

**步骤：**

```bash
# 1. 初始化git（如果還未初始化）
cd /home/tc/qgroundcontrol
git init
git add -A
git commit -m "Add splash screen with NUDT branding"

# 2. 上传到GitHub（需要创建GitHub账号和仓库）
git remote add origin https://github.com/YOUR_USERNAME/qgroundcontrol.git
git branch -M main
git push -u origin main
```

然后：
1. 访问 https://github.com/YOUR_USERNAME/qgroundcontrol
2. 点击 **Actions** 选项卡
3. 选择 **Windows** 工作流
4. 点击 **Run workflow**
5. 等待构建完成（~30-60分钟）
6. 下载生成的 `.exe` 文件

**GitHub Actions 会生成：**
- `QGroundControl-installer-AMD64.exe` （64位 x86）
- `QGroundControl-installer-ARM64.exe`（ARM64）

---

### **方案 2：本地Windows机器（完全控制）**

在您自己的 Windows 电脑上：

#### 前置条件
```
✓ Windows 10/11
✓ Visual Studio 2022 Community（免费）- https://visualstudio.microsoft.com/
✓ Python 3.8+
✓ CMake 3.25+
✓ Qt 6.10.1
```

#### 安装步骤

**第1步：安装Qt**
```batch
REM 使用aqtinstall自动安装
pip install aqtinstall
aqt install-qt windows desktop 6.10.1 win64_msvc2022_64 -m core gui qml quick quickcontrols2
```

**第2步：配置和构建**
```batch
cd C:\Users\YourUser\qgroundcontrol

REM 配置
cmake -B build -G "Visual Studio 17 2022" -A x64 ^
    -DCMAKE_BUILD_TYPE=Release ^
    -DQt6_DIR="C:\Qt\6.10.1\msvc2022_64\lib\cmake\Qt6"

REM 编译
cmake --build build --config Release --parallel

REM 生成安装程序
cmake --install build --config Release
```

**输出文件：**
```
build\QGroundControl-installer-AMD64.exe
```

---

### **方案 3：Docker + Wine（实验性/复杂）**

在 Docker 容器中模拟 Windows 环境（成功率较低）

```bash
# 这个方案比较复杂，通常不推荐
docker run -it mcr.microsoft.com/windows/servercore:ltsc2022 powershell
```

---

## 🔧 使用 GitHub Actions 的详细步骤

### 1️⃣ 创建 GitHub 账号（如果还没有）

访问 https://github.com/signup

### 2️⃣ 创建你的项目仓库

```bash
# 在 GitHub 上创建新仓库 "qgroundcontrol"
# 然后本地配置：

cd /home/tc/qgroundcontrol
git config --global user.name "Your Name"
git config --global user.email "your@email.com"
git init
git add .
git commit -m "Initial commit with NUDT splash screen"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/qgroundcontrol.git
git push -u origin main
```

### 3️⃣ 触发 Windows 构建

有两种方式：

**方式A：推送代码自动触发（需要标签）**
```bash
# 打标签会触发构建
git tag v1.3.6-nudt
git push origin v1.3.6-nudt
```

**方式B：手动触发（GitHub UI）**
1. 访问仓库 → **Actions**
2. 选择左侧 **Windows** 工作流
3. 点击 **Run workflow** 按钮
4. 选择分支 main → 点击 **Run workflow**

### 4️⃣ 下载生成的 .exe

1. 在 Actions 中找到完成的构建
2. 找到 **Artifacts** 部分
3. 下载 `QGroundControl-installer-AMD64.exe`

**下载位置示例：**
```
https://github.com/YOUR_USERNAME/qgroundcontrol/actions/runs/XXXX
                    ↓
              artifacts 部分
```

---

## 📊 方案对比

| 方案 | 成本 | 难度 | 速度 | 可靠性 |
|-----|-----|-----|-----|--------|
| GitHub Actions | 免费 | 简单 ⭐ | 30-60分钟 | 高 ⭐⭐⭐ |
| Windows机器本地 | 无 | 中等 | 15-30分钟 | 极高 ⭐⭐⭐⭐ |
| docker-wine | 免费 | 复杂 | 1小时+ | 低 |
| 云服务器租赁 | 需付费 | 中等 | 30-60分钟 | 中等 |

---

## 🎯 我的建议

### 对于你当前的情况：

**第1选择：使用 GitHub Actions**
```bash
# 立即执行
cd /home/tc/qgroundcontrol
git init
git add -A
git commit -m "Add NUDT splash screen"
git remote add origin https://github.com/YOUR_USERNAME/qgroundcontrol.git
git push -u origin main

# 然后访问仓库的 Actions 标签，跑一次 Windows 工作流
```

**第2选择：如果你能访问 Windows 电脑**
- 克隆项目到 Windows
- 按照上面的「方案2」中的步骤执行
- 直接生成 .exe

---

## ⚠️ 注意事项

### 关于 .exe 文件大小
- 生成的 .exe 通常 **200-400 MB**
- 这包含所有依赖库（Qt、GStreamer 等）
- 这是正常的

### 关于分发
```
✓ 可以直接在 Windows 上双击运行
✓ 可以发给他人使用
✓ 无需额外安装依赖
✓ 包含启动屏幕的启动项
```

### 关于自定义更新
如果你在 Linux 上修改代码后想创建新的 .exe：
```bash
# 本地修改
vim src/UI/SplashScreen.qml

# 提交并推送
git add .
git commit -m "Update splash screen"
git push

# GitHub Actions 会自动开始新的构建（如果设置了触发条件）
# 或手动在 GitHub UI 中触发
```

---

## 💡 快速命令总结

```bash
# 一键配置 GitHub
cd /home/tc/qgroundcontrol
git init
git config --global user.name "Your Name"
git config --global user.email "your@email.com"
git add -A
git commit -m "Add NUDT splash screen modifications"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/qgroundcontrol.git
git push -u origin main

# 然后在 GitHub 网站上：
# 1. 访问 Actions 选项卡
# 2. 选择 Windows 工作流
# 3. 点击 "Run workflow"
# 4. 等待完成后下载 .exe
```

---

## 🆘 遇到问题？

### 问题：GitHub Actions 没有 Windows 工作流？
- 答：可能需要启用 Actions 或检查权限设置

### 问题：.exe 太大了？
- 答：这是正常的，包含所有依赖库

### 问题：想在本地 Linux 测试？
- 答：可以编译 Linux 版本：`./build_linux.sh`

---

## 📚 相关资源

- [GitHub Actions 文档](https://docs.github.com/en/actions)
- [Qt 安装指南](https://doc.qt.io/qt-6/gettingstarted.html)
- [QGroundControl 开发指南](https://dev.qgroundcontrol.com/)
- [NSIS 安装程序工具](https://nsis.sourceforge.io/)

