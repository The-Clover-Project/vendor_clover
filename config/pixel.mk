# Pixel GMS
$(call inherit-product, vendor/pixel/gms/products/gms.mk)

# Pixel Sounds
$(call inherit-product, vendor/pixel/sounds/products/sounds.mk)

# Pixel Launcher
ifneq ($(TARGET_INCLUDE_PIXEL_LAUNCHER),false)
$(call inherit-product, vendor/pixel/launcher/products/launcher.mk)
else
PRODUCT_SOONG_NAMESPACES += \
    vendor/pixel/launcher/common

PRODUCT_COPY_FILES += \
    vendor/pixel/launcher/common/proprietary/product/etc/default-permissions/default-permissions_pixelweather.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/default-permissions/default-permissions_pixelweather.xml

PRODUCT_PACKAGES += \
    Launcher3QuickStep \
    WeatherPixelPrebuilt_10006113

PRODUCT_PACKAGE_OVERLAYS += \
    vendor/clover/overlay/pixel
endif

# Pixel ThemePicker
$(call inherit-product, vendor/pixel/themepicker/products/themepicker.mk)

# Overlays
PRODUCT_PACKAGES += \
    SettingsOverlayPixel
