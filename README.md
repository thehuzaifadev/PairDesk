<p align="center"><img src="windows/assets/icon.png" width="96" alt="PairDesk blue glass icon"></p>
<h1 align="center">PairDesk</h1>
<p align="center"><strong>HK SOFTWARE · thehuzaifa.dev</strong><br>Cross-platform source · 3.3.5 preview · GPL v3</p>
<p align="center"><a href="https://github.com/thehuzaifadev/PairDesk/releases"><strong>Downloads for every supported platform</strong></a> &nbsp; · &nbsp; <a href="https://github.com/thehuzaifadev/PairDesk/releases/download/v3.3.5-preview/PairDesk-3.3.5-Source.zip"><strong>Corresponding source ZIP</strong></a> &nbsp; · &nbsp; <a href="docs/pairdesk/roman-urdu.md">Roman Urdu guide</a> &nbsp; · &nbsp; <a href="TESTING.md">Test results</a></p>

PairDesk lets you share a screen, use one mouse and keyboard across computers, move files and sync a clipboard between paired devices. You choose which features to turn on for each device.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/pairdesk/about-dark.png">
  <img src="docs/pairdesk/about-light.png" alt="PairDesk for Windows showing the About page, device controls and update settings" width="930">
</picture>

*Windows interface preview with simulated device data.*

## Download and install (Windows preview)

1. On a Windows PC, open [Releases](https://github.com/thehuzaifadev/PairDesk/releases/tag/v3.3.5-preview) and select the **PairDesk 3.3.5** preview. Expand **Assets**.
2. Choose **`PairDesk-Setup-3.3.5-x64.exe`** for an Intel or AMD 64-bit PC. The ZIP and tar.gz files contain source code. If the EXE is missing, the installer has not been published there yet.
3. Check the downloaded file against the [SHA-256 checksum](#verify-the-download). This preview is unsigned. If Windows blocks it or the hash differs, stop and check the release details.
4. Close any running copy of PairDesk or TwinDesk from the system tray. Double-click the EXE. The installer adds Start menu and desktop shortcuts for the current user and launches PairDesk.

The installer uses `%LOCALAPPDATA%\Programs\PairDesk`. To remove it, quit the app and select **PairDesk → Uninstall** in Windows Settings under **Apps**. Personal settings may remain after removal.

## Connect your first device

1. Open PairDesk on the PC and a compatible companion app on your other device. Start on the same trusted network.
2. In **Connection**, choose the other computer under **Found nearby**. You can also use **Connect by address**. For a supported phone, choose **Show QR Code** and scan it with the phone.
3. Compare the codes on both screens. Approve only the device you recognize when the codes match.
4. Try sending one small file under **File Sharing**. Then enable **Clipboard**, **Share screen** or **Receive screen** as needed. Use **Multi-device** to manage additional devices.

## Other platform downloads

Open the [PairDesk 3.3.5 preview release](https://github.com/thehuzaifadev/PairDesk/releases/tag/v3.3.5-preview), expand **Assets** and select a package for your device. The [cross-platform build workflow](https://github.com/thehuzaifadev/PairDesk/actions/workflows/pairdesk-cross-platform.yml) and [Windows ARM64 workflow](https://github.com/thehuzaifadev/PairDesk/actions/workflows/pairdesk-windows-arm64.yml) publish each successful build automatically. If a package is not listed under Assets, check the corresponding workflow rather than downloading an unrelated build. Each package is a preview, not a certified production release.

| Device | Package to choose when listed |
| --- | --- |
| Windows on ARM | `PairDesk-Setup-3.3.5-arm64.exe` (Windows 11 ARM64). |
| Mac (Intel) | `PairDesk-3.3.5-x64.dmg`; open the disk image and drag PairDesk into Applications. |
| Mac (Apple Silicon) | `PairDesk-3.3.5-arm64.dmg` (M-series); same procedure. |
| Linux (x86-64) | PairDesk amd64 .deb for Debian/Ubuntu, or x86_64 AppImage for supported distributions. |
| Linux (ARM64) | PairDesk arm64 .deb or arm64 AppImage. |
| Android phone/tablet | `PairDesk-3.3.5.apk` (Android 10 or newer). |
| Android TV | `PairDesk-TV-3.3.5.apk` (Android TV 7 or newer). |
| iPhone/iPad | `PairDesk-3.3.5-iOS-unsigned.ipa` (iOS 16+); requires valid signing before installation. |

For Debian/Ubuntu, install the downloaded .deb with your package manager. For an AppImage, mark the downloaded file executable and open it; the distribution must supply compatible system libraries and FUSE if required. For Mac, the preview DMG is ad-hoc signed, not notarized by Apple. The Android APKs use a CI-generated preview signing key and are not Play Store releases. They retain the original internal Android package IDs, so they cannot necessarily be installed over TwinDesk or earlier differently signed previews. Never bypass a security warning merely to install PairDesk.

## Availability

| Platform | Support and build status |
| --- | --- |
| Windows x64 | Public standard preview installer. Windows runner installation checks are included; physical-device pairing is not verified. |
| Windows ARM64 | Build and Windows ARM runner verification workflow added. |
| macOS | Intel and Apple Silicon DMG build workflow added; upstream native helper targets macOS 13+. Monterey is not established. |
| Linux | X11/Wayland source and x64/ARM64 AppImage and Debian packaging workflow added. |
| Android and Android TV | Standard phone/tablet APK and separate TV APK build workflow added. Android 8/9 phones need separate porting and testing. |
| iPhone and iPad | Unsigned IPA build workflow added; native signing and real-device checks are outstanding. |
| Web | Browser companion source bundled with the desktop application. |

The upstream desktop version targets Windows 10/11. Windows 7/8/8.1 require a separate port and are not currently supported. The Windows EXE cannot run directly on a Mac. macOS Monterey compatibility remains unverified. The installer does not install the Full KVM service, trust certificates or add network rules automatically. Calls, drivers and some hardware integrations may require additional setup. Some companion links still point to the original project; full Android and special integrations are not part of the standard preview. Source for the cross-platform workflow is available through the release assets as well as on GitHub.

## Troubleshooting

- **The other device is missing.** Confirm both devices are on the same network. Check whether the network isolates clients, then try **Connect by address**.
- **PairDesk does not open.** Check the tray and close any other copy. PairDesk and TwinDesk use the same ports. Include the app version and Windows version in a [bug report](https://github.com/thehuzaifadev/PairDesk/issues).
- **A call popup or player keeps the previous language.** Choose the language first, then reopen the popup or player. See [test results](TESTING.md) for known limitations.

Keep pairing codes, addresses, private logs, account details and phone numbers out of public issues.

## Verify the download

Run this in PowerShell from the folder containing the EXE.

```powershell
Get-FileHash .\PairDesk-Setup-3.3.5-x64.exe -Algorithm SHA256
```

The preview installer distributed with this source has the following digest. A separate rebuild can have a different digest.

```text
fb546bdcad895d5826705fe4de6fae7cbce6ea74f811bfe7a7efabaf79ad7b3b
```

## Build the Windows preview

On Linux with Node.js 24, 7-Zip, NSIS 3, curl and GNU coreutils installed, run these commands from the repository root.

```sh
cd packaging/pairdesk
npm ci --ignore-scripts
bash build.sh
```

The build verifies the upstream installer digest, reuses its Electron runtime, native helpers and vendor components, and packages the PairDesk source and icons into `windows/dist`. The [Windows workflow](.github/workflows/pairdesk-windows.yml) includes a separate Windows installation and startup check. [Upstream documentation](UPSTREAM.md) describes the original platform toolchains.

## Credits and licence

PairDesk is an independent HK SOFTWARE edition of [TwinDesk v3.3.5](https://github.com/InukaAsith/TwinDesk/tree/v3.3.5). Copyright © 2026 inukaasith and contributors. Distributed under [GPL v3](LICENSE) without warranty. Read the [modification notice](PAIRDESK-NOTICE.md) and [third-party notices](THIRD_PARTY_NOTICES).


Optional Apple Shortcuts: pre-signed third-party shortcut files are omitted from this source publication. Their source generator and signing script remain in `web/shortcuts-src/`. See [the notice](web/shortcuts/README.md).
