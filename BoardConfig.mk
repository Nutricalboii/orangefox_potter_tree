DEVICE_PATH := device/motorola/potter

# Platform
TARGET_BOARD_PLATFORM := msm8953
TARGET_BOARD_PLATFORM_GPU := qcom-adreno506

# Architecture (32-bit userspace with 64-bit kernel)
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := cortex-a53
TARGET_SUPPORTS_64_BIT_APPS := false
TARGET_USES_64_BIT_BINDER := true

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := MSM8953
TARGET_NO_BOOTLOADER := true

# Kernel
BOARD_KERNEL_CMDLINE := console=ttyHSL0,115200,n8 androidboot.console=ttyHSL0 androidboot.hardware=qcom user_debug=30 msm_rtb.filter=0x237
BOARD_KERNEL_CMDLINE += ehci-hcd.park=3 androidboot.bootdevice=7824900.sdhci lpm_levels.sleep_disabled=1 vmalloc=350M androidboot.selinux=permissive
BOARD_KERNEL_BASE := 0x80000000
BOARD_KERNEL_PAGESIZE := 2048
BOARD_KERNEL_SEPARATED_DT := true
BOARD_MKBOOTIMG_ARGS := --ramdisk_offset 0x01000000 --tags_offset 0x00000100
TARGET_KERNEL_ARCH := arm64
BOARD_KERNEL_IMAGE_NAME := Image.gz-dtb
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/Image.gz-dtb

# Partition sizes (from fastboot getvar and device specs)
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 16879616
BOARD_BOOTIMAGE_PARTITION_SIZE := 16879616
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 3510353920
BOARD_USERDATAIMAGE_PARTITION_SIZE := 26401026048
BOARD_CACHEIMAGE_PARTITION_SIZE := 260014080
BOARD_FLASH_BLOCK_SIZE := 131072

# Filesystem
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true

# Recovery
BOARD_HAS_NO_SELECT_BUTTON := true
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
TARGET_RECOVERY_DEVICE_DIRS += device/motorola/potter

# Crypto (disabled - libcryptfs_hw not available)
# TARGET_HW_DISK_ENCRYPTION := true

# TW params
TW_THEME := portrait_hdpi
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 128
# TW_INCLUDE_CRYPTO := false
# TW_INCLUDE_CRYPTO_FBE := false
# TW_INCLUDE_FBE_METADATA_ENCRYPT := false
BOARD_SUPPRESS_EMMC_WIPE := true
TW_USE_TOOLBOX := true
TW_INCLUDE_NTFS_3G := true
TW_EXCLUDE_SUPERSU := true
TARGET_USES_MKE2FS := true
TW_Y_OFFSET := 80
TW_H_OFFSET := -80
TW_SCREEN_BLANK_ON_BOOT := true
TW_NO_BATT_PERCENT := false
TW_BACKUP_EXCLUDE_DATA := false
TW_SKIP_ADDITIONAL_DCIM := true
TW_EXCLUDE_DEFAULT_USB_STORAGE := true

# OrangeFox Size Optimizations
FOX_VANILLA_BUILD := 1
OF_DISABLE_MIUI_SPECIFIC_FEATURES := 1
OF_NO_ADDITIONAL_MIUI_DECRYPTION_SUPPORT := 1
TW_EXCLUDE_APEX := true
FOX_EXCLUDE_NANO_EDITOR := 1
FOX_EXCLUDE_ZIP := 1
OF_EXCLUDE_BASH := 1
FOX_BUILD_BASH := 0
OF_EXCLUDE_TUXERA_NTFS := 1
OF_DISABLE_OTA_MENU := 1

# Fix: ensure system/bin/init (init_second_stage.recovery) is in recovery root
# before the ramdisk is packed. Without this the kernel panics with:
# "VFS: unable to mount root fs on unknown-block(0,0)"
BOARD_RECOVERY_IMAGE_PREPARE := \
    mkdir -p $(TARGET_RECOVERY_ROOT_OUT)/system/bin && \
    cp -f $(TARGET_OUT_EXECUTABLES)/init $(TARGET_RECOVERY_ROOT_OUT)/system/bin/init 2>/dev/null || true

