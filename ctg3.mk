# Product makefile for iFLYTEK ctg3 (T20 Pro / CTG30 SSD V10, RK3588S)
# Primary lunch combo: ctg3-eng
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)
$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, device/iflytek/ctg3/device.mk)

PRODUCT_DEVICE := ctg3
PRODUCT_NAME := ctg3
PRODUCT_BRAND := iFLYTEK
PRODUCT_MODEL := T20 Pro
PRODUCT_MANUFACTURER := iFLYTEK
PRODUCT_GMS_CLIENTID_BASE := android-iflytek
PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="ctg3-user 12 SQ3A.220605.009.B1 release-keys"
BUILD_FINGERPRINT := iFLYTEK/ctg3/ctg3:12/SQ3A.220605.009.B1/root04010019:user/release-keys
