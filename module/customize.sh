[ "$BOOTMODE" = true ] || abort "! Install through your root manager after Android has booted."
[ "$ARCH" = arm64 ] || abort "! This module requires arm64."
device=$(/system/bin/getprop ro.product.vendor.device)
case "$device" in ""|unknown|generic|generic_arm64) device=$(/system/bin/getprop ro.product.device) ;; esac
[ "$device" = umi ] || abort "! This module is for Xiaomi Mi 10 (umi)."
ui_print '- MIUI Camera 1.2 for umi. Camera support depends on your ROM and vendor libraries.'

app=/system/priv-app/MiuiCamera/MiuiCamera.apk
installed_camera=$(/system/bin/pm path --user 0 com.android.camera 2>/dev/null)
case "$installed_camera" in
  ""|"package:$app")
    ;;
  *)
    abort "! A different com.android.camera is installed. Remove that copy before installing this module."
    ;;
esac

# Allow upgrading exactly the original test bundle. Refuse unrelated vendor overrides.
vendor_dir="$MODPATH/system/vendor/lib64"
private_dir="$vendor_dir/miuicamera-holybear"
set_perm "$private_dir" 0 0 0755 u:object_r:vendor_file:s0

for library in "$vendor_dir"/*.so "$private_dir"/*.so; do
    relative=${library#"$vendor_dir/"}
    target="/vendor/lib64/$relative"
    if [ -e "$target" ] && ! cmp -s "$library" "$target"; then
        expected=$(awk -v name="$relative" '$2 == name {print $1}' "$MODPATH/test1-vendor.sha256")
        current=$(sha256sum "$target" | cut -d ' ' -f 1)
        [ -n "$expected" ] && [ "$current" = "$expected" ] ||
            abort "! Conflicting vendor library: $target"
    fi
    set_perm "$library" 0 0 0644 u:object_r:same_process_hal_file:s0
    ls -Zd "$library" | grep -q 'u:object_r:same_process_hal_file:s0' ||
        abort "! Could not label vendor library: $relative"
done

# Apply after the camera module's normal device and vendor library checks.

ui_print '- Restoring and verifying offline camera libraries.'
. "$MODPATH/restore-split-libraries.sh" || abort '! Could not restore camera libraries.'
set_perm_recursive "$MODPATH/system/priv-app/MiuiCamera/qigsaw" 0 0 0755 0644 u:object_r:system_file:s0
set_perm "$MODPATH/system/priv-app/MiuiCamera/lib/arm64/libSNPE.so" 0 0 0644 u:object_r:system_file:s0
set_perm "$MODPATH/post-fs-data.sh" 0 0 0755

# Keep the older add-on available for rollback and prevent overlapping mounts.
for modules in modules modules_update; do
  legacy="/data/adb/$modules/umi_camera_feature_libs"
  if [ -f "$legacy/module.prop" ]; then
    touch "$legacy/disable" || abort '! Could not disable the older camera add-on.'
  fi
done

ui_print '- Camera APK, offline features and native libraries installed.'
ui_print '- Reboot to apply the camera module.'

set_perm "$MODPATH/post-mount.sh" 0 0 0755
set_perm "$MODPATH/mount/mmd" 0 0 0755

# APatch reports a top-level system directory as needing a metamodule.
# Keep the self-mounted files in the private payload after setting permissions.
if [ "${APATCH:-}" = true ]; then
    payload="$MODPATH/mount/payload/umi_miuicamera_holybear"
    mkdir -p "$payload" && mv "$MODPATH/system" "$payload/system" ||
        abort '! Could not prepare the APatch camera payload.'
fi
