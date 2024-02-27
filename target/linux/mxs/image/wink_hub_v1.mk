UBIFS_OPTS := -m 2048 -e 124KiB -c 4096

KERNEL_LOADADDR:=0x40008000

define Device/Default
  PROFILES := Default
  KERNEL_NAME := zImage
  KERNEL := kernel-bin | uImage none
  IMAGES := sdcard.img.gz
  DEVICE_DTS = $$(SOC)-$(lastword $(subst _, ,$(1)))
endef

define Device/wink_hub_v1
  DEVICE_VENDOR := Wink
  DEVICE_MODEL := Hub v1
  DEVICE_PACKAGES := kmod-usb-chipidea2 kmod-brcmfmac kmod-mmc \
                     cypress-firmware-4334-sdio ubi-utils wpad-basic-mbedtls \
                     brcmfmac-firmware-4334-sdio cypress-nvram-4334-sdio
  DEVICE_DTS := imx28-wink-hub-v1
#  CONFIG_TARGET_PER_DEVICE_ROOTFS := y
#  IMAGE_SIZE := 27392k
  IMAGES := kernel.bin sysupgrade.bin nand.ubi
#  KERNEL_NAME := zImage
#  KERNEL_SIZE := 4096k
  KERNEL_LOADADDR := 0x40008000
  IMAGE/kernel.bin := kernel-bin | append-dtb | uImage none
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  PAGESIZE := 2048
  BLOCKSIZE := 128k
  IMAGE/nand.ubi := append-ubi
  DEVICE_COMPAT_VERSION := 2.0
endef
TARGET_DEVICES += wink_hub_v1

