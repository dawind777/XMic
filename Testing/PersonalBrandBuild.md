# 个人品牌构建测试手册

## 适用范围

- 分支：当前工作分支
- 构建入口：`scripts/build-personal-app.sh`
- 默认产物：`dist/XMic.app`
- 该产物仅用于本机测试，使用 ad-hoc 签名，不作为发布安装包。

## 测试前准备

1. 使用 Apple Silicon Mac 和仓库要求的 Xcode/Swift 工具链。
2. 保留现有蓝牙遥控器、音频设备与系统权限配置。
3. 完全退出其他使用 `com.hd838a.RemoteMic` Bundle ID 的构建。

## 构建与界面检查

1. 运行 `./scripts/build-personal-app.sh`。
   - 预期：生成 `dist/XMic.app`，签名严格校验通过。
   - 失败：构建、资源替换或签名任一命令非零退出。
2. 打开 `dist/XMic.app`。
   - 预期：Finder、菜单栏提示、窗口标题和侧边栏显示 `XMic`。
   - 失败：仍显示 SayAll、无线麦或 Remote Mic 作为新品牌名称。
3. 检查 Dock、Finder 和“关于”页图标。
   - 预期：显示深色蓝青科技感遥控器图标，小尺寸轮廓清楚。
   - 失败：显示旧图标、图标为空、边缘明显破损或不可辨认。

## 稳定功能回归

1. 在连接页确认蓝牙发现和重连入口可见。
2. 在按键映射页确认原有映射仍存在。
3. 检查音频输出与兼容麦克风状态。
4. 检查输入监控、辅助功能和蓝牙权限状态。
5. 在 `800 × 650` 窗口逐项打开全部侧边栏入口，确认可滚动且主要控件未裁切。

## 软件更新隔离

1. 检查 `XMic.app/Contents/Info.plist`。
   - 预期：`XMicPersonalBuild` 为 `true`，`SUEnableAutomaticChecks` 和 `SUAutomaticallyUpdate` 为 `false`。
   - 预期：不存在 `SUFeedURL` 和 `SUPublicEDKey`。
   - 失败：仍包含上游 SayAll Feed、公钥或允许自动更新。
2. 启动 XMic，打开状态栏菜单和“关于”页。
   - 预期：没有“检查更新”、更新到新版本、重新检查或预发布更新开关。
   - 失败：存在任何可连接上游更新服务的入口。
3. 记录启动前后的 `SULastCheckTime`，保持 App 运行至少 2 分钟。
   - 预期：时间不因 XMic 启动而变化，网络日志中没有访问上游 appcast 或 Release API。
   - 失败：XMic 自动检查或展示 SayAll 更新。

## 日志与验证边界

- 日志通过 App 菜单中的日志目录入口收集。
- 自动化构建和签名检查不能替代真实遥控器、ATVV 语音、CoreAudio 路由、IOHID 权限及虚拟麦克风真机验收。
- ad-hoc 签名可能不会继承正式 Developer ID 构建的 TCC 权限；权限表现必须按本机构建单独记录。
