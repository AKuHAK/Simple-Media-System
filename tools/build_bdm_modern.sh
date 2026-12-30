#!/bin/sh
# Builds the storage, pad and memory card drivers of irx/ from one current PS2SDK tree, so that
# they agree on struct block_device and with the EE libraries. bdmfs_fatfs registers a device
# name for each kind of drive: usb0:, ata0:, mx4sio0:, ilink0:.
#
#   sh tools/build_bdm_modern.sh PS2SDK_SOURCE [IMAGE]
#
# Changes to the SDK sources:
#   - FatFs with UTF-8 names (see tools/build_bdmfs_fatfs.sh)
#   - ata_bd bound to the dev9 v1.1 of SMS (see tools/build_ata_bd_dev9v11.sh)
#   - mx4sio_bd with patches/mx4sio_bd-sms.patch, when it applies
# The bdmfs_fatfs.irx it made, for tools/test_bdmfs_fatfs_module.py
UTF8_SHA256=05cc51b0081d58e9b985ced2d3c1c5ba521062e12cdb0bd26fbf4b3230e544b4
set -e
SDK=$(cd "$1" && pwd); IMAGE=${2:-localhost/ps2build:latest}
REPO=$(cd "$(dirname "$0")/.." && pwd); WORK=$(mktemp -d); trap 'rm -rf "$WORK"' EXIT
(cd "$SDK" && git archive HEAD) | (mkdir "$WORK/sdk" && cd "$WORK/sdk" && tar xf -)
cp "$REPO/patches/mx4sio_bd-sms.patch" "$WORK/sdk/" 2>/dev/null || true
F=common/external_deps/fatfs
[ -d "$SDK/$F/source" ] && cp -R "$SDK/$F" "$WORK/sdk/common/external_deps/" ||
	git clone -q --depth 1 -b iop-r0.16 https://github.com/fjtrujy/FatFs.git "$WORK/sdk/$F"
podman run --rm -v "$WORK/sdk":/sdk -v "$REPO/irx":/out -w /sdk "$IMAGE" sh -c '
set -e
apk add --no-cache gcc musl-dev patch > /dev/null
C=common/external_deps/fatfs/source/include/ffconf.h
sed -i -e "s/^#define FF_LFN_UNICODE[[:space:]]*0/#define FF_LFN_UNICODE 2/" \
       -e "s/^#define FF_SFN_BUF[[:space:]]*12/#define FF_SFN_BUF 34/" \
       -e "s/^#define FF_CODE_PAGE[[:space:]]*[0-9]*/#define FF_CODE_PAGE 850/" $C
grep -c -E "^#define (FF_LFN_UNICODE 2|FF_SFN_BUF 34|FF_CODE_PAGE 850)" $C
if [ -f mx4sio_bd-sms.patch ] && patch -p1 --dry-run -s < mx4sio_bd-sms.patch > /dev/null 2>&1; then
	patch -p1 -s < mx4sio_bd-sms.patch; echo "mx4sio_bd: SMS patch applied"
else echo "mx4sio_bd: SMS patch does not apply, stock driver"; fi
export PS2SDKSRC=/sdk
b() { make -C $1 > /tmp/log 2>&1 || { tail -15 /tmp/log; exit 1; }; cp $1/irx/$2.irx /out/; echo "$2 $(wc -c < /out/$2.irx)"; }
b iop/system/iomanx iomanX; mv /out/iomanX.irx /out/iomanx.irx
b iop/fs/filexio fileXio; mv /out/fileXio.irx /out/filexio.irx
b iop/fs/bdm bdm; b iop/fs/bdmfs_fatfs bdmfs_fatfs
b iop/usb/usbd usbd; b iop/usb/usbmass_bd usbmass_bd
b iop/iLink/iLinkman iLinkman; b iop/iLink/IEEE1394_bd IEEE1394_bd
b iop/sio/sio2man sio2man; b iop/sio/mx4sio_bd mx4sio_bd
b iop/memorycard/mcman mcman; b iop/memorycard/mcserv mcserv
sed -i -e "s/DECLARE_IMPORT_TABLE(dev9, 1, [0-9]*)/DECLARE_IMPORT_TABLE(dev9, 1, 1)/" \
       -e "s/DECLARE_IMPORT(12, dev9RegisterPreDmaCb)/DECLARE_IMPORT(11, dev9RegisterPreDmaCb)/" \
       -e "s/DECLARE_IMPORT(13, dev9RegisterPostDmaCb)/DECLARE_IMPORT(12, dev9RegisterPostDmaCb)/" iop/dev9/dev9/include/dev9.h
sed -i "/I_Dev9RegisterPowerOffHandler/d" iop/dev9/atad/src/imports.lst
sed -i "s/Dev9RegisterPowerOffHandler(15, &ata_shutdown_cb);/(void)ata_shutdown_cb;/" iop/dev9/atad/src/ps2atad.c
b iop/dev9/ata_bd ata_bd'
IRX_DIR="$REPO/irx" python3 "$REPO/tools/compress_irx.py" | tail -1
