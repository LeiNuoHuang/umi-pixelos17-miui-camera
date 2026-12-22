# Sourced by customize.sh before Magisk labels the mounted files.
split_root="$MODPATH/system/priv-app/MiuiCamera/qigsaw/5.0.0.0"
while read -r expected split version abi library; do
  destination="$split_root/$split/$version/$abi/$library"
  mkdir -p "${destination%/*}" || abort "! Could not create directory for $split/$library"
  unzip -p "$split_root/apk/$split.zip" "lib/$abi/$library" > "$destination" ||
    abort "! Could not extract $split/$library"
  actual=$(sha256sum "$destination") || abort "! Could not verify $split/$library"
  [ "${actual%% *}" = "$expected" ] || abort "! Checksum mismatch for $split/$library"
done < "$MODPATH/split-libraries.sha256"
