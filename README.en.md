# XMmic

XMmic is a personal macOS Bluetooth voice-remote app derived from
[HD838A/remote-mic-app](https://github.com/HD838A/remote-mic-app). It retains the upstream BLE,
ATVV voice, CoreAudio, IOHID, and virtual-audio functionality while introducing a redesigned
macOS settings shell, a personal build workflow, and an independent icon.

> **Unofficial derivative.** This repository is not an official SayAll release and is not affiliated
> with, sponsored by, endorsed by, or supported by the upstream maintainers. Problems caused by this
> modified version should not be attributed to the upstream project.

## Upstream relationship

- Upstream: [HD838A/remote-mic-app](https://github.com/HD838A/remote-mic-app)
- Current upstream baseline: `1d3f28f32a37f84a57693a26c16a59a16770b197`
- Fork changes: Loop-style settings sidebar, Luminare UI dependency, XMmic personal build, and a new remote-control icon
- Compatibility identifiers such as `com.hd838a.RemoteMic`, the `RemoteMic` executable, and
  `MiRemoteV 2ch` remain unchanged to preserve permissions and device compatibility. Their presence
  does not imply an official identity or trademark license.

For official builds, notarized installers, complete documentation, and upstream support, use the upstream repository.

## Download and install

These links are for official upstream releases only; they do not distribute the modified XMmic build:

- Latest stable release (Apple Silicon): [Download the upstream stable release](https://download.sayall.app/mac)
- Latest pre-release (Apple Silicon / Intel): [View upstream releases](https://github.com/HD838A/remote-mic-app/releases)
- Upstream public iPhone beta: [Join with TestFlight](https://testflight.apple.com/join/J8k8fb7v)

XMmic is currently available only as the local source build described below.

## Local build

Open `Package.swift` in Xcode, select the `RemoteMic` scheme and `My Mac`, then run it. To create the personal local build:

```bash
./scripts/build-personal-app.sh
open dist/XMmic.app
```

The output is ad-hoc signed for local testing only. This repository currently provides no Developer ID signed or Apple-notarized binary installer.

## License, copyright, and marks

The software and modifications remain licensed under [`GPL-3.0-only`](LICENSE.md). Preserve upstream copyright, source, third-party attribution, and the license when distributing a modified version.

- Third-party notices: [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)
- Copyright and provenance: [COPYRIGHT.en.md](COPYRIGHT.en.md)
- Icon and upstream-brand notice: [LOGO-LICENSE.en.md](LOGO-LICENSE.en.md)
- The upstream proprietary App Icon is not used by XMmic.
- “SayAll,” “无线麦,” and “Remote Mic” appear only for attribution, compatibility identifiers, and historical references. No upstream trademark license or endorsement is claimed.

The software is provided without warranty as described by GPL-3.0.

## Acknowledgements

- [HD838A/remote-mic-app](https://github.com/HD838A/remote-mic-app)
- [nijez/open-voice-bridge](https://github.com/nijez/open-voice-bridge)
- [ExistentialAudio/BlackHole](https://github.com/ExistentialAudio/BlackHole)
- [MrKai77/Luminare](https://github.com/MrKai77/Luminare)
