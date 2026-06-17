#!/bin/bash

# Remove Motorola device/vendor/kernel trees
rm -rf device/motorola/tank
rm -rf device/motorola/sm7450-common
rm -rf hardware/motorola

rm -rf vendor/motorola/tank
rm -rf vendor/motorola/sm7450-common

rm -rf kernel/motorola/sm7450
rm -rf kernel/motorola/sm7450-modules
rm -rf kernel/motorola/sm7450-devicetrees

# Remove local manifests
rm -rf .repo/local_manifests/

# Local TimeZone
sudo rm -rf /etc/localtime
sudo ln -s /usr/share/zoneinfo/Asia/Kolkata /etc/localtime

# ROM source repo
repo init --depth=1 -u https://github.com/LineageOS/android.git -b lineage-23.2 --git-lfs
echo "=================="
echo "Repo init success"
echo "=================="

# Clone local_manifests repository
git clone -b lineage-23.2 https://github.com/Nagendra9Kumar/android_local_manifests .repo/local_manifests
echo "============================"
echo "Local manifest clone success"
echo "============================"

# Sync the repositories
/opt/crave/resync.sh
echo "============================"

# Export
export WITH_GMS=false
echo "======= Export Done ======"

# Set up build environment
source build/envsetup.sh
echo "====== Envsetup Done ======="

# Lunch
lunch lineage_tank-trunk_staging-userdebug
echo "============="

# Make clean install
make installclean
echo "============="

# Build ROM
m bacon
echo "============="
