## v1.1
- Initial public release.
- Restores the Goodix guw5228f ultrasonic fingerprint on a CN Xiaomi 18 Pro Max (madrid) converted to the Global ROM.
- Swaps the CN libgf_hal.so + fingerprint.goodix_us2.so over /odm, fixes their SELinux context (vendor_file), adds FOD sepolicy rules. Systemless and reversible.
