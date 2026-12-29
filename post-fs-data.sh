#!/system/bin/sh
MODDIR=${0%/*}
RP=$(command -v resetprop || echo /debug_ramdisk/resetprop)
[ -x "$RP" ] || RP=/data/adb/magisk/resetprop
"$RP" -n ro.vendor.feature.zte_feature_zperf_cube_gpsetting_enabled true
