# Alias for OmniROM / older TWRP manifests that expect an omni_<device> target.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)
$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, device/iflytek/ctg3/device.mk)

PRODUCT_DEVICE := ctg3
PRODUCT_NAME := omni_ctg3
PRODUCT_BRAND := iFLYTEK
PRODUCT_MODEL := T20 Pro
PRODUCT_MANUFACTURER := iFLYTEK
