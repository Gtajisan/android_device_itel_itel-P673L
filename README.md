# OrangeFox/TWRP device tree for Itel P673L (p673l)

This repository contains a cleaned-up OrangeFox-ready TWRP 12.1 device tree for the Itel P673L family (codename `p673l`, board string `P673L-OP`, platform `mt6765`).

## What was fixed

- Codename normalization to `p673l` for lunch/product/device matching.
- Product identity cleanup (`brand/model/manufacturer/fingerprint`) to avoid mixed codenames.
- BoardConfig cleanup for dynamic partitions + recovery-as-boot + A/B.
- Recovery ramdisk file installation (`recovery.fstab`, init rc files).
- Fstab cleanup for metadata/data/dynamic logical partitions.
- Added common TWRP 12.1 flags (`TW_INCLUDE_FASTBOOTD`, `TW_USE_DYNAMIC_PARTITIONS`, etc.) and OrangeFox feature flags (`OF_*`, `FOX_*`).

## Correct file layout (reference)

```text
device/itel/p673l/
├── Android.mk
├── AndroidProducts.mk
├── BoardConfig.mk
├── device.mk
├── twrp_p673l.mk
├── vendorsetup.sh
├── recovery.fstab
├── prebuilt/
│   ├── kernel
│   └── dtb.img
└── recovery/root/
    ├── init.recovery.mt6765.rc
    ├── mtk-plpath-utils.rc
    └── snapuserd.rc
```

## Build steps (OrangeFox / TWRP 12.1)

```bash
# In your TWRP source root
source build/envsetup.sh
lunch fox_p673l-trunk_staging-eng

# Build recovery image (recovery-as-boot device)
mka vendorbootimage

# Alternate target used by some trees/manifests
mka recoveryimage

```

Output is typically under:

```text
out/target/product/p673l/vendor_boot.img
```


## Vendor_boot architecture notes

- This tree is configured for boot header v4 and vendor ramdisk based recovery resources.
- Recovery config files (`recovery.fstab`, recovery init rc files) are copied to `$(TARGET_COPY_OUT_VENDOR_RAMDISK)`.
- Primary build target is `vendorbootimage`; use `recoveryimage` only if your local manifest requires it.

## Bring-up checklist (why this matters)

1. **Codename consistency**
   - `TARGET_DEVICE`, `PRODUCT_DEVICE`, `PRODUCT_NAME`, lunch combo names, and `ifeq($(TARGET_DEVICE),...)` in `Android.mk` must align.
   - If these mismatch, `lunch` may succeed but the device-specific makefiles may not load.

2. **BoardConfig correctness**
   - Kernel header version, base/pagesize, cmdline, ramdisk/tag offsets, and dtb path must match stock boot image unpack data.
   - Wrong offsets usually lead to non-booting recovery or immediate reboot back to bootloader.

3. **Dynamic partitions and A/B**
   - For modern MTK Android 12 devices, set `BOARD_USES_RECOVERY_AS_BOOT := true`, enable A/B OTA partition list, and include `TW_INCLUDE_FASTBOOTD := true`.
   - Missing these causes fastbootd/partition flashing and logical partition mounting issues.

4. **fstab quality**
   - `recovery.fstab` controls what TWRP can mount and backup.
   - Wrong block nodes or logical flags break mount/decrypt/backup.

5. **Recovery ramdisk content**
   - `device.mk` must copy your fstab and recovery init rc files into ramdisk paths.
   - If omitted, booted recovery cannot use your custom init/fstab and behaves as if config is missing.

## Common errors

- **Wrong codename in one file**: `lunch` target exists but build system skips device blocks in `Android.mk`.
- **Missing `TW_USE_DYNAMIC_PARTITIONS`**: partitions show but cannot mount correctly in super layout.
- **Bad kernel offsets/pagesize**: image flashes but does not boot.
- **Wrong `TARGET_BOARD_PLATFORM`**: vendor blobs/HAL selections mismatch, causing build/runtime failures.
- **No ramdisk copy rules**: recovery boots with default/missing fstab.

## Notes for final hardware validation

Before release, always verify values extracted from stock `boot.img`/`vbmeta`/`super`:

- kernel cmdline
- header version
- base/pagesize/offsets
- exact partition names and A/B suffix behavior
- FBE mode and decryption flags for `/data`

If your stock dump differs from these defaults, update `BoardConfig.mk` and `recovery.fstab` accordingly.
