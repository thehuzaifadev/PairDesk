<p align="center"><img src="windows/assets/icon.png" width="96" alt="PairDesk blue glass icon"></p>
<h1 align="center">PairDesk</h1>
<p align="center"><strong>HK SOFTWARE · thehuzaifa.dev</strong><br>Cross-platform source · 3.3.5 preview · GPL v3</p>
<p align="center"><a href="https://github.com/thehuzaifadev/PairDesk/releases"><strong>Download for Windows</strong></a> &nbsp; · &nbsp; <a href="https://github.com/thehuzaifadev/PairDesk/releases/download/v3.3.5-preview/PairDesk-3.3.5-Source.zip"><strong>Corresponding source ZIP</strong></a> &nbsp; · &nbsp; <a href="docs/pairdesk/roman-urdu.md">Roman Urdu guide</a> &nbsp; · &nbsp; <a href="TESTING.md">Test results</a></p>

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

## Availability

| Platform | What is included |
| --- | --- |
| Windows x64 | Standard preview installer and source. Native installation and physical pairing still need verification. |
| macOS | Source code; upstream targets macOS 13+. Intel and Apple Silicon builds, including Monterey, require separate verification. No PairDesk DMG is verified. |
| Linux | Source code for X11 and Wayland. No PairDesk Linux installer is verified. |
| Android and Android TV | Companion source; upstream targets Android 10+. Android 8/9 require separate porting and testing. |
| iPhone and iPad | Companion source for iOS/iPadOS 16+; signing and native tests are outstanding. |
| Web | Browser companion source bundled with the desktop application. |

The upstream desktop version targets Windows 10/11. Windows 7/8/8.1 require a separate port and are not currently supported. The Windows EXE cannot run directly on a Mac. macOS Monterey compatibility remains unverified. The installer does not install the Full KVM service, trust certificates or add network rules automatically. Calls, drivers and some hardware integrations may require additional setup. Some companion links still point to the original project.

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
