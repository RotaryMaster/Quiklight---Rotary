# Installation and downloads

**Supported interface languages:** English · Português (Brasil) · Español.

## Current platform versions

| Platform | Current verified state | How to get it |
| --- | --- | --- |
| Bazzite KDE / Linux | v0.3.4.5, installed and confirmed functional by maintainer | Current local patch/build; complete public GitHub release pending |
| Windows | Experimental branches; no v0.3.4.5 MultiStrip release validated | [Windows branches](https://github.com/RotaryMaster/rotaryopersonal/branches); build/release instructions pending hardware verification |

See [project repository](https://github.com/RotaryMaster/rotaryopersonal), [branches](https://github.com/RotaryMaster/rotaryopersonal/branches) and [releases](https://github.com/RotaryMaster/rotaryopersonal/releases). Do not download the old v25 installer expecting it to contain v0.3.4.5.

## Bazzite KDE — protect existing working installation

The v0.3.4.5 user install uses:

- Rust backend: `~/.local/bin/quiklight`
- Qt interface: `~/.local/share/quiklight-gui-qt/quiklight_gui.py`
- PySide6 Python: `~/.local/share/quiklight-gui-qt/venv-py315/bin/python`
- Config: `~/.local/share/quiklight-rust/config.toml`
- LED daemon: `~/.config/systemd/user/quiklight.service`
- KDE tray startup: `~/.config/autostart/quiklight-gui.desktop`

After confirming v0.3.4.5 is **already installed and working**, the startup consolidation helper can audit and standardize the **user-scoped** entry points without rewriting the executable or live config. Run in the directory with `consolidar_estavel.py` and the original v0.3.4.5 ZIP:

```bash
python3 consolidar_estavel.py --audit
python3 consolidar_estavel.py --activate
systemctl --user is-active quiklight.service
systemctl --user is-enabled quiklight.service
```

The audit checks GUI source integrity, optional compiled backend identity, segment layout and existing service startup path; it refuses unknown duplicate startup entries rather than deleting them. Activation creates a rollback snapshot, enables the **existing user service**, configures a single KDE GUI autostart, and opens the GUI if needed. Does **not** modify the immutable OS base. Follow the rollback command printed by the helper if needed.

For a fresh installation, **do not use this helper as an installer**. The complete reproducible v0.3.4.5 source distribution and accompanying Qt helper modules must first be published, then verified with `cargo check --locked`, `cargo test --locked`, `cargo build --release --locked`, and installed after reviewing service/startup configs.

## Windows

Windows is in scope. Windows capture implementation and GUI paths exist, and older Windows branches are available. However, **no Windows MultiStrip v0.3.4.5 stable package or one-click installer is confirmed**. Required before Windows release: build with Rust toolchain, provision Qt/PySide6, test monitor switching/capture, USB HID interface selection, controller fault isolation, real-time LED updates, autorun and shutdown, and backup/rollback on actual hardware.

## Security and licensing

Do not upload private `config.toml`, system journals, unique USB IDs, usernames, access keys or vendor firmware artifacts. Preserve upstream attributions and licenses. Review any executable before redistribution.

## C03 Stable Linux / Windows Parity W05 — 28 November 2026

**Linux:** user-approved C03 Stable, Rust v0.29.0, Stage02-v0.5.9.4-area-amostragem GUI. Installed binary SHA256: `b26d46bc0b5b11b97777e2817393cc57a2a30bcaf9febbcd52843ba6ad874504`. Includes V28, P01, B02, B04, B05/B05.1, C02.2 and C03. User confirmed reduced dark-scene flicker, no inappropriate red in reproduced scenes, strip 2 stability, natural intermediate colors and smooth transitions. White fine calibration, legitimate red verification, final CPU measurement and full C03 session regression remain open. C03 applies only to device 0 with individual calibration; device 1 unchanged. See [C03 stable details](QUIKLIGHT-C03-STABLE.md).

**Windows:** W01–W05 candidate packages delivered in development conversation, not a validated release. W01 exported full setup and nine prior presets plus current preset; W02 Rust candidate with C02.2/C03, DXGI, QLV3 and independent HID recovery; W03 Stage02 GUI; W04 native management candidate; W05 consolidated PowerShell installer with compilation, tests, explicit two-controller binding, backup and rollback. W06 Windows build and physical validation pending. Existing autostart migration and Virtual Desktop exceptions remain pending. Do not treat Linux-specific compositor fixes as Windows features. No claim of a public downloadable W05 release or of committed complete candidate source is made. Private configuration and personal presets must not be published.

Linux export helper: [source transfer](../tools/quiklight-c03-windows-export.sh). Windows installer delivered separately as QuikLight-C03-W05-Instalador-Windows.zip. Preserve prior Windows startup/shutdown integration until tested.
