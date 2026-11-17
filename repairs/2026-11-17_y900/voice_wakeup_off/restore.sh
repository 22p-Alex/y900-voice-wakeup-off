#!/system/bin/sh
# Restore the package's original enabled=0 (default) state for user 0.
set -eu

PACKAGE=com.oplus.ovoicemanager.wakeup
USER_ID=0

[ "$(id -u)" = 0 ] || { echo 'Root is required.' >&2; exit 1; }
[ "$(am get-current-user)" = "$USER_ID" ] || {
    echo 'Expected Android user 0; no change made.' >&2
    exit 1
}
pm path --user "$USER_ID" "$PACKAGE" >/dev/null
pm default-state --user "$USER_ID" "$PACKAGE"

STATE=$(dumpsys package "$PACKAGE" | /data/adb/ksu/bin/busybox awk '/User 0:/ && !found { print; found=1 }')
case "$STATE" in
    *' enabled=0 '*) printf '%s\n' "$STATE" ;;
    *) echo 'Package did not return to default enabled state.' >&2; exit 1 ;;
esac
