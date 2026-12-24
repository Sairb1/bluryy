#!/system/bin/sh
while [ "$(getprop sys.boot_completed)" != "1" ]; do
  sleep 2
done

settings put system system_material_blur_enable 1
settings put system system_material_blur_changed_by_user 1
settings put system system_material_stroke_enable 1

exit 0
