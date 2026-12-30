/*
#     ___  _ _      ___
#    |    | | |    |
# ___|    |   | ___|    PS2DEV Open Source Project.
#----------------------------------------------------------
# Licenced under Academic Free License version 2.0
# Review ps2sdk README & LICENSE files for further details.
#
*/
#ifndef __SMS_Args_H
# define __SMS_Args_H

/* Command-line arguments, NHDDL style: every argv entry of the form "-<arg>=<value>" ( or a
 * bare "-<flag>" ) is an option, everything else is ignored. Lets an external launcher
 * ( PSBBN movie channel, OSDMenu, wLaunchELF, NHDDL-like forwarders ) start SMS on a
 * specific file:
 *
 *   -file=<path>       play this file right away ( no browser ) and exit when it ends
 *   -mode=<dev>        driver(s) to start for the file: usb, ata, mx4sio, ilink, mmce,
 *                      hdd ( APA/PFS ), udpfs. Repeatable, or comma-separated. Optional:
 *                      guessed from the path prefix when omitted
 *   -partition=<name>  APA partition to mount on pfs: for a "pfs:/..." path
 *                      ( "__contents" or "hdd0:__contents" )
 *   -video=<mode>      display mode for this run: auto, ntsc, pal, 480p, 576p, 720p,
 *                      1080i, vesa60, vesa75 ( not saved to SMS.cfg )
 *   -exit=<elf>        ELF to launch when playback ends ( default: Exit(0), i.e. back to
 *                      the boot browser / the HDD OSD that launched SMS )
 *
 * "hdd0:<partition>:pfs:/<path>" ( the OSDMenu / PSBBN spelling ) is accepted for -file and
 * implies -mode=hdd -partition=<partition>.
 */
# define SMS_ARGS_MODE_USB    0x00000001
# define SMS_ARGS_MODE_ATA    0x00000002
# define SMS_ARGS_MODE_MX4SIO 0x00000004
# define SMS_ARGS_MODE_ILINK  0x00000008
# define SMS_ARGS_MODE_MMCE   0x00000010
# define SMS_ARGS_MODE_HDD    0x00000020
# define SMS_ARGS_MODE_UDPFS  0x00000040

# define SMS_ARGS_MODE_MASS   ( SMS_ARGS_MODE_USB | SMS_ARGS_MODE_ATA | SMS_ARGS_MODE_MX4SIO | SMS_ARGS_MODE_ILINK )

/* No extern data on purpose: SMS's small-data ( GP ) window has ~35 bytes left at -G8192, and
 * an extern of <= 8 KB is GP-addressed at every use site whatever section it really lives in.
 * State stays static in SMS_Args.c ( built -G0, see Makefile ) behind accessors. */
# ifdef __cplusplus
extern "C" {
# endif  /* __cplusplus */

/* Returns 1 when argv carries options ( NHDDL check: argv[ 0 ] or argv[ 1 ] starts with '-' ). */
int  SMS_ArgsPresent     ( int, char**   );
/* -file as given ( normalized ), NULL when absent. */
const char* SMS_ArgsFile ( void          );
/* Returns 1 when -file is on the internal disk as a BDM device ( -mode=ata ). */
int  SMS_ArgsNeedATA     ( void          );
void SMS_ArgsParse       ( int, char**   );
/* Called from SMS_IOPInit ahead of the AUTO_* device starts, so the device holding -file
 * gets the ATA bus before a saved autostart can claim it. */
void SMS_ArgsStartDevice ( void          );
/* Applies -video to g_Config; returns 1 if the display mode changed ( GUI needs re-init ). */
int  SMS_ArgsApplyVideo  ( void          );
/* -file given: plays it and leaves SMS. Never returns. */
void SMS_ArgsRun         ( void          );

# ifdef __cplusplus
}
# endif  /* __cplusplus */
#endif  /* __SMS_Args_H */
