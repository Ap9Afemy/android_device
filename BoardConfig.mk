# =============================================================================
# BoardConfig.mk - iFLYTEK ctg3 (T20 Pro / "CTG30 SSD V10", RK3588S, Android 12)
#
# Every boot-image value below was EXTRACTED from the supplied boot.img /
# recovery.img rather than guessed. See ../analysis/DEVICE_INFO.md for proof.
# Screen: 2560x1600 eDP landscape panel (DTB hactive=2560 / vactive=1600).
# =============================================================================

DEVICE_PATH := device/iflytek/ctg3
ALLOW_MISSING_DEPENDENCIES := true   # required for TWRP minimal manifest

# ---------------------------------------------------------------- arch / SoC
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := cortex-a76
TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_SUPPORTS_64_BIT_APPS := true
TARGET_SUPPORTS_32_BIT_APPS := true
TARGET_IS_64_BIT := true
OVERRIDE_TARGET_FLATTEN_APEX := true

TARGET_BOOTLOADER_BOARD_NAME := rk30sdk
TARGET_NO_BOOTLOADER := true
TARGET_BOARD_PLATFORM := rk3588

# ---------------------------------------------------------------- display
# DTB /panel-edp/panel-timing: hactive=0xa00 (2560), vactive=0x640 (1600)
# prop.default: ro.sf.lcd_density=320, ro.minui.default_rotation=ROTATION_NONE
TARGET_SCREEN_WIDTH := 2560
TARGET_SCREEN_HEIGHT := 1600
TARGET_SCREEN_DENSITY := 320
DEVICE_RESOLUTION := 2560x1600        # deprecated but used by Rockchip TWRP fork
TW_THEME := landscape_hdpi            # 1280x800 base theme, scales 2x -> 2560x1600
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
# If colours look wrong on the RK3588 DRM framebuffer, try in this order:
#   TARGET_RECOVERY_PIXEL_FORMAT := ABGR_8888   (used by SU30PRO tree)
#   TARGET_RECOVERY_PIXEL_FORMAT := RGB_565     (Rockchip legacy TWRP)
# If the whole UI is rotated 90/270 degrees, change TW_ROTATION below.
TW_ROTATION := 0

# ---------------------------------------------------------------- boot header
# Android boot image header v2, page size 2048, header_size 1660.
# Physical load addresses from stock header:
#   kernel 0x10008000  ramdisk 0x11000000  second 0x10f00000
#   tags   0x10000100  dtb     0x11f00000
# With BOARD_KERNEL_BASE=0x10000000 those become offsets 0x00008000 /
# 0x01000000 / 0x00f00000 / 0x00000100 / 0x01f00000.
BOARD_BOOTIMG_HEADER_VERSION := 2
BOARD_KERNEL_BASE := 0x10000000
BOARD_KERNEL_OFFSET := 0x00008000
BOARD_RAMDISK_OFFSET := 0x01000000
BOARD_SECOND_OFFSET := 0x00f00000
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_DTB_OFFSET := 0x01f00000
BOARD_KERNEL_PAGESIZE := 2048
BOARD_FLASH_BLOCK_SIZE := 131072      # 2048 * 64

BOARD_KERNEL_CMDLINE := console=ttyFIQ0 firmware_class.path=/vendor/etc/firmware init=/init rootwait ro loop.max_part=7 androidboot.console=ttyFIQ0 androidboot.wificountrycode=CN androidboot.hardware=rk30board androidboot.boot_devices=fe2e0000.mmc,fe180000.pcie androidboot.selinux=permissive

BOARD_KERNEL_IMAGE_NAME := Image       # uncompressed ARM64 kernel Image
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOTIMG_HEADER_VERSION)
BOARD_MKBOOTIMG_ARGS += --kernel_offset $(BOARD_KERNEL_OFFSET)
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)
BOARD_MKBOOTIMG_ARGS += --dtb_offset $(BOARD_DTB_OFFSET)
BOARD_MKBOOTIMG_ARGS += --dtb $(DEVICE_PATH)/prebuilt/dtb.img

# Rockchip-only payloads. AOSP mkbootimg.py accepts these, but some older C
# mkbootimg builds do not. They are deliberately OPTIONAL here because
# scripts/pack_recovery.py ALWAYS restores them in the final image. Uncomment
# only if your mkbootimg accepts --second / --recovery_dtbo (check --help).
# BOARD_MKBOOTIMG_ARGS += --second_offset $(BOARD_SECOND_OFFSET)
# BOARD_MKBOOTIMG_ARGS += --second $(DEVICE_PATH)/prebuilt/resource.img
# BOARD_MKBOOTIMG_ARGS += --recovery_dtbo $(DEVICE_PATH)/prebuilt/recovery_dtbo.img

BOARD_INCLUDE_RECOVERY_DTBO := true
BOARD_PREBUILT_DTBOIMAGE := $(DEVICE_PATH)/prebuilt/recovery_dtbo.img

TARGET_FORCE_PREBUILT_KERNEL := true
ifeq ($(TARGET_FORCE_PREBUILT_KERNEL),true)
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel
TARGET_PREBUILT_DTB := $(DEVICE_PATH)/prebuilt/dtb.img
endif

# ---------------------------------------------------------------- partitions
# Sizes are the exact sizes of the supplied partition dumps.
BOARD_BOOTIMAGE_PARTITION_SIZE := 50331648        # 48 MiB  = boot.img
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 100663296   # 96 MiB  = recovery.img
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_SYSTEMIMAGE_PARTITION_TYPE := ext4
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
TARGET_COPY_OUT_VENDOR := vendor
BOARD_USES_RECOVERY_AS_BOOT := false

# Dynamic ("super") partitions: stock first-stage fstab uses logical mounts.
BOARD_SUPER_PARTITION_SIZE := 9126805504
BOARD_SUPER_PARTITION_GROUPS := iflytek_dynamic_partitions
BOARD_IFLYTEK_DYNAMIC_PARTITIONS_PARTITION_LIST := system vendor odm product system_ext vendor_dlkm odm_dlkm
BOARD_IFLYTEK_DYNAMIC_PARTITIONS_SIZE := 9122611200

# ---------------------------------------------------------------- version
# os_version 0x18000166 -> Android 12.0.0, security patch 2022-06
BOARD_OS_VERSION := 12.0.0
BOARD_OS_PATCH_LEVEL := 2022-06
PLATFORM_SECURITY_PATCH := 2099-12-31   # avoid anti-rollback on a test build
VENDOR_SECURITY_PATCH := 2099-12-31

# ---------------------------------------------------------------- recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
TARGET_RECOVERY_DEVICE_DIRS += $(DEVICE_PATH)
RECOVERY_SDCARD_ON_DATA := true
BOARD_HAS_SDCARD_INTERNAL := true

# ---------------------------------------------------------------- TWRP flags
TW_EXTRA_LANGUAGES := true
TW_DEFAULT_LANGUAGE := zh_CN
TW_SCREEN_BLANK_ON_BOOT := true
TW_NO_SCREEN_TIMEOUT := true
TW_USE_TOOLBOX := true
TW_EXCLUDE_SUPERSU := true
TW_INCLUDE_NTFS_3G := true
TW_INCLUDE_FUSE_EXFAT := true

# /backlight in the DTB: pwm-backlight, default-brightness-level = 200,
# no max-brightness property -> pwm-backlight defaults to 255.
TW_BRIGHTNESS_PATH := "/sys/class/backlight/backlight/brightness"
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 200

# RK3588 uses a DRM/fbdev framebuffer; these help TWRP's minui backend.
TW_INCLUDE_FB_HACKS := true
TW_INPUT_BLACKLIST := "hbtp_vm"
