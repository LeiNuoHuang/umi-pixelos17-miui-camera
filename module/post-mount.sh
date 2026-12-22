#!/system/bin/sh

case "${APATCH:-}:${KSU:-}" in
    true:*|*:true) ;;
    *) exit 0 ;;
esac

MODDIR=${0%/*}
device=$(getprop ro.product.vendor.device)
case "$device" in ""|unknown|generic|generic_arm64) device=$(getprop ro.product.device) ;; esac
[ "$device" = umi ] || exit 0
for flag in disable remove skip_mount; do
    [ ! -e "$MODDIR/$flag" ] || exit 0
done

system_apk=/system/priv-app/MiuiCamera/MiuiCamera.apk
vendor_lib=/vendor/lib64/miuicamera-holybear/libxmi_high_dynamic_range.so
permissions=/system/etc/permissions/privapp-permissions-miuicamera.xml
module_root="$MODDIR"
if [ "${APATCH:-}" = true ]; then
    module_root="$MODDIR/mount/payload/${MODDIR##*/}"
fi
[ -f "$module_root$system_apk" ] || exit 1

# APatch and KernelSU run this stage after their normal mounts.
if [ -f "$system_apk" ]; then
    if [ -f "$vendor_lib" ] && [ -f "$permissions" ] &&
        cmp -s "$system_apk" "$module_root$system_apk"; then
        log -t UmiCameraMount 'Using the root manager mount'
        exit 0
    fi
    log -p e -t UmiCameraMount 'An existing MIUI Camera mount is incomplete or belongs to another module'
    exit 1
fi

# Limit Magic Mount to this module. Keep its temporary files within the module.
umask 077
runtime="$MODDIR/mount-runtime"
mkdir -p "$runtime/modules" "$runtime/tmp" || exit 1
ln -sfn "$module_root" "$runtime/modules/${MODDIR##*/}" || exit 1

"$MODDIR/mount/mmd" --config /dev/null --module-dir "$runtime/modules" \
    --temp-dir "$runtime/tmp" --mount-source umi_camera --no-umount \
    --log-file "$runtime/mount.log" || {
    log -p e -t UmiCameraMount "Mount failed. See $runtime/mount.log"
    exit 1
}

if [ -f "$system_apk" ] && [ -f "$vendor_lib" ] && [ -f "$permissions" ]; then
    log -t UmiCameraMount 'Mounted the camera APK, vendor libraries and permissions'
else
    log -p e -t UmiCameraMount "Camera mount is incomplete. See $runtime/mount.log"
    exit 1
fi
