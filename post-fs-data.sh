#!/system/bin/sh
MODDIR=${0%/*}

resetprop --delete ro.oplus.gaussianlevel

mount -o ro,bind "$MODDIR/my_product/etc/extension/com.oplus.app-features.xml" /my_product/etc/extension/com.oplus.app-features.xml
mount -o ro,bind "$MODDIR/my_product/etc/extension/feature_com.android.systemui.xml" /my_product/etc/extension/feature_com.android.systemui.xml
mount -o ro,bind "$MODDIR/my_stock/etc/config/app_v2.xml" /my_stock/etc/config/app_v2.xml
mount -o ro,bind "$MODDIR/my_stock/etc/config/app_v2.xml" /my_region/etc/config/app_v2.xml

exit 0
