# QGC 启动屏幕修改说明

## 修改概述
成功为QGroundControl添加了"国防科技大学"启动屏幕，在应用启动时显示3秒钟，然后进入正常的软件界面。

## 修改文件详情

### 1. 创建新文件：`src/UI/SplashScreen.qml`
- **功能**: QML启动屏幕组件
- **特性**:
  - 显示"国防科技大学"中英文标题
  - 深蓝色渐变背景，专业视觉设计
  - 动画加载条指示加载进度
  - 3秒后自动消失（可配置间隔）
  - 支持点击屏幕提前关闭
  - 平滑淡出动画效果

### 2. 修改文件：`src/UI/MainWindow.qml`
**修改位置**: 顶部 Component.onCompleted 部分

**添加内容**:
- 新增属性 `_splashScreenShown` 用于跟踪启动屏幕状态
- 新增函数 `_showSplashScreen()` 创建和管理启动屏幕
- 修改 Component.onCompleted 调用启动屏幕显示函数
- 启动屏幕完成后自动继续执行 firstRunPromptManager

**工作流程**:
```
App Start
  ↓
MainWindow Created
  ↓
Component.onCompleted
  ↓
_showSplashScreen() 
  ↓
Display SplashScreen (3 seconds or click to dismiss)
  ↓
SplashScreen Fade Out
  ↓
Normal UI Initialization (firstRunPromptManager.nextPrompt())
  ↓
Regular QGC Interface
```

### 3. 修改文件：`src/CMakeLists.txt`
**修改位置**: qt_add_qml_module 配置

**添加内容**:
- 添加 `UI/SplashScreen.qml` 到 QML_FILES
- 设置资源别名确保正确的QML资源路径

## 使用方式

### 运行和测试
1. **配置构建** (假设已安装Qt 6.10.1):
   ```bash
   cd /home/tc/qgroundcontrol
   just configure
   ```

2. **编译项目**:
   ```bash
   just build
   ```

3. **运行应用**:
   ```bash
   ./build/QGroundControl
   ```

### 自定义启动屏幕

#### 修改显示时间
在 `src/UI/SplashScreen.qml` 中修改:
```qml
Timer {
    id: splashTimer
    interval: 3000  // 改为需要的毫秒数，例如 5000 表示5秒
    ...
}
```

#### 修改文本内容
在 `src/UI/SplashScreen.qml` 中修改:
```qml
QGCLabel {
    ...
    text: qsTr("国防科技大学")  // 改为其他文本
    ...
}
```

#### 修改颜色和样式
- 背景色: 修改 `Rectangle` 的 `color` 属性
- 渐变色: 修改 `gradient` 中的 `GradientStop` 色值
- 字体大小: 调整 `font.pixelSize` 的倍数系数

## 依赖项
- Qt 6.x（推荐 6.10.1+）
- Qt Quick Controls 2
- Qt Quick Layouts

## 兼容性
- Linux/X11 ✓
- Windows ✓
- macOS ✓
- Android ✓（虽然显示屏幕可能因屏幕大小需要调整）
- iOS ✓

## 技术细节

### QML资源加载
启动屏幕通过动态QML组件加载:
```qml
Qt.createComponent("qrc:/qml/QGroundControl/UI/SplashScreen.qml")
```

### 信号连接
启动屏幕完成时发送 `splashFinished` 信号，触发正常UI初始化流程。

### 错误处理
如果启动屏幕加载失败，应用会自动跳过启动屏幕继续初始化，确保应用健壮性。

## 验证修改
检查编译输出是否包含:
```
[  x%] Compiling QML Module ...SplashScreen.qml
```

## 后续定制建议
1. **添加Logo**: 在启动屏幕中插入图像
2. **添加进度信息**: 显示加载进度（如"正在初始化通信链接..."）
3. **多语言支持**: 使用 qsTr() 翻译字符串
4. **应用统一化**: 使用应用主题色和字体替代硬编码的颜色
