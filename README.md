# CN Goodix Fingerprint HAL — Xiaomi 18 Pro Max (madrid) on Global ROM

One-tap Magisk module that restores the under-display fingerprint on a **Chinese
Xiaomi 18 Pro Max (madrid)** converted to the **Global ROM** (OS4.0.5.0.XEOMIXM).
The CN libraries are bundled — no extraction needed.

## Install
1. Magisk → Modules → Install from storage → pick the zip
2. Reboot
3. Settings → Password & security → enroll a fingerprint

**Requirements:** madrid **CN** hardware with the Goodix **guw5228f** sensor, Global ROM, unlocked bootloader, Magisk.

## What it does
The Global ODM fingerprint HAL (`libgf_hal.so` + `fingerprint.goodix_us2.so`, odm 4.0.2.1) SIGSEGVs in `goodix::UsHalContext::init()` on the CN sensor, so `isHardwareDetected` fails and the fingerprint UI disappears. This module bind-mounts the **CN (4.0.9.0.XEOCNXM)** versions of those two libs over `/odm` (systemless), relabels them to `u:object_r:vendor_file:s0` (else SELinux denies read), and adds two sepolicy rules for the FOD display-feature and fpdump nodes. The `mfp-daemon` binary is identical CN/Global, so only the two libs are swapped.

## Revert
Remove the module in Magisk and reboot.

## Disclaimer
Device-specific. Bundles two proprietary files from the official CN ROM. Use at your own risk; not affiliated with Xiaomi or Goodix.
