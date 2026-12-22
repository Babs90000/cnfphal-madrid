#!/system/bin/sh
MODDIR=${0%/*}
for TGT in /odm/lib64/libgf_hal.so /odm/lib64/hw/fingerprint.goodix_us2.so; do
  SRC="$MODDIR/replace$TGT"
  [ -f "$SRC" ] || continue
  [ -e "$TGT" ] || continue
  chown 0:0 "$SRC"
  chmod 0644 "$SRC"
  chcon u:object_r:vendor_file:s0 "$SRC" 2>/dev/null
  mount -o bind "$SRC" "$TGT"
  restorecon "$TGT" 2>/dev/null
done
