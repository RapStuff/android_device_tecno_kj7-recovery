#!/system/bin/sh
#
# SPDX-License-Identifier: Apache-2.0
#
# Wait for the DRM atomic modeset to bind CRTC0 to the DSI encoder, then nudge
# lcd-backlight by 1 step and restore it so leds_mtk re-sends SET_LCM_CMDQ.

BL_PATH="/sys/class/leds/lcd-backlight/brightness"
DRM_ENABLED=""

i=0
while [ "$i" -lt 200 ]; do
    for f in /sys/class/drm/card*-DSI-*/enabled; do
        if [ -r "$f" ] && [ "$(cat "$f" 2>/dev/null)" = "enabled" ]; then
            DRM_ENABLED="$f"
            break 2
        fi
    done
    sleep 0.05
    i=$((i + 1))
done

[ -n "$DRM_ENABLED" ] || exit 0
[ -w "$BL_PATH" ] || exit 0

sleep 0.2

cur="$(cat "$BL_PATH" 2>/dev/null)"
case "$cur" in
    ''|*[!0-9]*) exit 0 ;;
esac

if [ "$cur" -gt 0 ]; then
    if [ "$cur" -gt 1 ]; then
        nudge=$((cur - 1))
    else
        nudge=2
    fi
    printf '%s\n' "$nudge" > "$BL_PATH"
    printf '%s\n' "$cur" > "$BL_PATH"
fi

exit 0
