##########################################################################################
#
# ColorOS17 Bluryy v4.1 - Magisk / KSU / APatch Installer
#
##########################################################################################

PARTITIONS="/system_ext"
REPLACE=""

set_permissions() {
  set_perm_recursive "$MODPATH/system_ext/priv-app/BlurService" 0 0 0755 0644
}

##########################################################################################
# MMT Extended Logic
##########################################################################################

SKIPUNZIP=1
unzip -qjo "$ZIPFILE" 'common/functions.sh' -d $TMPDIR >&2
. $TMPDIR/functions.sh

ui_print "- Patching ColorOS 17 app-features..."
SRC_AF="/my_product/etc/extension/com.oplus.app-features.xml"
DST_AF="$MODPATH/my_product/etc/extension/com.oplus.app-features.xml"
if [ -f "$SRC_AF" ]; then
  mkdir -p "$MODPATH/my_product/etc/extension"
  cp -f "$SRC_AF" "$DST_AF"

  # Remove QS/SystemUI blur-disable & wallpaper light restrictions
  for feat in \
    com.android.systemui.light_os \
    com.android.systemui.apply_light_os_qs_tile \
    com.android.systemui.pan_view_gauss_blur_disabled \
    com.android.systemui.gauss_blur_disabled \
    com.oplus.wallpapers.LIGHT_WEIGHT_OS_FUNC \
    com.android.wallpaper.livepicker.LIGHT_WEIGHT_OS_FUNC \
    os.personalization.wallpaper.live_wallpaper.disable
  do
    sed -i "/\"$feat\"/d" "$DST_AF"
  done

  # Remove existing copies of wallpaper features so there are no duplicates
  for feat in \
    com.oplus.wallpapers.wallpaper_blur \
    com.android.wallpaper.livepicker.intuition_wallpaper \
    com.oplus.wallpapers.home_page_reflection_effect \
    com.oplus.wallpapers.livephoto_wallpaper \
    com.oplus.wallpapers.livephoto_wallpaper_support_4k \
    com.oplus.wallpapers.livephoto_wallpaper_support_hdr \
    com.oplus.wallpapers.fusionlight
  do
    sed -i "/\"$feat\"/d" "$DST_AF"
  done

  # Insert enabled wallpaper & fusionlight features before </extend_features>
  sed -i 's|</extend_features>|\t<app_feature name="com.oplus.wallpapers.wallpaper_blur" args="int:1"/>\n\t<app_feature name="com.android.wallpaper.livepicker.intuition_wallpaper" args="boolean:true"/>\n\t<app_feature name="com.oplus.wallpapers.home_page_reflection_effect" args="boolean:true"/>\n\t<app_feature name="com.oplus.wallpapers.livephoto_wallpaper" args="boolean:true"/>\n\t<app_feature name="com.oplus.wallpapers.livephoto_wallpaper_support_4k" args="boolean:true"/>\n\t<app_feature name="com.oplus.wallpapers.livephoto_wallpaper_support_hdr" args="boolean:true"/>\n\t<app_feature name="com.oplus.wallpapers.fusionlight" args="boolean:true"/>\n</extend_features>|' "$DST_AF"
fi

ui_print "- Checking app_v2.xml for com.oplus.blur..."
SRC_APPV2="/my_stock/etc/config/app_v2.xml"
DST_APPV2="$MODPATH/my_stock/etc/config/app_v2.xml"
if [ -f "$SRC_APPV2" ]; then
  mkdir -p "$MODPATH/my_stock/etc/config"
  cp -f "$SRC_APPV2" "$DST_APPV2"
  sed -i 's|<disable pkg="com.oplus.blur"[^>]*/>|<enable pkg="com.oplus.blur" priority="10"/>|g' "$DST_APPV2"
fi

ui_print "- BlurService.apk included in /system_ext/priv-app/BlurService"
