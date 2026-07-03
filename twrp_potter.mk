# Release name
PRODUCT_RELEASE_NAME := potter

# Inherit from the common TWRP product configuration
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit device configuration
$(call inherit-product, device/motorola/potter/BoardConfig.mk)

## Device identifier. This must come after all inclusions
PRODUCT_DEVICE := potter
PRODUCT_NAME := twrp_potter
PRODUCT_BRAND := motorola
PRODUCT_MODEL := Moto G5 Plus
PRODUCT_MANUFACTURER := motorola

TW_THEME := portrait_hdpi
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 128
TARGET_RECOVERY_FSTAB := device/motorola/potter/recovery.fstab

PRODUCT_PROPERTY_OVERRIDES += \
    ro.product.model=Moto G5 Plus \
    ro.product.brand=motorola \
    ro.product.device=potter \
    ro.product.name=potter \
    ro.build.product=potter \
    ro.build.fingerprint=motorola/potter/potter:11/RQ3A.211001.001/32:user/release-keys \
    ro.board.platform=msm8953 \
    ro.hardware=qcom \
    ro.bootimage.build.fingerprint=motorola/potter/potter:11/RQ3A.211001.001/32:user/release-keys
