# Copyright

[English](COPYRIGHT.en.md)

**SayAll 上游与 XMmic 派生版本**

Copyright (C) 2026 SayAll contributors

本程序是一个 macOS 适配版本，其实现参考了 GPL-3.0-only 项目 [xxb26553663-star/remote-bridge-hub](https://github.com/xxb26553663-star/remote-bridge-hub)，参考提交为 `8a93f321ac71a602300c6cd77f7256fa4b63068e`。

本项目的改动包括：

- 带 Dock 与菜单栏入口的原生 SwiftUI/AppKit macOS 应用；
- CoreBluetooth 连接与状态管理；
- CoreAudio 输出设备选择；
- IOHID 权限、按键读取与 macOS 动作注入；
- macOS 构建、测试、安装和发布流程；
- 从固定 BlackHole 源码构建的 `MiRemoteV2ch.driver` 豆包兼容方案。

本适配作品的软件代码按 `GPL-3.0-only` 发布。完整许可见 [LICENSE.md](LICENSE.md)，第三方来源和归属见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。

## XMmic 派生修改与图标

XMmic 基于上游 `HD838A/remote-mic-app` 修改。上游贡献者对其既有作品的版权保持不变；XMmic 的软件修改继续按 `GPL-3.0-only` 发布。

上游专有 App Icon 已从本派生版本的 `Resources/AppIcon.png` 和 `Resources/AppIcon.icns` 中替换。当前同名文件以及 `Resources/XMmicAppIcon.*` 是为 XMmic 新生成的独立图标，不主张上游品牌授权或官方关系。详情见 [LOGO-LICENSE.md](LOGO-LICENSE.md)。
