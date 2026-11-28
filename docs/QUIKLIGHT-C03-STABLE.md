# QuikLight v0.29.0 — C03 Stable (Linux)

Date: 2026-11-28. User accepted this baseline for normal use.

Base: V28 session guard, P01 CPU optimization, B02 capture confirmation, B04 Gamescope protection, B05/B05.1 KDE recovery, C02.2 dark stabilization.

C03 implementation: [pinned installer](https://github.com/RotaryMaster/Quiklight---Rotary/blob/1a9e46f255a2d1d8131b1c9a139ba63249a22338/tools/quiklight-c03-adaptive-white-balance.sh). Device 0 only, individual calibration only; RGB peak <=8 unity gains, >=64 original gains, smoothstep in between. Device 1 unchanged. C02.3 failed a regression test; C02.4 increased visible flicker and was rolled back.

Evidence: C02.2 QLV3 246 frames, red dominant 2255/4182 left, 3543/7626 top, 1945/4182 right, 50/7626 bottom. Unity gain A/B removed undesired red but white became bluish. C03 user confirmed absence of undesired red in same scenes, no flicker on strip 1, strip 2 stable, natural intermediate colors, smooth transitions. White fine calibration and legitimate red validation remain open. No new CPU benchmark or full session transition regression test was reported for C03. Stable designation is user acceptance, not certification of all tests.

Windows: export live TOML including strip and segment tables, retain exact Linux copy privately and remove platform-specific monitor and HID bindings from portable preset. Do not overwrite Windows config automatically; verify importer and hardware mappings. Presets do not implement C02.2/C03 algorithms in an older Windows binary. Port and test those changes separately.
