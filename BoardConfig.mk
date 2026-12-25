#
# Copyright (C) 2018-2025 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from sdm845-common
include device/xiaomi/sdm845-common/BoardConfigCommon.mk

DEVICE_PATH := device/xiaomi/beryllium

# Assert
TARGET_OTA_ASSERT_DEVICE := beryllium

# Audio
AUDIO_FEATURE_ENABLED_FM_POWER_OPT := true

# Camera
TARGET_USES_MIUI_CAMERA := true

# Display
TARGET_SCREEN_DENSITY := 420

# Dolby
# These are board variables and must be set here, not in the product-scope
# dolby.mk where they would be ignored. The C2 store registers the
# IComponentStore/default1 instance, alongside the default one above.
DEVICE_MANIFEST_FILE += \
    $(DEVICE_PATH)/dolby/vendor.dolby.hardware.dms@2.0-service.xml \
    $(DEVICE_PATH)/dolby/vendor.dolby.media.c2.xml
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += \
    $(DEVICE_PATH)/dolby/dolby_framework_matrix.xml
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/dolby/sepolicy/vendor

# Kernel
TARGET_KERNEL_CONFIG += vendor/xiaomi/beryllium.config

# HIDL
DEVICE_MANIFEST_FILE += $(DEVICE_PATH)/manifest.xml

# Partitions
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 67092480

# Properties
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/init/fstab.qcom

# Inherit from the proprietary version
include vendor/xiaomi/beryllium/BoardConfigVendor.mk
