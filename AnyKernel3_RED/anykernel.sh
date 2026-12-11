### AnyKernel3 Ramdisk Mod Script
## osm0sis @ xda-developers
## LAHAINA (SM8350 5.4 GKI) - Xiaomi 11T Pro (vili)

### AnyKernel setup
# global properties
properties() { '
kernel.string=NEXTGEN Miyume Kernel for Xiaomi 11T Pro (vili)
do.devicecheck=1
do.modules=0
do.systemless=1
do.cleanup=1
do.cleanuponabort=0
device.name1=vili
device.name2=Xiaomi 11T Pro
device.name3=lahaina
device.name4=
device.name5=
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; } # end properties

### AnyKernel install
## boot shell variables
block=boot;
is_slot_device=auto;
ramdisk_compression=auto;
patch_vbmeta_flag=auto;
no_magisk_check=1;

# import functions/variables and setup patching - see for reference (DO NOT REMOVE)
. tools/ak3-core.sh;

# boot install - MIUI/HyperOS: replace kernel in boot partition only (safe for vendor_boot & TWRP)
if [ ! -f "$home/Image" ]; then
  abort "-> No kernel Image found in this zip! Aborting."
fi

dump_boot;
write_boot;
## end boot install
