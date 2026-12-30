# OnePlus 13 (PJZ110 / OP5D0DL1 / SM8750, 16 GiB RAM)
# Source data: device dump 2026-12 (ColorOS 17.0.0.103, Android 17, slot _b)
#   uname: 6.6.118-android15-8-g9bc34d5b0c79-abogki537459655-4k
#   boot.img: v4, kernel 37001728 bytes (0x2349a00), ramdisk 0
#   running.dtb checked with scripts/analyze_boot_layout.py: OK
KERNEL_IMAGE ?= dist/pjz110/kernel
KERNEL_BASE_ADDR := 0xA8000000
KERNEL_REGION_SIZE := 0x10000000
MAX_KERNEL_SIZE := 0x04000000

# /proc/iomem: Kernel code 0xA8010000..0xA9D2FFFF, data ..0xAA4BFFFF,
# firmware reserve 0xAFFFE000..0xAFFFFFFF, initrd 0xB6A1D000..0xB7FFEB6C.
# 0xAC000000..0xAFE00000 is free in both runtime DTB and /proc/iomem.
AGE_LOAD_ADDR := 0xAC000000
AGE_STAGE_SIZE := 0x03E00000
AGE_RESIDENT_LIMIT := 0xAD780000
AGE_INNER_LIMIT := 0xAEF80000

# Same pool geometry as the other SM8750 boards in this tree:
# AGE bundle at the front, DTB slot 2 MiB, IPC 12 MiB, persist 512 KiB,
# XOX upload pool 24 MiB, resident arena for the rest.
AGE_DTB_CAPACITY := 0x00200000
AGE_IPC_SIZE := 0x00C00000
AGE_PERSIST_SIZE := 0x00080000
AGE_XOX_POOL_SIZE := 0x01800000
AGE_MODULE_MEMORY_LIMIT := 0x02000000

# 448 MiB of high System RAM: runtime DTB /memory lists 0x8C0000000..0x9FFFFFFFF
# as free RAM; /proc/iomem shows 0x8C0000000..0xBFFFFEFFF as System RAM with
# reservations only from 0xBEB808000 upward. 1 GiB aligned.
AGE_MODULE_HEAP_ADDR := 0x8C0000000
AGE_MODULE_HEAP_SIZE := 0x1C000000
AGE_MODULE_HEAP_MIN_ADDR := 0x800000000
AGE_MODULE_HEAP_MAX_ADDR := 0x900000000

PLATFORM_LAYOUT_ARGS := --runtime-dtb dist/pjz110/running.dtb
