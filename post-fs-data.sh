#!/system/bin/sh
MODDIR=${0%/*}

if [ -f "$MODDIR/my_product/etc/extension/com.oplus.app-features.xml" ] && [ -f "/my_product/etc/extension/com.oplus.app-features.xml" ]; then
  mount --bind "$MODDIR/my_product/etc/extension/com.oplus.app-features.xml" /my_product/etc/extension/com.oplus.app-features.xml
fi

if [ -f "$MODDIR/my_stock/etc/config/app_v2.xml" ] && [ -f "/my_stock/etc/config/app_v2.xml" ]; then
  mount --bind "$MODDIR/my_stock/etc/config/app_v2.xml" /my_stock/etc/config/app_v2.xml
fi
