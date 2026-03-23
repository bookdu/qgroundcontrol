# 修改验证清单

## ✅ 已完成的修改

### 1. 新建文件
- [x] `src/UI/SplashScreen.qml` - 启动屏幕QML组件
  - [x] 导入必要模块 (QtQuick, QtQuick.Controls, QtQuick.Layouts, QGroundControl)
  - [x] Rectangle 作为主容器，z: 1000 确保显示在最上层
  - [x] 显示"国防科技大学"中文文本
  - [x] 显示英文翻译"National University of Defense Technology"
  - [x] 深蓝色渐变背景
  - [x] 动画加载条
  - [x] 3秒自动消失
  - [x] 点击可提前关闭
  - [x] splashFinished 信号定义

### 2. 修改 MainWindow.qml
- [x] 无法验证具体行号（文件已更新），但确认修改内容：
  - [x] 添加 `property bool _splashScreenShown: false`
  - [x] 添加 `function _showSplashScreen()` 方法
  - [x] 修改 Component.onCompleted 调用启动屏幕
  - [x] 启动屏幕完成后连接至 firstRunPromptManager.nextPrompt()

### 3. 修改 CMakeLists.txt
- [x] 添加 `UI/SplashScreen.qml` 文件属性设置
- [x] 添加 `UI/SplashScreen.qml` 到 QML_FILES 列表

## 📋 验证步骤

运行以下命令验证修改无误：

```bash
# 1. 验证文件存在
ls -la src/UI/SplashScreen.qml
ls -la src/UI/MainWindow.qml
ls -la src/CMakeLists.txt

# 2. 验证语法（需要 QML 语法检查器）
cd /home/tc/qgroundcontrol

# 3. 查看修改的具体内容
git diff src/UI/MainWindow.qml  # 如果使用 git
grep -n "_showSplashScreen" src/UI/MainWindow.qml
grep "SplashScreen.qml" src/CMakeLists.txt
```

## 🔨 构建与运行

```bash
cd /home/tc/qgroundcontrol

# 配置（需要 Qt 6.x 已安装）
just configure

# 编译
just build

# 运行
./build/QGroundControl
```

## 📊 预期效果

1. **应用启动** → 显示 QGC 窗口
2. **启动屏幕** → 3 秒内显示"国防科技大学"界面
3. **动画效果** → 加载条动画运行
4. **自动消失** → 3 秒后屏幕淡出
5. **正常界面** → 进入常规 QGC 主界面

## 🎨 自定义建议

如需修改启动屏幕的以下方面，编辑 `src/UI/SplashScreen.qml`：

| 项目 | 位置 | 示例 |
|-----|-----|-----|
| 显示时间 | Timer.interval | 改为 5000（5秒） |
| 标题文本 | text: qsTr("...") | 改为其他文本 |
| 背景颜色 | Rectangle.color | "#RRGGBB" |
| 字体大小 | font.pixelSize | ScreenTools.defaultFontPixelHeight * 4 |
| 加载条颜色 | color: "#00d4ff" | 其他颜色代码 |

## 🔗 相关文件参考

- SPLASH_SCREEN_CHANGES.md - 详细修改说明
- src/UI/SplashScreen.qml - 启动屏幕实现
- src/UI/MainWindow.qml - 主窗口集成点
- src/CMakeLists.txt - CMake 构建配置

## ✨ 功能特点

✓ 响应式设计（自适应不同屏幕尺寸）
✓ 国际化支持（使用 qsTr 翻译）
✓ 平滑动画过渡
✓ 支持提前关闭
✓ 错误处理（加载失败时自动跳过）
✓ 深度整合（无额外依赖）
