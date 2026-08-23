# Copyright

[简体中文](COPYRIGHT.md)

**SayAll upstream and the XMmic derivative**

Copyright (C) 2026 SayAll contributors

This program is a macOS adaptation whose implementation references the GPL-3.0-only project [xxb26553663-star/remote-bridge-hub](https://github.com/xxb26553663-star/remote-bridge-hub), at reference commit 8a93f321ac71a602300c6cd77f7256fa4b63068e.

This project adds:

- a native SwiftUI/AppKit macOS app with Dock and menu bar entry points;
- CoreBluetooth connection and state management;
- CoreAudio output-device selection;
- IOHID permissions, button reading, and macOS action injection;
- macOS build, test, installer, and release workflows;
- a Doubao-compatible MiRemoteV2ch.driver solution built from pinned BlackHole source.

The software code in this adaptation is released under GPL-3.0-only. See [LICENSE.md](LICENSE.md) for the complete license and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for third-party sources and attribution.

## XMmic derivative changes and icon

XMmic is modified from the upstream `HD838A/remote-mic-app` project. Upstream contributors retain copyright in their existing work; XMmic software modifications remain available under `GPL-3.0-only`.

The proprietary upstream App Icon has been replaced in this derivative's `Resources/AppIcon.png` and `Resources/AppIcon.icns`. Those files and `Resources/XMmicAppIcon.*` now contain an independently generated XMmic icon and do not claim upstream brand authorization or official status. See [LOGO-LICENSE.en.md](LOGO-LICENSE.en.md).
