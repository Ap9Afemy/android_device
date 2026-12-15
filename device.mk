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

# ---------------------------------------------------------------------------
# Belt-and-braces guard for AOSP bug 212486689.
#
# $(INSTALLED_FILES_FILE_ROOT) in build/make/core/Makefile never runs
# "mkdir -p $(TARGET_ROOT_OUT)" on android-12.1, so if nothing is installed
# into the root image the directory is never created and
# build-recoveryimage-target dies with:
#   rsync: link_stat ".../out/target/product/ctg3/root" failed (2)
#
# The aosp_base.mk inheritance added to ctg3.mk / twrp_ctg3.mk / omni_ctg3.mk
# pulls in init.environ.rc, which does install into $(TARGET_ROOT_OUT) and is
# the real fix. This single inert marker file makes the directory exist even
# if the product chain is changed again later. It is a plain data file (not an
# init*.rc), so it bypasses copy-init-script-file-checked and cannot break the
# rc verifier. Deliberately not a dotfile so archive/copy steps never skip it.
PRODUCT_COPY_FILES += $(LOCAL_PATH)/recovery/root/twrp_root_seed:root/twrp_root_seed
