#!/system/bin/sh
# Run as root on HA2Q67G1. Disable the dedicated wakeup package for user 0.
set -eu

PACKAGE=com.oplus.ovoicemanager.wakeup
USER_ID=0

[ "$(id -u)" = 0 ] || { echo 'Root is required.' >&2; exit 1; }
[ "$(am get-current-user)" = "$USER_ID" ] || {
    echo 'Expected Android user 0; no change made.' >&2
    exit 1
}
pm path --user "$USER_ID" "$PACKAGE" >/dev/null
pm disable-user --user "$USER_ID" "$PACKAGE"
am force-stop --user "$USER_ID" "$PACKAGE"

STATE=$(dumpsys package "$PACKAGE" | /data/adb/ksu/bin/busybox awk '/User 0:/ && !found { print; found=1 }')
case "$STATE" in
    *' enabled=3 '*) printf '%s\n' "$STATE" ;;
    *) echo 'Package did not reach disabled-user state.' >&2; exit 1 ;;
esac
