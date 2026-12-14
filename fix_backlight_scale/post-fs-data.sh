#!/system/bin/sh

# Enable native Transsion/MTK HAL 0..255 -> 0..4095 scaling before vendor.light-default starts
if [ -f /vendor/bin/hw/android.hardware.lights-service.mediatek ]; then
    resetprop ro.vendor.transsion.backlight_hal.optimization 1
    resetprop persist.sys.phh.backlight.scale 0
    resetprop persist.sys.qcom-brightness -1
fi
