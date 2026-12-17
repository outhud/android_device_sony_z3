#
# Copyright (C) 2019 The LineageOS Project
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

# Dalvik
PRODUCT_PROPERTY_OVERRIDES += \
    dalvik.vm.heapstartsize=16m \
    dalvik.vm.heapgrowthlimit=192m \
    dalvik.vm.heapsize=512m \
    dalvik.vm.heaptargetutilization=0.75 \
    dalvik.vm.heapminfree=2m \
    dalvik.vm.heapmaxfree=8m

# Semc
PRODUCT_PROPERTY_OVERRIDES += \
    ro.semc.version.sw=1282-2729 \
    ro.semc.version.cust=1288-7827 \
    ro.semc.version.cust_revision=R4D \
    ro.semc.product.model=D6603 \
    ro.semc.ms_type_id=PM-0800-BV

# LCD
PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=480

# USB path
PRODUCT_PROPERTY_OVERRIDES += \
    ro.usb.pid_suffix=1BA

# Bluetooth: since Android 13 the Bluetooth app starts only the profiles enabled here
# (without them only GATT and hearing aid ran, so headphones paired but never connected)
PRODUCT_VENDOR_PROPERTIES += \
    bluetooth.profile.a2dp.source.enabled=true \
    bluetooth.profile.asha.central.enabled=true \
    bluetooth.profile.avrcp.target.enabled=true \
    bluetooth.profile.bas.client.enabled=true \
    bluetooth.profile.gatt.enabled=true \
    bluetooth.profile.hfp.ag.enabled=true \
    bluetooth.profile.hid.device.enabled=true \
    bluetooth.profile.hid.host.enabled=true \
    bluetooth.profile.map.server.enabled=true \
    bluetooth.profile.opp.enabled=true \
    bluetooth.profile.pan.nap.enabled=true \
    bluetooth.profile.pan.panu.enabled=true \
    bluetooth.profile.pbap.server.enabled=true

# LineageOS Updater: release feed in the lineage-z3 repository
PRODUCT_SYSTEM_PROPERTIES += \
    lineage.updater.uri=https://raw.githubusercontent.com/outhud/lineage-z3/main/updates/{device}.json
