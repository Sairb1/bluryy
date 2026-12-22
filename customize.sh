##########################################################################################
#
# ColorOS17 Bluryy v4.0 - Magisk / KSU / APatch Installer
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

  # Remove LightOS / blur-disable / restriction flags
  for feat in \
    com.android.systemui.gauss_blur_disabled \
    com.android.systemui.pan_view_gauss_blur_disabled \
    com.android.systemui.light_os \
    com.oplus.wallpapers.LIGHT_WEIGHT_OS_FUNC \
    com.android.wallpaper.livepicker.LIGHT_WEIGHT_OS_FUNC \
    com.oplus.aiunit.os_product_type \
    com.oplus.aiunit.light_os_level \
    speechassist.cui.device.light.low \
    os.personalization.wallpaper.live_wallpaper.disable \
    com.oplus.floatassistant.assistive_ball_disable \
    com.oplus.screenrecorder.frame_rate_limit
  do
    sed -i "/\"$feat\"/d" "$DST_AF"
  done

  # Remove existing copies of features we are enabling so there are no duplicates
  for feat in \
    com.oplus.wallpapers.wallpaper_blur \
    com.android.wallpaper.livepicker.intuition_wallpaper \
    os.graphic.gallery.photolistview.timeline_page_multi_view_switch \
    os.graphic.gallery.supertextv2 \
    os.graphic.gallery.photolistview.map_page \
    os.graphic.gallery.supertextv1.convert_doc \
    os.graphic.gallery.supertextv1.ocr \
    os.graphic.gallery.photoeditor.eliminate_pen \
    com.oplus.systemui.panoramic_aod.enable \
    com.oplus.systemui.panoramic_aod_all_day.enable \
    com.oplus.wallpapers.home_page_reflection_effect \
    com.oplus.wallpapers.livephoto_wallpaper \
    com.oplus.wallpapers.livephoto_wallpaper_support_4k \
    com.oplus.wallpapers.livephoto_wallpaper_support_hdr \
    os.graphic.gallery.collage.livephoto \
    com.oplus.ambient.livealert.setting_switch \
    com.oplus.mediaturbo.transcoding \
    com.oplus.aimemory.support_pkb_funs \
    com.oplus.cast.support_game_mode \
    com.oplus.software.support.mini_capsule
  do
    sed -i "/\"$feat\"/d" "$DST_AF"
  done

  # Insert enabled features before </extend_features>
  sed -i 's|</extend_features>|\t<app_feature name="com.oplus.wallpapers.wallpaper_blur" args="int:1"/>\n\t<app_feature name="com.android.wallpaper.livepicker.intuition_wallpaper" args="boolean:true"/>\n\t<app_feature name="os.graphic.gallery.photolistview.timeline_page_multi_view_switch" args="boolean:true"/>\n\t<app_feature name="os.graphic.gallery.supertextv2" args="boolean:true"/>\n\t<app_feature name="os.graphic.gallery.photolistview.map_page" args="boolean:true"/>\n\t<app_feature name="os.graphic.gallery.supertextv1.convert_doc" args="boolean:true"/>\n\t<app_feature name="os.graphic.gallery.supertextv1.ocr" args="boolean:true"/>\n\t<app_feature name="os.graphic.gallery.photoeditor.eliminate_pen" args="boolean:true"/>\n\t<app_feature name="com.oplus.systemui.panoramic_aod.enable" args="boolean:true"/>\n\t<app_feature name="com.oplus.systemui.panoramic_aod_all_day.enable" args="boolean:true"/>\n\t<app_feature name="com.oplus.wallpapers.home_page_reflection_effect" args="boolean:true"/>\n\t<app_feature name="com.oplus.wallpapers.livephoto_wallpaper" args="boolean:true"/>\n\t<app_feature name="com.oplus.wallpapers.livephoto_wallpaper_support_4k" args="boolean:true"/>\n\t<app_feature name="com.oplus.wallpapers.livephoto_wallpaper_support_hdr" args="boolean:true"/>\n\t<app_feature name="os.graphic.gallery.collage.livephoto" args="boolean:true"/>\n\t<app_feature name="com.oplus.ambient.livealert.setting_switch" args="boolean:true"/>\n\t<app_feature name="com.oplus.mediaturbo.transcoding" args="boolean:true"/>\n\t<app_feature name="com.oplus.aimemory.support_pkb_funs" args="boolean:true"/>\n\t<app_feature name="com.oplus.cast.support_game_mode" args="boolean:true"/>\n\t<app_feature name="com.oplus.software.support.mini_capsule" args="boolean:true"/>\n</extend_features>|' "$DST_AF"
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
