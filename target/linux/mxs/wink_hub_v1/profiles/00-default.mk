# SPDX-License-Identifier: GPL-2.0-only
#
# Copyright (C) 2016 OpenWrt.org

define Profile/Wink_Hub_v1
	NAME:=Wink Hub v1 subtarget
	PRIORITY:=1
#	PACKAGES:=\
#		kmod-i2c-gpio kmod-gpio-beeper kmod-hwmon-gpiofan \
#		kmod-rtc-pcf8563 kmod-rtc-ds1307 kmod-usb3
endef

define Profile/Wink_Hub_v1/Description
	Default package set for Wink Hub v1
endef

$(eval $(call Profile,Wink_Hub_v1))
