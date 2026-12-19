#
# Copyright (C) 2013-2016 The CyanogenMod Project
#           (C) 2017-2019 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# inherit from the shinano-common
include device/sony/shinano-common/BoardConfigCommon.mk

# SELinux enforcing on the Z3 (policy complete for this device); the common cmdline boots permissive
BOARD_KERNEL_CMDLINE := $(filter-out androidboot.selinux=permissive,$(BOARD_KERNEL_CMDLINE))

DEVICE_PATH := device/sony/z3

# Assert
TARGET_OTA_ASSERT_DEVICE := z3,leo,D6603,D6653

# Kernel properties
TARGET_KERNEL_CONFIG := lineageos_shinano_leo_defconfig

# Keep the early /dev nodes used by init_sony when loading FOTAKernel.
# Repacking BOOT/RAMDISK for the OTA omits them on devices without init_boot.
BOARD_COPY_BOOT_IMAGE_TO_TARGET_FILES := true

# Partition information
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 2671771648
BOARD_USERDATAIMAGE_PARTITION_SIZE := 12656294912

# Power
TARGET_TAP_TO_WAKE_NODE := "/sys/devices/virtual/input/clearpad/wakeup_gesture"
# The QTI power HAL reads the node from a Soong config variable; TARGET_TAP_TO_WAKE_NODE alone
# no longer reaches it, so double-tap-to-wake did nothing
$(call soong_config_set,qtipower,tap_to_wake_node,/sys/devices/virtual/input/clearpad/wakeup_gesture)

# SELinux
BOARD_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy
# Legacy gralloc, OMX, audio and app clients use ION on 3.4.
include device/lineage/sepolicy/libion/sepolicy.mk

# Drop Qualcomm engineering tests and enforce the platform assertions on leo.
BOARD_VENDOR_SEPOLICY_DIRS := $(filter-out device/qcom/sepolicy-legacy/test,$(BOARD_VENDOR_SEPOLICY_DIRS))
BOARD_SEPOLICY_M4DEFS += z3_policy=true
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy_system_ext/public
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy_system_ext/private
SELINUX_IGNORE_NEVERALLOWS := false

# Inherit from proprietary files
include vendor/sony/z3/BoardConfigVendor.mk
BOARD_KERNEL_SEPARATED_DTB := false
