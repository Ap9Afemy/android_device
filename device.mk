# Device-level product configuration for iFLYTEK ctg3 / RK3588S / Android 12.
LOCAL_PATH := device/iflytek/ctg3

# Values taken verbatim from the stock recovery ramdisk prop.default.
PRODUCT_PROPERTY_OVERRIDES += \
    ro.product.board=rk30sdk \
    ro.board.platform=rk3588 \
    ro.sf.lcd_density=320 \
    ro.minui.default_rotation=ROTATION_NONE \
    ro.product.first_api_level=31

# The stock recovery.fstab is installed by TARGET_RECOVERY_FSTAB in
# BoardConfig.mk. scripts/pack_recovery.py additionally injects it into the
# final ramdisk at system/etc/recovery.fstab and etc/recovery.fstab.

# Keep the prebuilt blobs available in $PRODUCT_OUT for debugging / repacking.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilt/dtb.img:dtb.img \
    $(LOCAL_PATH)/prebuilt/resource.img:resource.img \
    $(LOCAL_PATH)/prebuilt/recovery_dtbo.img:recovery_dtbo.img
