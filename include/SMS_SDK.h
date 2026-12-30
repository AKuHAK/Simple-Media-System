/* Included before every source file ( Makefile, -include ): what SMS expects of the PS2SDK, which its
 * current version ( newlib, n32 ABI ) spells in another way. */
#ifndef __SMS_SDK_H
#define __SMS_SDK_H

/* SMS uses fio / fileXio directly, with the flags of the IOP. */
#define NEWLIB_PORT_AWARE

#ifndef __ASSEMBLER__
#include <tamtypes.h>
#include <fcntl.h>
#include <io_common.h>
#include <iox_stat.h>
#include <fileio.h>
#include <malloc.h>
#include <errno.h>
#include <sjis.h>
#include <unistd.h>
#include <string.h>
#include <strings.h>
#include <ctype.h>
#include <stdlib.h>
#include <stdio.h>

/* the macros of newlib use _U, a macro of SMS.h */
#undef isalnum
#undef isalpha
#undef isdigit
#undef isxdigit
#undef isspace
#undef isprint
#undef ispunct
#undef isupper
#undef islower
#undef toupper
#undef tolower
#undef _U

typedef io_stat_t   fio_stat_t;
typedef io_dirent_t fio_dirent_t;

#undef O_RDONLY
#undef O_WRONLY
#undef O_RDWR
#undef O_CREAT
#undef O_TRUNC
#undef O_APPEND
#undef O_EXCL
#define O_RDONLY FIO_O_RDONLY
#define O_WRONLY FIO_O_WRONLY
#define O_RDWR   FIO_O_RDWR
#define O_CREAT  FIO_O_CREAT
#define O_TRUNC  FIO_O_TRUNC
#define O_APPEND FIO_O_APPEND
#define O_EXCL   FIO_O_EXCL

#define ps2_sbrk sbrk

#ifndef stricmp
#define stricmp strcasecmp
#endif
#endif  /* __ASSEMBLER__ */
#endif  /* __SMS_SDK_H */
