# PairDesk 3.3.5 Windows x64 preview

HK SOFTWARE · thehuzaifa.dev  
24 December 2026

## Release status

This is an unsigned preview. Native Windows installation, launch, uninstall and physical-device tests are still outstanding. An automated Windows check is included in the repository. This report does not claim a successful GitHub Actions run.

## Package

The Windows build uses the official TwinDesk v3.3.5 x64 standard release as the source of the Electron runtime, native helpers and vendor binaries. The input SHA-256 matched the release digest. PairDesk JavaScript, HTML, styles and icons are included with the modified application. All 769 staged files matched the extracted installer byte for byte. The NSIS archive passed its integrity test. The application is a Windows x86-64 PE with seven icon sizes, a PairDesk product name and HK SOFTWARE as the company.

Installer SHA-256  
`fb546bdcad895d5826705fe4de6fae7cbce6ea74f811bfe7a7efabaf79ad7b3b`

## Results

Linux x86-64, Node.js 24, Electron 44.10.1 in headless mode and Chromium with simulated device state. Counts below are test files, including reruns after correcting fixtures. They are not counts of physical devices.

| Check | Result |
| --- | --- |
| Windows and mesh Node suites | All 52 files passed on the final run. One earlier auto-join failure did not recur in three isolated repetitions or the final run. |
| Shared Node suites | 271 of 278 passed without interface simulation, including the corrected Android translation catalog. Three more passed with a loopback-only interface fixture. Four were blocked on this runner. |
| Electron window suites | Five of seven passed. Windows and Mac device pages for computer, Android, TV, iPhone and iPad passed in both modes. The Mac and Windows settings and translation suites and HUD passed. |
| About | Verified the extracted app in Chromium at 930 and 1080 pixels wide, light and dark, ordinary and multi-device. No page errors or horizontal overflow on About. Eight additional DOM checks covered English, Chinese, German and Hebrew startup, the app name and GitHub button actions. |
| Syntax | All 1,209 tracked JavaScript files parsed. |
| Android and iOS | The eight translation catalogs passed for both platforms. Native mobile apps were not compiled or installed. |

The camera fixtures now include the selected device's advertised camera sources. The test harness supplies the web, audio and mesh services used by the renderer and emulates the intended window size on a headless display. No device consent or pairing checks were removed.

## Remaining checks and limitations

- The player and incoming-call popup did not consistently switch from English to Chinese while already open. The upstream renderer tests also failed on this runner. Set the language before opening those windows.
- The environment restricted network-interface enumeration. AirPlay, phone bridge takeover and live sharing passed with a simulated loopback interface. This does not establish LAN discovery on actual hardware.
- Two Full KVM tests and an X11 test require Unix sockets unavailable here. The Mac folder-menu test expects /usr/bin/xxd, absent here.
- No Windows desktop, physical Mac, phone, tablet or TV was available. The new installer omits automatic certificate trust and firewall changes. Check firewall permissions, Windows notifications, camera, audio, USB and device-specific helpers on a test PC before distribution. The standard installer does not install the separate Full KVM service.
- The original platform names can still appear on external companion downloads, native integrations and legal notices. The PairDesk repository and release links require publication to work. No Monterey installation or Mac signing check is covered by this report.
