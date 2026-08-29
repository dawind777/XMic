# XMic 个人构建误收上游 SayAll 更新

## 复现

- 环境：`/Applications/XMmic.app`，版本 `1.9.8 (131)`，ad-hoc 签名。
- 时间：2026-08-29 20:59 启动，约 21:00 自动检查更新。
- 错误行为：个人修改版收到上游 SayAll `1.9.18 (171)` 更新提示。
- 正常边界：上游正式构建仍应检查 SayAll 更新；XMic 个人构建不应访问、展示或安装上游更新。

## 日志与现场证据

- `defaults read com.hd838a.RemoteMic SUEnableAutomaticChecks` 返回 `1`。
- `SULastCheckTime` 为 `2026-08-29 13:00:16 +0000`。
- 安装包的 `SUFeedURL` 指向 `HD838A/remote-mic-app` 的 `appcast.xml`。
- 现场 App 仍为 `1.9.8 (131)` 且修改时间未变化，因此只能确认已经检查并提示，不能确认安装过上游包。

## 根因

`scripts/build-personal-app.sh` 复制完整 SayAll App 后只替换名称、文案和图标。它保留了上游 `SUFeedURL`、Sparkle 公钥、自动检查设置以及所有更新入口；同时 XMic 为兼容系统权限继续使用 `com.hd838a.RemoteMic` Bundle ID。Sparkle 因而把上游 1.9.18 识别为同一应用的新版本。

## 修复

- 个人构建写入 `XMicPersonalBuild=true`。
- 个人包删除 `SUFeedURL` 和 `SUPublicEDKey`，关闭自动检查和自动安装。
- 运行时检测个人构建标记，不启动 Sparkle、不解析上游 Release、不响应更新检查。
- XMic 的状态栏菜单和关于页隐藏软件更新入口与预发布更新开关。
- 没有个人构建标记的上游 App 保持原更新行为。

## 验证

- `xcrun swift test --disable-sandbox --filter BuildSigningTests`：18 项通过；`SoftwareUpdateAvailability` 覆盖标记缺失、明确关闭和明确开启三种状态，构建脚本测试覆盖 XMic 标记、禁用键以及删除上游 Feed/公钥。
- `xcrun swift test --disable-sandbox --filter SettingsPageRegressionTests`：27 项通过。
- `REMOTE_MIC_SWIFT_BUILD_DISABLE_SANDBOX=1 REMOTE_MIC_BUILD_SCRATCH_PATH="$PWD/.build" REMOTE_MIC_BUILD_CACHE_PATH="$PWD/.build/cache" ./scripts/build-personal-app.sh`：成功生成 ad-hoc `dist/XMic.app`，`codesign --deep --strict` 通过。
- XMic 产物：显示名为 `XMic`，标记为 `true`，两个自动更新键为 `false`，不存在 Feed 和公钥；同次生成的 SayAll 仍保留上游 Feed、公钥和自动检查。
- 完整 `xcrun swift test --disable-sandbox` 在大量核心用例通过后超过 5 分钟无新输出，已中止，不能记为全量通过。
- 原始现场 UI 复验尚未执行：仍需启动 XMic，确认 `SULastCheckTime` 不变化，菜单和关于页没有检查更新入口。

## 验证边界

自动化和本地 ad-hoc 构建不能证明正式 Developer ID、公证或真实 Sparkle 发布链路，也不能替代上述现场 UI 复验。上游正式版更新回归由现有策略测试和同次 SayAll 产物配置核对覆盖；本修复不发布安装包。
