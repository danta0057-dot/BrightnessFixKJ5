#!/system/bin/sh

ui_print "- Installing Fix Backlight Scale v1.1..."

if [ -f /vendor/bin/hw/android.hardware.lights-service.mediatek ]; then
    ui_print "- Detected MediaTek Lights HAL"
fi

for path in \
    /sys/class/leds/lcd-backlight/max_brightness \
    /sys/class/backlight/panel0-backlight/max_brightness \
    /sys/class/backlight/sprd_backlight/max_brightness
do
    if [ -f "$path" ]; then
        MAX_VAL="$(cat "$path" 2>/dev/null)"
        ui_print "- Detected $path = $MAX_VAL"
        break
    fi
done

set_perm "$MODPATH/post-fs-data.sh" 0 0 0755
ui_print "- Done! Reboot to apply changes."
