#!/system/bin/sh

device=$(getprop ro.product.vendor.device)
case "$device" in ""|unknown|generic|generic_arm64) device=$(getprop ro.product.device) ;; esac
[ "$device" = umi ] || exit 0

# Some camera HALs use this package list when choosing whether to round camera stream sizes.
property=persist.vendor.camera.privapp.list
package=com.android.camera
packages=$(getprop "$property")
case ",$packages," in
  *",$package,"*) exit 0 ;;
esac

# Apply in memory so disabling the module and rebooting restores the ROM value.
resetprop -n "$property" "${packages:+$packages,}$package"
