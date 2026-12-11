### AnyKernel3 Ramdisk Mod Script
## osm0sis @ xda-developers
## LAHAINA (SM8350 5.4 GKI) - Xiaomi 11T Pro (vili)

### AnyKernel setup
# global properties
properties() { '
kernel.string=NEXTGEN Miyume Kernel For Vili (SM8350)
do.devicecheck=0
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=vili
device.name2=lahaina
device.name3=Xiaomi 11T Pro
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
AKHOME="${AKHOME:-$(pwd)}";

# LAHAINA devices are boot image v3 (separate vendor_boot), no init_boot
# partition. Single-variant Image in the zip root.
if [ ! -f "$AKHOME/Image" ]; then
  abort "-> No kernel Image found in this zip! Aborting."
fi

# boot install
dump_boot;
write_boot;
## end boot install
