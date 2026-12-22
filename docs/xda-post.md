[MODULE][madrid] Fix under-display fingerprint — CN Xiaomi 18 Pro Max on Global ROM

Download: https://github.com/Babs90000/cnfphal-madrid/releases/latest
Install: Magisk → Modules → Install from storage → reboot → enroll a fingerprint.
Requirements: madrid CN (Goodix guw5228f), Global ROM OS4.0.5.0.XEOMIXM, unlocked bootloader, Magisk.

Symptom: after CN→Global, the Fingerprint entry is gone and CIT (*#*#6484#*#*) shows "unknown FOD sensor type".
Cause: Global ODM HAL (libgf_hal.so + fingerprint.goodix_us2.so, odm 4.0.2.1) SIGSEGVs in goodix::UsHalContext::init() on the CN sensor. Hardware/kernel/trustlet are fine (CheckSensorID success). mfp-daemon is identical CN/Global; only the two libs differ.
Fix: bind-mount the CN (4.0.9.0.XEOCNXM) libs over /odm, relabel them vendor_file (else avc denied read), add sepolicy for vendor_displayfeature_device and vendor_fingerprint_data_file_fpdump.
Result: fingerprint works (enroll, FOD animation, unlock), survives reboot, reversible.
Disclaimer: device-specific, unlocked bootloader required, bundles proprietary CN files, use at your own risk.
Credits: free unlock tool thread; CN→Global write-ups by atabeytug & Killeur_du67.
