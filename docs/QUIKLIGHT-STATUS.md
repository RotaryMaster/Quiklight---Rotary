# QuikLight — platform status (21 November 2026)

## Stable baseline

**Bazzite KDE / Linux: v0.3.4.5 — maintainer-confirmed working.** Two physical ROBOBLOQ HID controllers (VID:PID 1A86:FE07), 65 physical LED positions each, bottom 31 active on Strip 2, real-time changes and per-segment **Independent / Mirror / Off** settings. Maintainer-confirmed in their setup, not a universal hardware certification.

**Windows: latest MultiStrip version validated as stable: none confirmed.** Windows is a first-class project target, but dedicated compilation, capture/HID, startup/shutdown and real hardware validation remain to be completed. Do not present Linux v0.3.4.5 as a tested Windows release.

## Previous milestones

- v0.3.4.1: initial physical offsets / QLV3 telemetry. Second controller timeout caused global restart loop.
- v0.3.4.2: bottom profile, 17 reserved + 31 bottom + 17 reserved.
- v0.3.4.3: HID controller isolation. Maintainer confirmed two-strip operation.
- v0.3.4.4: live structural settings without Apply. Maintainer confirmed operation.
- v0.3.4.5: Independent / Mirror / Off per-segment source. Maintainer confirmed this version works on Bazzite KDE.

## Outstanding before publishing a release

- Consolidate complete buildable sources, dependency helper modules and license notices.
- Run clean reproducible Cargo checks/tests and ensure Linux installation package, rollback and autostart have a deterministic source-of-truth.
- Validate every matrix item on Windows and create its platform installer.
- Review USB HID failure cases, session logout/shutdown, duplicate KDE startup entries, and hotplug.
- Sanitize configs, file paths, IDs and logs before public upload.

**Publication note:** documentation on GitHub describes an installed local baseline. A downloadable v0.3.4.5 GitHub Release is **not** claimed.

See [README](../README.md) · [mapping](QUIKLIGHT-MULTISTRIP.md) · [installation](QUIKLIGHT-INSTALL.md).

## Updated maintainer validation (21 November 2026)

The maintainer subsequently confirmed **v0.3.5.0 fully working on their Bazzite KDE hardware**. This supersedes the earlier v0.3.4.5 stable baseline. The v0.3.5.1 REV/alerts/diagnostics work is experimental and not yet tested on the hardware; see [development notes](QUIKLIGHT-V0351-REV-FLASH.md). Windows v0.3.5.x remains unvalidated.


## Maintainer-confirmed v0.3.5.1 operation (21 November 2026)

The maintainer reports **QuikLight v0.3.5.1 is working well on Bazzite KDE** with the new REV/GUI features. This advances the **working Linux installation baseline** to v0.3.5.1. **Exception: intermittent physical white LED flashes remain unresolved** (at least one observed after install); it would be incorrect to claim that the flash issue is fixed or that this build has been tested on Windows.

**KDE Plasma/Wayland and Gamescope Gaming Mode are explicit Linux deployment targets.** The installed `quiklight.service` user unit has existing `10-fast-gamescope.conf` and `20-session-guard.conf` drop-ins. Keep their behavior, boot order, portal capture and session transitions intact when changing the UI/backend. Do not imply Gaming Mode is newly implemented in v0.3.5.1, only that compatibility has been part of the project; test transition behavior again after future changes.

[Feature status and automation planning](QUIKLIGHT-V0352-AUTOMATIONS-SIMRACING.md).


## HID reliability incident — 21 November 2026

The maintainer reports Fita 2 stuck in yellow after a left-edge Reverse UI change; `quiklight.service` stays active, physical USB Fita 2 remains enumerated (`usb-0000:02:00.0-6.1`, `/dev/hidraw6`), but HID initialization times out repeatedly with `ETIMEDOUT (os error 110)` ~every 5 s. `fuser` reports only the QuikLight process using the device; kernel log snapshot shows no USB disconnect/reset evidence. Reverse action causality **not established**. Controlled manual recovery is pending: stop service, power-cycle only the affected controller safely, restart, inspect logs and physical LED output. **Do not promote experimental v0.3.5.2 over an unrecovered controller**. [Issue #2](https://github.com/RotaryMaster/rotaryopersonal/issues/2).

## Session recovery v28 — 23 November 2026

Maintainer reports KDE ↔ Gamescope transition issue resolved using the Claude-provided v28 patch. The five stacked drop-ins are replaced by a single session override; the installed binary is rebuilt from an isolated source copy. See [implementation, limitations and regression requirements](QUIKLIGHT-SESSION-V28.md). Earlier instructions preserving legacy drop-ins apply only to pre-v28 systems. Individual calibration resolved the dark-green/red-bottom color mismatch; white flashes remain a separate unresolved issue. Windows and complete v0.3.5.2 automation/telemetry validation remain pending.

## C03 Stable Linux / Windows Parity W05 — 28 November 2026

**Linux:** user-approved C03 Stable, Rust v0.29.0, Stage02-v0.5.9.4-area-amostragem GUI. Installed binary SHA256: `b26d46bc0b5b11b97777e2817393cc57a2a30bcaf9febbcd52843ba6ad874504`. Includes V28, P01, B02, B04, B05/B05.1, C02.2 and C03. User confirmed reduced dark-scene flicker, no inappropriate red in reproduced scenes, strip 2 stability, natural intermediate colors and smooth transitions. White fine calibration, legitimate red verification, final CPU measurement and full C03 session regression remain open. C03 applies only to device 0 with individual calibration; device 1 unchanged. See [C03 stable details](QUIKLIGHT-C03-STABLE.md).

**Windows:** W01–W05 candidate packages delivered in development conversation, not a validated release. W01 exported full setup and nine prior presets plus current preset; W02 Rust candidate with C02.2/C03, DXGI, QLV3 and independent HID recovery; W03 Stage02 GUI; W04 native management candidate; W05 consolidated PowerShell installer with compilation, tests, explicit two-controller binding, backup and rollback. W06 Windows build and physical validation pending. Existing autostart migration and Virtual Desktop exceptions remain pending. Do not treat Linux-specific compositor fixes as Windows features. No claim of a public downloadable W05 release or of committed complete candidate source is made. Private configuration and personal presets must not be published.

Linux export helper: [source transfer](../tools/quiklight-c03-windows-export.sh). Windows installer delivered separately as QuikLight-C03-W05-Instalador-Windows.zip. Preserve prior Windows startup/shutdown integration until tested.
