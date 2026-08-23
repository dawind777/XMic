# XMmic

XMmic 是一个供个人使用的 macOS 蓝牙语音遥控器应用。它基于开源项目
[HD838A/remote-mic-app](https://github.com/HD838A/remote-mic-app) 修改，保留原项目的
BLE、ATVV 语音、CoreAudio、IOHID 和虚拟音频设备能力，并重新设计了 macOS 界面、
应用名称和图标。

> **非官方派生版本**
>
> 本仓库不是 SayAll／无线麦官方发行版，与原项目作者、维护者或其品牌没有隶属、
> 合作、赞助、认可或背书关系。问题与修改版行为请在本仓库处理，不应归因于上游项目。

## 与上游的关系

- 上游项目：[HD838A/remote-mic-app](https://github.com/HD838A/remote-mic-app)
- 当前派生基线：上游 `main` 提交 `1d3f28f32a37f84a57693a26c16a59a16770b197`
- 本版本新增：Loop 风格设置侧边栏、Luminare UI 依赖、XMmic 个人构建流程，以及新的科技感遥控器图标
- 保留兼容边界：`com.hd838a.RemoteMic` Bundle ID、`RemoteMic` 可执行文件名、
  `MiRemoteV 2ch` 设备名和既有协议标识暂未修改，目的是避免破坏系统权限、音频和设备兼容性；
  这些历史标识不代表官方身份或品牌授权

如需官方版本、正式签名安装包、完整使用文档或上游支持，请访问原项目仓库。

## 下载与安装

以下链接仅指向上游官方版本，不是 XMmic 修改版：

- 最新正式版（Apple Silicon）：[下载上游正式版](https://download.sayall.app/mac)
- 最新预览版（Apple Silicon / Intel）：[查看上游 Releases](https://github.com/HD838A/remote-mic-app/releases)
- iPhone 上游公开测试版：[通过 TestFlight 加入](https://testflight.apple.com/join/J8k8fb7v)

XMmic 当前仅提供下文所述的源码本地构建方式。

## 当前状态

- 平台：Apple Silicon Mac
- 开发环境：Xcode 26.6、Swift 6.3.3
- 本地验证：Swift 全量测试、App 签名结构、浅色／深色界面及 `800 × 650` 布局检查
- 发行状态：个人测试版；本仓库目前不提供 Developer ID 签名或 Apple 公证的二进制安装包

## 本地构建

打开仓库中的 `Package.swift`，在 Xcode 中选择 `RemoteMic` Scheme 和 `My Mac`，然后运行。

生成 XMmic 个人测试 App：

```bash
./scripts/build-personal-app.sh
open dist/XMmic.app
```

产物使用 ad-hoc 本地签名，只适合当前 Mac 开发测试。不要把它描述成经过 Apple 公证的正式安装包。

语音输入需要 `MiRemoteV 2ch`、BlackHole 2ch 或其他兼容回环音频设备。安装 HAL 驱动会请求管理员权限并短暂重启 CoreAudio；请先阅读上游技术文档和本仓库测试手册。

## 主要目录

- `Sources/RemoteMic/`：SwiftUI/AppKit 界面及 macOS 应用逻辑
- `Sources/RemoteMicCore/`：ATVV 与核心数据处理
- `packaging/doubao-driver/`：`MiRemoteV 2ch` 安装和卸载资源
- `scripts/`：构建、验证与个人品牌构建脚本
- `Tests/RemoteMicTests/`：Swift 自动化测试
- `Testing/`：真实环境测试手册

## 许可、版权与品牌

本仓库的软件代码和修改内容继续按上游要求使用
[`GPL-3.0-only`](LICENSE.md) 发布。分发修改版本时必须同时提供相应源码和许可证，并保留原作者、
第三方项目及修改历史的归属信息。

- 上游及既有贡献者的版权继续归各自权利人所有
- 第三方依赖和来源见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)
- 完整来源说明见 [COPYRIGHT.md](COPYRIGHT.md)
- 原项目专有 App Icon 不用于 XMmic；本 Fork 使用独立生成的新图标，见
  [LOGO-LICENSE.md](LOGO-LICENSE.md)
- “SayAll”“无线麦”“Remote Mic”及相关名称仅在来源说明、兼容标识和历史引用中出现，
  不表示商标许可或官方关系

本软件不提供任何明示或默示担保，完整免责条款以 GPL-3.0 为准。

## 致谢

感谢以下项目及其贡献者：

- [HD838A/remote-mic-app](https://github.com/HD838A/remote-mic-app)
- [nijez/open-voice-bridge](https://github.com/nijez/open-voice-bridge)
- [ExistentialAudio/BlackHole](https://github.com/ExistentialAudio/BlackHole)
- [MrKai77/Luminare](https://github.com/MrKai77/Luminare)
