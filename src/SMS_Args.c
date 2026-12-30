/*
#     ___  _ _      ___
#    |    | | |    |
# ___|    |   | ___|    PS2DEV Open Source Project.
#----------------------------------------------------------
# Licenced under Academic Free License version 2.0
# Review ps2sdk README & LICENSE files for further details.
#
*/
/* Command-line arguments ( see SMS_Args.h for the list ).
 *
 * Modelled on NHDDL ( src/main.c: parseArgv / parseMode, src/forwarder.c ): options come as
 * "-<arg>=<value>" anywhere in argv, the argv strings are split in place at '=', and a
 * launch that names a target ( NHDDL: -mode + -dvd, here: -file ) skips the UI entirely --
 * NHDDL's "forward boot mode". Here that means: bring up only the device holding the file,
 * play it with the regular player, and leave SMS when the player returns, so the launcher
 * ( e.g. the PSBBN movie channel ) gets control back instead of the SMS browser.
 *
 * Unlike NHDDL, SMS.cfg is still loaded: player settings ( subtitles, audio, colours,
 * display mode ) stay the user's. -video overrides only the display mode, only for this run. */
#include "SMS.h"
#include "SMS_Args.h"
#include "SMS_GUI.h"
#include "SMS_GS.h"
#include "SMS_Config.h"
#include "SMS_FileContext.h"
#include "SMS_SubtitleContext.h"
#include "SMS_Player.h"
#include "SMS_FileDir.h"
#include "SMS_Locale.h"
#include "SMS_IOP.h"
#include "SMS_ioctl.h"
#include "SMS_EE.h"
#include "SMS_SPU.h"
#include "SMS_Timer.h"

#include <kernel.h>
#include <sifrpc.h>
#include <fileio.h>
#include <stdio.h>
#include <string.h>

#ifndef FIO_MT_RDONLY
# define FIO_MT_RDONLY 0x01
#endif  /* FIO_MT_RDONLY */

/* Supported options ( NHDDL naming: OPTION_* ) */
#define OPTION_FILE      "file"
#define OPTION_MODE      "mode"
#define OPTION_PARTITION "partition"
#define OPTION_VMODE     "video"
#define OPTION_EXIT      "exit"

extern SMS_Player s_Player;

typedef struct SMSArgs {

 char*        m_pFile;        /* -file      ( normalized: "pfs:/..." for an APA path ) */
 char*        m_pPartition;   /* -partition ( "hdd0:<name>" )                         */
 char*        m_pExit;        /* -exit                                                */
 unsigned int m_Mode;         /* -mode      ( SMS_ARGS_MODE_* )                       */
 int          m_VideoMode;    /* -video     ( GSVideoMode_*, -1 = not given )         */

} SMSArgs;

/* Every object here is pinned out of .sdata/.sbss -- see SMS_Args.h. */
static SMSArgs s_Args __attribute__(   (  section( ".data" )  )   ) = { NULL, NULL, NULL, 0, -1 };

static char s_Partition[ 64  ] __attribute__(   (  section( ".bss" )  )   );   /* "hdd0:<name>" -- PS2HDDMountInfo.m_Path is 124 bytes */
static char s_File     [ 1024 ] __attribute__(   (  section( ".bss" )  )   );  /* normalized -file */
static int  s_Media __attribute__(   (  section( ".data" )  )   ) = -1;   /* g_CMedia for the device the file was found on */

typedef struct ArgValueMap {
 unsigned int m_Value;
 const char*  m_pName;
} ArgValueMap;

static const ArgValueMap s_ModeMap[] __attribute__(   (  section( ".rodata" )  )   ) = {
 { SMS_ARGS_MODE_USB,    "usb"    },
 { SMS_ARGS_MODE_ATA,    "ata"    },
 { SMS_ARGS_MODE_MX4SIO, "mx4sio" },
 { SMS_ARGS_MODE_ILINK,  "ilink"  },
 { SMS_ARGS_MODE_MMCE,   "mmce"   },
 { SMS_ARGS_MODE_HDD,    "hdd"    },
 { SMS_ARGS_MODE_HDD,    "apa"    },
 { SMS_ARGS_MODE_UDPFS,  "udpfs"  },
 { SMS_ARGS_MODE_MASS,   "mass"   }   /* any BDM device: usb, ata, mx4sio, ilink */
};

static const ArgValueMap s_VModeMap[] __attribute__(   (  section( ".rodata" )  )   ) = {
 { GSVideoMode_Default,        "auto"   },
 { GSVideoMode_NTSC,           "ntsc"   },
 { GSVideoMode_PAL,            "pal"    },
 { GSVideoMode_DTV_720x480P,   "480p"   },
 { GSVideoMode_DTV_640x576P,   "576p"   },
 { GSVideoMode_DTV_1280x720P,  "720p"   },
 { GSVideoMode_DTV_1920x1080I, "1080i"  },
 { GSVideoMode_VESA_60Hz,      "vesa60" },
 { GSVideoMode_VESA_75Hz,      "vesa75" }
};

#define ARG_COUNT( a ) (  sizeof ( a ) / sizeof ( a[ 0 ] )  )

const char* SMS_ArgsFile ( void ) {

 return s_Args.m_pFile;

}  /* end SMS_ArgsFile */

int SMS_ArgsNeedATA ( void ) {

 return s_Args.m_pFile && ( s_Args.m_Mode & SMS_ARGS_MODE_ATA ) && !( s_Args.m_Mode & SMS_ARGS_MODE_HDD );

}  /* end SMS_ArgsNeedATA */

int SMS_ArgsPresent ( int argc, char** argv ) {

 return ( argc > 0 && argv[ 0 ] && argv[ 0 ][ 0 ] == '-' ) ||
        ( argc > 1 && argv[ 1 ] && argv[ 1 ][ 0 ] == '-' );

}  /* end SMS_ArgsPresent */

/* Parses one "-mode=" value; accepts a comma-separated list ( "-mode=usb,ata" ). */
static unsigned int _parse_mode ( const char* apStr ) {

 unsigned int retVal = 0;

 while ( *apStr ) {

  int i, lLen = 0;

  while ( apStr[ lLen ] && apStr[ lLen ] != ',' ) ++lLen;

  for (  i = 0; i < ARG_COUNT( s_ModeMap ); ++i  )
   if (  strlen ( s_ModeMap[ i ].m_pName ) == lLen && !strncmp ( apStr, s_ModeMap[ i ].m_pName, lLen )  ) {
    retVal |= s_ModeMap[ i ].m_Value;
    break;
   }  /* end if */

  apStr += lLen;
  if ( *apStr == ',' ) ++apStr;

 }  /* end while */

 return retVal;

}  /* end _parse_mode */

static int _parse_vmode ( const char* apStr ) {

 int i;

 for (  i = 0; i < ARG_COUNT( s_VModeMap ); ++i  )
  if (  !strcmp ( apStr, s_VModeMap[ i ].m_pName )  ) return s_VModeMap[ i ].m_Value;

 return -1;

}  /* end _parse_vmode */

static void _set_partition ( const char* apName, int aLen ) {

 if ( !strncmp ( apName, "hdd0:", 5 ) ) {
  apName += 5;
  aLen   -= 5;
 } else if ( !strncmp ( apName, "hdd:", 4 ) ) {
  apName += 4;
  aLen   -= 4;
 }  /* end if */

 if (  aLen <= 0 || aLen > ( int )sizeof ( s_Partition ) - 6  ) return;

 strcpy  ( s_Partition, "hdd0:" );
 strncat ( s_Partition, apName, aLen );

 s_Args.m_pPartition = s_Partition;

}  /* end _set_partition */

/* Brings -file to a form fio can open and derives the device mode from its prefix:
 *   file://<path>                    -> <path>
 *   hdd0:<part>:pfs:/<path>          -> pfs:/<path>, partition <part>
 *   hdd0:<part>:/<path>              -> pfs:/<path>, partition <part>
 *   pfs[0]:/<path>                   -> as is, needs -partition
 *   usb[N]: / ata[N]: / mx4sio[N]: / ilink[N]: / mmce[N]: / udpfs:     -> as is */
static void _normalize_file ( const char* apPath ) {

 unsigned int lMode = 0;

 if (  !strncmp ( apPath, "file://", 7 )  ) apPath += 7;

 if (  !strncmp ( apPath, "hdd0:", 5 ) || !strncmp ( apPath, "hdd:", 4 )  ) {

  const char* lpPart = strchr ( apPath, ':' ) + 1;
  const char* lpRest = strchr ( lpPart, ':' );

  if ( !lpRest ) return;   /* "hdd0:<part>" alone -- no file */

  _set_partition ( lpPart, lpRest - lpPart );

  ++lpRest;
  if (  !strncmp ( lpRest, "pfs:", 4 )  ) lpRest += 4;

  if (  strlen ( lpRest ) + 6 > sizeof ( s_File )  ) return;

  strcpy ( s_File, g_pPFS );                 /* "pfs:" */
  if ( *lpRest != '/' ) strcat ( s_File, "/" );
  strcat ( s_File, lpRest );

  lMode = SMS_ARGS_MODE_HDD;

 } else if ( !strncmp ( apPath, "pfs:/__", 7 ) ) {

  const char* lpPart = apPath + 5;
  const char* lpRest = strchr ( lpPart, '/' );

  if ( !lpRest ) return;

  _set_partition ( lpPart, lpRest - lpPart );

  if (  strlen ( lpRest ) + 6 > sizeof ( s_File )  ) return;

  strcpy ( s_File, g_pPFS );                 /* "pfs:" */
  strcat ( s_File, lpRest );

  lMode = SMS_ARGS_MODE_HDD;

 } else {

  if (  strlen ( apPath ) + 1 > sizeof ( s_File )  ) return;

  strcpy ( s_File, apPath );

  if      (  !strncmp ( apPath, "pfs",   3 )  ) lMode = SMS_ARGS_MODE_HDD;
  else if (  !strncmp ( apPath, "usb",    3 )  ) lMode = SMS_ARGS_MODE_USB;
  else if (  !strncmp ( apPath, "ata",    3 )  ) lMode = SMS_ARGS_MODE_ATA;
  else if (  !strncmp ( apPath, "mx4sio", 6 )  ) lMode = SMS_ARGS_MODE_MX4SIO;
  else if (  !strncmp ( apPath, "ilink",  5 )  ) lMode = SMS_ARGS_MODE_ILINK;
  else if (  !strncmp ( apPath, "mass",   4 )  ) lMode = SMS_ARGS_MODE_MASS;   /* the old common name, still served by the driver */
  else if (  !strncmp ( apPath, "mmce",  4 )  ) lMode = SMS_ARGS_MODE_MMCE;
  else if (  !strncmp ( apPath, "udpfs", 5 )  ) lMode = SMS_ARGS_MODE_UDPFS;

 }  /* end else */

 s_Args.m_pFile = s_File;

 if ( lMode == SMS_ARGS_MODE_HDD && s_Args.m_pPartition )
  s_Args.m_Mode |= lMode;                       /* APA path: only the HDD can serve it */
 else if ( !s_Args.m_Mode ) s_Args.m_Mode = lMode;   /* else an explicit -mode wins */

}  /* end _normalize_file */

/* NHDDL parseArgv: walks the whole argv, splits "-<arg>=<value>" in place. */
void SMS_ArgsParse ( int argc, char** argv ) {

 int         i;
 const char* lpFile = NULL;

 for ( i = 0; i < argc; ++i ) {

  char* lpArg = argv[ i ];
  char* lpVal;

  if ( !lpArg || lpArg[ 0 ] != '-' ) continue;

  lpVal = strchr ( lpArg, '=' );

  if ( lpVal ) *lpVal++ = '\x00';

  ++lpArg;

  if ( lpVal && !strcmp ( OPTION_FILE, lpArg ) ) {
   lpFile = lpVal;
  } else if ( lpVal && !strcmp ( OPTION_MODE, lpArg ) ) {
   s_Args.m_Mode |= _parse_mode ( lpVal );
  } else if ( lpVal && !strcmp ( OPTION_PARTITION, lpArg ) ) {
   _set_partition (  lpVal, strlen ( lpVal )  );
  } else if ( lpVal && !strcmp ( OPTION_VMODE, lpArg ) ) {
   s_Args.m_VideoMode = _parse_vmode ( lpVal );
  } else if ( lpVal && !strcmp ( OPTION_EXIT, lpArg ) ) {
   if ( lpVal[ 0 ] ) s_Args.m_pExit = lpVal;
  }  /* end if */

 }  /* end for */

/* After the loop, so "-file" may come before or after "-mode" / "-partition". */
 if ( lpFile && lpFile[ 0 ] ) _normalize_file ( lpFile );

}  /* end SMS_ArgsParse */

int SMS_ArgsApplyVideo ( void ) {

 if (  s_Args.m_VideoMode < 0 || g_Config.m_DisplayMode == s_Args.m_VideoMode  ) return 0;

 g_Config.m_DisplayMode = s_Args.m_VideoMode;

 return 1;

}  /* end SMS_ArgsApplyVideo */

static void _wait ( int aTicks ) {

 while ( aTicks-- > 0 ) {
  int lCnt = 0x01000000;
  while ( lCnt-- ) __asm__ __volatile__( "nop\nnop\nnop\nnop" );
 }  /* end while */

}  /* end _wait */

/* NHDDL probePath: a freshly loaded block driver needs a moment before the file shows up. */
static int _probe_file ( int anAttempts ) {

 int i;

 for ( i = 0; i < anAttempts; ++i ) {

  int lFD = fioOpen ( s_Args.m_pFile, O_RDONLY );

  if ( lFD >= 0 ) {
   fioClose ( lFD );
   return 1;
  }  /* end if */

  if ( i + 1 < anAttempts ) _wait ( 1 );

 }  /* end for */

 return 0;

}  /* end _probe_file */

void SMS_ArgsStartDevice ( void ) {

 unsigned int lMode = s_Args.m_Mode;

 if ( !s_Args.m_pFile ) return;

 if ( lMode & SMS_ARGS_MODE_HDD ) {

  if ( !s_Args.m_pPartition ) {
   GUI_Status ( "-partition is required for a pfs: path" );
  } else if (   ( g_IOPFlags & SMS_IOPF_HDD ) || SMS_IOPStartHDD ( 1 )   ) {   /* an hdd boot already loaded it */

   if ( g_PD >= 0 ) SMS_IOCtl ( g_pPFS, PFS_IOCTL_UMOUNT, NULL );

   g_PD = SMS_HDDMount ( g_pPFS, s_Args.m_pPartition, FIO_MT_RDONLY );

   if (  g_PD >= 0 && _probe_file ( 1 )  ) {
    s_Media = 2;   /* HDD */
    return;
   }  /* end if */

  }  /* end if */

 }  /* end if */

 if ( lMode & SMS_ARGS_MODE_MMCE ) {
  SMS_IOPStartMMCE ( 1 );
  if (  _probe_file ( 3 )  ) { s_Media = 7; return; }
 }  /* end if */

 if ( lMode & SMS_ARGS_MODE_UDPFS ) {
  SMS_IOPStartUDPFS ( 1 );
  if (  _probe_file ( 3 )  ) { s_Media = 8; return; }
 }  /* end if */

/* BDM devices share the massN: namespace, so they are started one by one until the file
 * appears. USB first ( cheapest, and the usual place ), then ATA: it has to spin the drive
 * up and conflicts with an APA mount ( SMS_IOPStartATA refuses then ), then MX4SIO, iLink. */
 if ( lMode & SMS_ARGS_MODE_USB ) {
  SMS_IOPStartUSB ( 1 );
  if (  _probe_file ( 3 )  ) { s_Media = 0; return; }
 }  /* end if */

 if ( lMode & SMS_ARGS_MODE_ATA ) {
  if (  !( g_IOPFlags & SMS_IOPF_ATA )  ) SMS_IOPStartATA ( 1 );   /* not re-entrant */
  if (  _probe_file ( 5 )  ) { s_Media = 0; return; }
 }  /* end if */

 if ( lMode & SMS_ARGS_MODE_MX4SIO ) {
  SMS_IOPStartMX4SIO ( 1 );
  if (  _probe_file ( 3 )  ) { s_Media = 0; return; }
 }  /* end if */

 if ( lMode & SMS_ARGS_MODE_ILINK ) {
  if (  !( g_IOPFlags & SMS_IOPF_ILINK )  ) SMS_IOPStartILINK ( 1 );   /* not re-entrant */
  if (  _probe_file ( 3 )  ) { s_Media = 0; return; }
 }  /* end if */

/* No -mode and another prefix ( host:, cdrom0:, mc0:... ): whatever is up already. g_CMedia
 * ids as in g_pDevName ( SMS_FileDir.c ): 1 = cdrom, 4 = host. */
 if (  !lMode && _probe_file ( 1 )  ) {
  if      (  !strncmp ( s_Args.m_pFile, "host",  4 )  ) s_Media = 4;
  else if (  !strncmp ( s_Args.m_pFile, "cdrom", 5 )  ) s_Media = 1;
  else                                                  s_Media = 0;
 }  /* end if */

}  /* end SMS_ArgsStartDevice */

/* The default "Exit SMS" path of _exit_handler ( SMS_GUIMenuSMS.c ) minus the GUI: the
 * screen belongs to the player at this point. -exit takes the "Exit to -> EXEC" route. */
static void _leave ( void ) {

 SMS_TimerDestroy ();
 SPU_Shutdown     ();

 if ( g_PD >= 0 ) SMS_IOCtl ( g_pPFS, PFS_IOCTL_UMOUNT, NULL );

 if ( s_Args.m_pExit ) {
#ifdef EMBEDDED
  SifExitRpc ();
#endif  /* EMBEDDED */
  SMS_EExec ( s_Args.m_pExit );
 }  /* end if */

#ifndef EMBEDDED
 Exit ( 0 );
#else
 SifExitRpc ();
 __asm__ __volatile__(
  "ori $v1, $zero, 252\n\t"
  "syscall\n\t"
 );
#endif  /* EMBEDDED */

}  /* end _leave */

/* Same lookup as SMS_OpenMediaFile, without the browser's file list: <name>.srt/.sub/.txt
 * next to the movie, if subtitles are enabled in the player settings. */
static FileContext* _open_subtitles ( FileContext* apFileCtx, SubtitleFormat* apFmt ) {

 static const SubtitleFormat sl_Fmt[ 3 ] __attribute__(   (  section( ".rodata" )  )   ) = { SubtitleFormat_SRT, SubtitleFormat_SUB, SubtitleFormat_SUB };

 char  lName[ 1024 ];
 char* lExt[ 3 ] = { g_pSrtStr, g_pSubStr, g_pTxtStr };
 char* lpDot;
 char* lpSlash;
 int   i;

 if (  !( g_Config.m_PlayerFlags & SMS_PF_SUBS )  ) return NULL;
 if (  strlen ( s_Args.m_pFile ) + 5 > sizeof ( lName )  ) return NULL;

 strcpy ( lName, s_Args.m_pFile );

 lpDot   = strrchr ( lName, '.' );
 lpSlash = strrchr ( lName, '/' );

 if (  !lpDot || ( lpSlash && lpDot < lpSlash )  ) {
  lpDot  = lName + strlen ( lName );
  *lpDot = '.';
 }  /* end if */

 ++lpDot;

 for (  i = 0; i < 3; ++i  ) {

  FileContext* lpSubCtx;

  strcpy ( lpDot, lExt[ i ] );

  if (   (  lpSubCtx = apFileCtx -> Open ( lName, apFileCtx -> m_pOpenParam )  )   ) {
   *apFmt = sl_Fmt[ i ];
   return lpSubCtx;
  }  /* end if */

 }  /* end for */

 return NULL;

}  /* end _open_subtitles */

void SMS_ArgsRun ( void ) {

 char           lMsg[ 1100 ];
 FileContext*   lpFileCtx = NULL;
 FileContext*   lpSubCtx  = NULL;
 SubtitleFormat lSubFmt   = SubtitleFormat_SRT;
 SMS_Player*    lpPlayer;

 if ( s_Media >= 0 ) {
  g_CMedia  = s_Media;
  lpFileCtx = STIO_InitFileContext ( s_Args.m_pFile, NULL );
 }  /* end if */

 if ( !lpFileCtx ) {

  snprintf ( lMsg, sizeof ( lMsg ), "%s: %s", STR_ERROR.m_pStr, s_Args.m_pFile );
  GUI_Error ( lMsg );
  _leave ();

 }  /* end if */

 lpSubCtx = _open_subtitles ( lpFileCtx, &lSubFmt );
 lpPlayer = SMS_InitPlayer ( lpFileCtx, lpSubCtx, lSubFmt );

 if ( !lpPlayer ) {

  GUI_Error ( s_Player.m_pErrorMsg -> m_pStr );

 } else {

  lpPlayer -> Play    ( lpPlayer );
  lpPlayer -> Destroy ( lpPlayer );

 }  /* end else */

 _leave ();

}  /* end SMS_ArgsRun */
