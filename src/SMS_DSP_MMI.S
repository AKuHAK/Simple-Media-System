#     ___  _ _      ___
#    |    | | |    |
# ___|    |   | ___|    PS2DEV Open Source Project.
#----------------------------------------------------------
# IDCT_Put and IDCT_Add functions are originally provided by Intel at AP-922
# http://developer.intel.com/vtune/cbts/strmsimd/922down.htm
# (See more app notes at http://developer.intel.com/vtune/cbts/strmsimd/appnotes.htm)
# but in a limited edition.
# column code adapted from peter gubanov
# Copyright (c) 2000-2001 Peter Gubanov <peter@elecard.net.ru>
# http://www.elecard.com/peter/idct.shtml
# Rounding trick Copyright (c) 2000 Michel Lespinasse <walken@zoy.org>
# MMI port by Leon van Stuivenberg
# Licensed (like the original ffmpeg source code) under the terms of the
# GNU Lesser General Public License as published by the Free Software Foundation;
# either version 2 of the License, or (at your option) any later version.
#
# DSP_xxx routines (c) 2006 Eugene Plotnikov
# These are licensed under Academic Free License version 2.0
# Review ps2sdk README & LICENSE files for further details.
.text

.set noat
.set volatile
.set noreorder
.set nomacro

#define ABI_EABI64
#include <as_reg_compat.h>
#undef at

.globl DSP_PutPixels16
.globl DSP_PutPixels8
.globl DSP_PutPixels16X
.globl DSP_PutPixels8X
.globl DSP_PutPixels16Y
.globl DSP_PutPixels8Y
.globl DSP_PutPixels16XY
.globl DSP_PutPixels8XY
.globl DSP_PutNoRndPixels16X
.globl DSP_PutNoRndPixels8X
.globl DSP_PutNoRndPixels16Y
.globl DSP_PutNoRndPixels8Y
.globl DSP_PutNoRndPixels16XY
.globl DSP_PutNoRndPixels8XY
.globl DSP_AvgPixels16
.globl DSP_AvgPixels8
.globl DSP_AvgPixels16X
.globl DSP_AvgPixels8X
.globl DSP_AvgPixels16Y
.globl DSP_AvgPixels8Y
.globl DSP_AvgPixels16XY
.globl DSP_AvgPixels8XY
.globl DSP_GMC1_16
.globl DSP_GMC1_8
.globl DSP_PutPixels8_16
.globl DSP_PutPixels8X_16
.globl DSP_PutPixels8Y_16
.globl DSP_PutPixels8XY_16
.globl DSP_PutNoRndPixels8X_16
.globl DSP_PutNoRndPixels8Y_16
.globl DSP_PutNoRndPixels8XY_16
.globl DSP_AvgPixels8_16
.globl DSP_AvgPixels8X_16
.globl DSP_AvgPixels8Y_16
.globl DSP_AvgPixels8XY_16
.globl DSP_PackMB
.globl DSP_PackAddMB

.sdata
.align  4
s_pVUData:  .half   0x0004, 0x0008, 0x000C, 0x0020
            .half   0x0024, 0x0028, 0x002C, 0x0040
            .half   0x0044, 0x0048, 0x004C, 0x0000
            .half   0x0000, 0x0000, 0x0000, 0x0000

DSP_PackMB:
    lui     $8, 0x3000
    la      $a1, s_pVUData
    pnor    $a2, $zero, $zero
    mtsah   $zero, 1
    lq      $v1, 0($a1)
    addiu   $at, $zero, 2
    or      $a0, $a0, $8
    psrlh   $a2, $a2, 8
2:
    addiu   $at, $at, -1
    addiu   $v0, $zero, 4
1:
    qmfc2.i $8, $vf1
    ctc2    $v1, $vi6
    qfsrv   $v1, $v1, $v1
    qmfc2   $9, $vf2
    qmfc2   $10, $vf3
    qmfc2   $11, $vf4
    qmfc2   $12, $vf5
    qmfc2   $13, $vf6
    qmfc2   $14, $vf7
    qmfc2   $15, $vf8
    .word   0x4A0028B8
    ppach   $8, $9, $8
    ppach   $10, $11, $10
    ppach   $12, $13, $12
    ppach   $14, $15, $14
    pminh   $8, $a2, $8
    pminh   $10, $a2, $10
    pminh   $12, $a2, $12
    pminh   $14, $a2, $14
    pmaxh   $8, $zero, $8
    pmaxh   $10, $zero, $10
    pmaxh   $12, $zero, $12
    pmaxh   $14, $zero, $14
    ppacb   $8, $10, $8
    ppacb   $12, $14, $12
    addiu   $v0, $v0, -1
    sq      $8,  0($a0)
    sq      $12, 16($a0)
    bgtz    $v0, 1b
    addiu   $a0, $a0, 32
    bgtzl   $at, 2b
    nop
    lq      $v1, 16($a1)
    addiu   $v0, $zero, 4
1:
    qmfc2.i $8, $vf1
    ctc2    $v1, $vi6
    qfsrv   $v1, $v1, $v1
    qmfc2   $9, $vf2
    qmfc2   $10, $vf3
    qmfc2   $11, $vf4
    qmfc2   $12, $vf5
    qmfc2   $13, $vf6
    qmfc2   $14, $vf7
    qmfc2   $15, $vf8
    .word   0x4A0028B8
    ppach   $8, $9, $8
    ppach   $10, $11, $10
    ppach   $12, $13, $12
    ppach   $14, $15, $14
    pminh   $8, $a2, $8
    pminh   $10, $a2, $10
    pminh   $12, $a2, $12
    pminh   $14, $a2, $14
    pmaxh   $8, $zero, $8
    pmaxh   $10, $zero, $10
    pmaxh   $12, $zero, $12
    pmaxh   $14, $zero, $14
    ppacb   $8, $12, $8
    ppacb   $10, $14, $10
    addiu   $v0, $v0, -1
    sq      $8,  0($a0)
    sq      $10, 64($a0)
    bgtzl   $v0, 1b
    addiu   $a0, $a0, 16
    jr      $ra

_dsp_pack_addY:  # a0 - apDst, vi1 - vuMem, v0 - 255
    addiu   $at, $zero, 2
1:
    vlqi    $vf1, ($vi1++)
    vlqi    $vf2, ($vi1++)
    vlqi    $vf3, ($vi1++)
    vlqi    $vf4, ($vi1++)
    vlqi    $vf5, ($vi1++)
    vlqi    $vf6, ($vi1++)
    vlqi    $vf7, ($vi1++)
    vlqi    $vf8, ($vi1++)
    qmfc2   $8, $vf1
    qmfc2   $9, $vf2
    qmfc2   $10, $vf3
    qmfc2   $11, $vf4
    qmfc2   $12, $vf5
    qmfc2   $13, $vf6
    qmfc2   $14, $vf7
    qmfc2   $15, $vf8
    ppach   $8, $9, $8
    ld      $9,  0($a0)
    ppach   $10, $11, $10
    pextlb  $9, $zero, $9
    ld      $11, 16($a0)
    ppach   $12, $13, $12
    pextlb  $11, $zero, $11
    ld      $13, 32($a0)
    ppach   $14, $15, $14
    pextlb  $13, $zero, $13
    ld      $15, 48($a0)
    pextlb  $15, $zero, $15
    paddh   $8, $9, $8
    paddh   $10, $11, $10
    paddh   $12, $13, $12
    paddh   $14, $15, $14
    pmaxh   $8, $zero, $8
    pmaxh   $10, $zero, $10
    pmaxh   $12, $zero, $12
    pmaxh   $14, $zero, $14
    pminh   $8, $v0, $8
    pminh   $10, $v0, $10
    pminh   $12, $v0, $12
    pminh   $14, $v0, $14
    ppacb   $8, $zero, $8
    ppacb   $10, $zero, $10
    ppacb   $12, $zero, $12
    ppacb   $14, $zero, $14
    sd      $8,  0($a0)
    sd      $10, 16($a0)
    addu    $at, $at, -1
    sd      $12, 32($a0)
    sd      $14, 48($a0)
    bgtz    $at, 1b
    addiu   $a0, $a0, 64
    jr      $ra

_dsp_pack_addC:  # a0 - apDst, vi1 - vuMem, v0 - 255
    addiu   $at, $zero, 2
1:
    vlqi    $vf1, ($vi1++)
    vlqi    $vf2, ($vi1++)
    vlqi    $vf3, ($vi1++)
    vlqi    $vf4, ($vi1++)
    vlqi    $vf5, ($vi1++)
    vlqi    $vf6, ($vi1++)
    vlqi    $vf7, ($vi1++)
    vlqi    $vf8, ($vi1++)
    qmfc2   $8, $vf1
    qmfc2   $9, $vf2
    qmfc2   $10, $vf3
    qmfc2   $11, $vf4
    qmfc2   $12, $vf5
    qmfc2   $13, $vf6
    qmfc2   $14, $vf7
    qmfc2   $15, $vf8
    ppach   $8, $9, $8
    ld      $9,  0($a0)
    ppach   $10, $11, $10
    pextlb  $9, $zero, $9
    ld      $11,  8($a0)
    ppach   $12, $13, $12
    pextlb  $11, $zero, $11
    ld      $13, 16($a0)
    ppach   $14, $15, $14
    pextlb  $13, $zero, $13
    ld      $15, 24($a0)
    pextlb  $15, $zero, $15
    paddh   $8, $9, $8
    paddh   $10, $11, $10
    paddh   $12, $13, $12
    paddh   $14, $15, $14
    pmaxh   $8, $zero, $8
    pmaxh   $10, $zero, $10
    pmaxh   $12, $zero, $12
    pmaxh   $14, $zero, $14
    pminh   $8, $v0, $8
    pminh   $10, $v0, $10
    pminh   $12, $v0, $12
    pminh   $14, $v0, $14
    ppacb   $8, $zero, $8
    ppacb   $10, $zero, $10
    ppacb   $12, $zero, $12
    ppacb   $14, $zero, $14
    sd      $8,  0($a0)
    sd      $10,  8($a0)
    addu    $at, $at, -1
    sd      $12, 16($a0)
    sd      $14, 24($a0)
    bgtz    $at, 1b
    addiu   $a0, $a0, 32
    jr      $ra
   
DSP_PackAddMB:
    lui     $at, 0x1000
1:
    lw      $v0, 0x3800($at)
    nop
    nop
    andi    $v0, $v0, 3
    addu    $a2, $zero, $a0
    bne     $v0, $zero, 1b
    pnor    $v0, $zero, $zero
    addu    $t8, $zero, $ra
    psrlh   $v0, $v0, 8
    lb      $at, 0x0890($a1)
    addiu   $v1, $zero, 16
    qmfc2.i $zero, $vf0
    bgezall $at, _dsp_pack_addY
    ctc2    $v1, $vi1
    lb      $at, 0x0892($a1)
    addiu   $v1, $zero, 32
    addiu   $a0, $a2,   8
    bgezall $at, _dsp_pack_addY
    ctc2    $v1, $vi1
    lb      $at, 0x0894($a1)
    addiu   $v1, $zero, 48
    addiu   $a0, $a2, 128
    bgezall $at, _dsp_pack_addY
    ctc2    $v1, $vi1
    lb      $at, 0x0896($a1)
    addiu   $v1, $zero, 64
    addiu   $a0, $a2, 136
    bgezall $at, _dsp_pack_addY
    ctc2    $v1, $vi1
    lb      $at, 0x0898($a1)
    addiu   $v1, $zero, 80
    addiu   $a0, $a2, 256
    bgezall $at, _dsp_pack_addC
    ctc2    $v1, $vi1
    lb      $at, 0x089A($a1)
    addiu   $v1, $zero, 96
    addiu   $a0, $a2, 320
    bgezall $at, _dsp_pack_addC
    ctc2    $v1, $vi1
    addu    $ra, $zero, $t8
    jr      $ra

DSP_PutPixels16:
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    mtsab   $a2, 0
    addu    $v0, $v0, $a1
1:
    lq      $10,   0($v0)
    lq      $11, 384($v0)
    addiu   $v0, $v0, 16
    addiu   $v1, $v1, -1
    addiu   $a0, $a0, 16
    qfsrv   $10, $11, $10
    bgtz    $v1, 1b
    sq      $10, -16($a0)
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_PutPixels8:
    addiu   $v0, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 3
    mtsab   $a2, 0
    addu    $v0, $v0, $a1
1:
    ld      $11,   0($v0)
    ld      $13,  64($v0)
    ld      $12, 384($v0)
    ld      $14, 448($v0)
    addiu   $v0, $v0, 8
    addiu   $v1, $v1, -1
    pcpyld  $11, $12, $11
    pcpyld  $13, $14, $13
    qfsrv   $11, $11, $11
    qfsrv   $13, $13, $13
    sd      $11,  0($a0)
    sd      $13, 64($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 8
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_PutPixels16X:
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
    pnor    $14, $zero, $zero
    psrlh   $14, $14, 15
1:
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    mtsab   $a2, 0
    addiu   $a0, $a0, 16
    qfsrv   $11, $10, $9
    qfsrv   $12, $9, $10
    pextlb  $9, $zero, $11
    addiu   $v1, $v1, -1
    pextub  $10, $zero, $11
    mtsab   $zero, 1
    qfsrv   $12, $12, $11
    pextlb  $11, $zero, $12
    pextub  $12, $zero, $12
    paddh   $9, $9, $11
    paddh   $10, $10, $12
    paddh   $9, $9, $14
    paddh   $10, $10, $14
    psrlh   $9, $9, 1
    psrlh   $10, $10, 1
    addiu   $v0, $v0, 16
    ppacb   $9, $10, $9
    bgtz    $v1, 1b
    sq      $9, -16($a0)
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_PutPixels8X:
    addiu   $v0, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 3
    addu    $v0, $v0, $a1
    pnor    $t8, $zero, $zero
    psrlh   $t8, $t8, 15
1:
    ld      $11,   0($v0)
    ld      $13,  64($v0)
    ld      $12, 384($v0)
    ld      $14, 448($v0)
    pcpyld  $11, $12, $11
    pcpyld  $13, $14, $13
    mtsab   $a2, 0
    qfsrv   $11, $11, $11
    qfsrv   $13, $13, $13
    addiu   $at, $zero, 1
    addiu   $v0, $v0, 8
    addiu   $v1, $v1, -1
    mtsab   $at, 0
    qfsrv   $12, $11, $11
    qfsrv   $14, $13, $13
    pextlb  $11, $zero, $11
    pextlb  $13, $zero, $13
    pextlb  $12, $zero, $12
    pextlb  $14, $zero, $14
    paddh   $11, $11, $12
    paddh   $13, $13, $14
    paddh   $11, $11, $t8
    paddh   $13, $13, $t8
    psrlh   $11, $11, 1
    psrlh   $13, $13, 1
    ppacb   $11, $zero, $11
    ppacb   $13, $zero, $13
    sd      $11,  0($a0)
    sd      $13, 64($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 8
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_PutPixels16Y:
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    mtsab   $a2, 0
    addu    $v0, $v0, $a1
    pnor    $14, $zero, $zero
    psrlh   $14, $14, 15
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    addiu   $v0, $v0, 16
    addiu   $v1, $v1, -1
    qfsrv   $9, $10, $9
    pextub  $10, $zero, $9
    pextlb  $9, $zero, $9
    beq     $v1, $zero, 2f
    addiu   $a3, $a3, 1
1:
    lq      $11,   0($v0)
    lq      $12, 384($v0)
    addiu   $v0, $v0, 16
    addiu   $a0, $a0, 16
    addiu   $v1, $v1, -1
    qfsrv   $11, $12, $11
    pextub  $12, $zero, $11
    pextlb  $11, $zero, $11
    paddh   $15, $11, $9
    paddh   $t8, $12, $10
    por     $9, $zero, $11
    por     $10, $zero, $12
    paddh   $15, $15, $14
    paddh   $t8, $t8, $14
    psrlh   $15, $15, 1
    psrlh   $t8, $t8, 1
    ppacb   $15, $t8, $15
    bgtz    $v1, 1b
    sq      $15, -16($a0)
2:
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_PutPixels8Y:
    addiu   $v0, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 3
    mtsab   $a2, 0
    addu    $v0, $v0, $a1
    pnor    $t9, $zero, $zero
    psrlh   $t9, $t9, 15
    ld      $11,   0($v0)
    ld      $13,  64($v0)
    ld      $12, 384($v0)
    ld      $14, 448($v0)
    addiu   $v0, $v0, 8
    addiu   $v1, $v1, -1
    pcpyld  $11, $12, $11
    pcpyld  $13, $14, $13
    qfsrv   $11, $11, $11
    qfsrv   $13, $13, $13
    pextlb  $11, $zero, $11
    pextlb  $12, $zero, $13
    beq     $v1, $zero, 2f
    addiu   $a3, $a3, 1
1:
    ld      $13,   0($v0)
    ld      $15,  64($v0)
    ld      $14, 384($v0)
    ld      $t8, 448($v0)
    addiu   $v0, $v0, 8
    addiu   $v1, $v1, -1
    pcpyld  $13, $14, $13
    pcpyld  $15, $t8, $15
    qfsrv   $13, $13, $13
    qfsrv   $15, $15, $15
    pextlb  $13, $zero, $13
    pextlb  $14, $zero, $15
    paddh   $15, $13, $11
    paddh   $t8, $14, $12
    por     $11, $zero, $13
    por     $12, $zero, $14
    paddh   $15, $15, $t9
    paddh   $t8, $t8, $t9
    psrlh   $15, $15, 1
    psrlh   $t8, $t8, 1
    ppacb   $15, $zero, $15
    ppacb   $t8, $zero, $t8
    sd      $15,  0($a0)
    sd      $t8, 64($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 8
2:
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_PutPixels16XY:
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
    pnor    $t8, $zero, $zero
    psrlh   $t8, $t8, 15
    psllh   $t8, $t8, 1
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    addiu   $v0, $v0, 16
    mtsab   $a2, 0
    qfsrv   $11, $10, $9
    qfsrv   $12, $9, $10
    pextlb  $9, $zero, $11
    addiu   $v1, $v1, -1
    pextub  $10, $zero, $11
    mtsab   $zero, 1
    qfsrv   $12, $12, $11
    pextlb  $11, $zero, $12
    pextub  $12, $zero, $12
    paddh   $9, $9, $11
    paddh   $10, $10, $12
    beq     $v1, $zero, 2f
    addiu   $a3, $a3, 1
1:
    lq      $11,   0($v0)
    lq      $12, 384($v0)
    mtsab   $a2, 0
    addiu   $v0, $v0, 16
    addiu   $a0, $a0, 16
    qfsrv   $13, $12, $11
    qfsrv   $14, $11, $12
    pextlb  $11, $zero, $13
    addiu   $v1, $v1, -1
    pextub  $12, $zero, $13
    mtsab   $zero, 1
    qfsrv   $14, $14, $13
    pextlb  $13, $zero, $14
    pextub  $14, $zero, $14
    paddh   $11, $11, $13
    paddh   $12, $12, $14
    paddh   $13, $9, $11
    paddh   $14, $10, $12
    por     $9, $zero, $11
    por     $10, $zero, $12
    paddh   $13, $13, $t8
    paddh   $14, $14, $t8
    psrlh   $13, $13, 2
    psrlh   $14, $14, 2
    ppacb   $13, $14, $13
    bgtz    $v1, 1b
    sq      $13, -16($a0)
2:
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_PutPixels8XY:
    addiu   $v0, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 3
    mtsab   $a2, 0
    addu    $v0, $v0, $a1
    pnor    $t9, $zero, $zero
    psrlh   $t9, $t9, 15
    psllh   $t9, $t9, 1
    ld      $11,   0($v0)
    ld      $13,  64($v0)
    ld      $12, 384($v0)
    ld      $14, 448($v0)
    mtsab   $a2, 0
    pcpyld  $11, $12, $11
    pcpyld  $13, $14, $13
    qfsrv   $11, $11, $11
    qfsrv   $13, $13, $13
    addiu   $at, $zero, 1
    addiu   $v0, $v0, 8
    addiu   $v1, $v1, -1
    mtsab   $at, 0
    qfsrv   $12, $11, $11
    qfsrv   $14, $13, $13
    pextlb  $11, $zero, $11
    pextlb  $13, $zero, $13
    pextlb  $12, $zero, $12
    pextlb  $14, $zero, $14
    paddh   $11, $11, $12
    paddh   $12, $13, $14
    beq     $v1, $zero, 2f
    addiu   $a3, $a3, 1
1:
    ld      $13,   0($v0)
    ld      $15,  64($v0)
    ld      $14, 384($v0)
    ld      $t8, 448($v0)
    mtsab   $a2, 0
    pcpyld  $13, $14, $13
    pcpyld  $15, $t8, $15
    qfsrv   $13, $13, $13
    qfsrv   $15, $15, $15
    addiu   $at, $zero, 1
    addiu   $v0, $v0, 8
    addiu   $v1, $v1, -1
    mtsab   $at, 0
    qfsrv   $14, $13, $13
    qfsrv   $t8, $15, $15
    pextlb  $13, $zero, $13
    pextlb  $15, $zero, $15
    pextlb  $14, $zero, $14
    pextlb  $t8, $zero, $t8
    paddh   $13, $13, $14
    paddh   $14, $15, $t8
    paddh   $15, $11, $13
    paddh   $t8, $12, $14
    por     $11, $zero, $13
    por     $12, $zero, $14
    paddh   $15, $15, $t9
    paddh   $t8, $t8, $t9
    psrlh   $15, $15, 2
    psrlh   $t8, $t8, 2
    ppacb   $15, $zero, $15
    ppacb   $t8, $zero, $t8
    sd      $15,  0($a0)
    sd      $t8, 64($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 8
2:
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_PutNoRndPixels16X:
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
1:
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    mtsab   $a2, 0
    addiu   $a0, $a0, 16
    qfsrv   $11, $10, $9
    qfsrv   $12, $9, $10
    pextlb  $9, $zero, $11
    addiu   $v1, $v1, -1
    pextub  $10, $zero, $11
    mtsab   $zero, 1
    qfsrv   $12, $12, $11
    pextlb  $11, $zero, $12
    pextub  $12, $zero, $12
    paddh   $9, $9, $11
    paddh   $10, $10, $12
    psrlh   $9, $9, 1
    psrlh   $10, $10, 1
    addiu   $v0, $v0, 16
    ppacb   $9, $10, $9
    bgtz    $v1, 1b
    sq      $9, -16($a0)
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_PutNoRndPixels8X:
    addiu   $v0, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 3
    addu    $v0, $v0, $a1
1:
    ld      $11,   0($v0)
    ld      $13,  64($v0)
    ld      $12, 384($v0)
    ld      $14, 448($v0)
    pcpyld  $11, $12, $11
    pcpyld  $13, $14, $13
    mtsab   $a2, 0
    qfsrv   $11, $11, $11
    qfsrv   $13, $13, $13
    addiu   $at, $zero, 1
    addiu   $v0, $v0, 8
    addiu   $v1, $v1, -1
    mtsab   $at, 0
    qfsrv   $12, $11, $11
    qfsrv   $14, $13, $13
    pextlb  $11, $zero, $11
    pextlb  $13, $zero, $13
    pextlb  $12, $zero, $12
    pextlb  $14, $zero, $14
    paddh   $11, $11, $12
    paddh   $13, $13, $14
    psrlh   $11, $11, 1
    psrlh   $13, $13, 1
    ppacb   $11, $zero, $11
    ppacb   $13, $zero, $13
    sd      $11,  0($a0)
    sd      $13, 64($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 8
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_PutNoRndPixels16Y:
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    mtsab   $a2, 0
    addu    $v0, $v0, $a1
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    addiu   $v0, $v0, 16
    addiu   $v1, $v1, -1
    qfsrv   $9, $10, $9
    pextub  $10, $zero, $9
    pextlb  $9, $zero, $9
    beq     $v1, $zero, 2f
    addiu   $a3, $a3, 1
1:
    lq      $11,   0($v0)
    lq      $12, 384($v0)
    addiu   $v0, $v0, 16
    addiu   $a0, $a0, 16
    addiu   $v1, $v1, -1
    qfsrv   $11, $12, $11
    pextub  $12, $zero, $11
    pextlb  $11, $zero, $11
    paddh   $15, $11, $9
    paddh   $t8, $12, $10
    por     $9, $zero, $11
    por     $10, $zero, $12
    psrlh   $15, $15, 1
    psrlh   $t8, $t8, 1
    ppacb   $15, $t8, $15
    bgtz    $v1, 1b
    sq      $15, -16($a0)
2:
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_PutNoRndPixels8Y:
    addiu   $v0, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 3
    mtsab   $a2, 0
    addu    $v0, $v0, $a1
    ld      $11,   0($v0)
    ld      $13,  64($v0)
    ld      $12, 384($v0)
    ld      $14, 448($v0)
    addiu   $v0, $v0, 8
    addiu   $v1, $v1, -1
    pcpyld  $11, $12, $11
    pcpyld  $13, $14, $13
    qfsrv   $11, $11, $11
    qfsrv   $13, $13, $13
    pextlb  $11, $zero, $11
    pextlb  $12, $zero, $13
    beq     $v1, $zero, 2f
    addiu   $a3, $a3, 1
1:
    ld      $13,   0($v0)
    ld      $15,  64($v0)
    ld      $14, 384($v0)
    ld      $t8, 448($v0)
    addiu   $v0, $v0, 8
    addiu   $v1, $v1, -1
    pcpyld  $13, $14, $13
    pcpyld  $15, $t8, $15
    qfsrv   $13, $13, $13
    qfsrv   $15, $15, $15
    pextlb  $13, $zero, $13
    pextlb  $14, $zero, $15
    paddh   $15, $13, $11
    paddh   $t8, $14, $12
    por     $11, $zero, $13
    por     $12, $zero, $14
    psrlh   $15, $15, 1
    psrlh   $t8, $t8, 1
    ppacb   $15, $zero, $15
    ppacb   $t8, $zero, $t8
    sd      $15,  0($a0)
    sd      $t8, 64($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 8
2:
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_PutNoRndPixels16XY:
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
    pnor    $t8, $zero, $zero
    psrlh   $t8, $t8, 15
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    addiu   $v0, $v0, 16
    mtsab   $a2, 0
    qfsrv   $11, $10, $9
    qfsrv   $12, $9, $10
    pextlb  $9, $zero, $11
    addiu   $v1, $v1, -1
    pextub  $10, $zero, $11
    mtsab   $zero, 1
    qfsrv   $12, $12, $11
    pextlb  $11, $zero, $12
    pextub  $12, $zero, $12
    paddh   $9, $9, $11
    paddh   $10, $10, $12
    beq     $v1, $zero, 2f
    addiu   $a3, $a3, 1
1:
    lq      $11,   0($v0)
    lq      $12, 384($v0)
    addiu   $v0, $v0, 16
    mtsab   $a2, 0
    addiu   $a0, $a0, 16
    qfsrv   $13, $12, $11
    qfsrv   $14, $11, $12
    pextlb  $11, $zero, $13
    addiu   $v1, $v1, -1
    pextub  $12, $zero, $13
    mtsab   $zero, 1
    qfsrv   $14, $14, $13
    pextlb  $13, $zero, $14
    pextub  $14, $zero, $14
    paddh   $11, $11, $13
    paddh   $12, $12, $14
    paddh   $13, $9, $11
    paddh   $14, $10, $12
    por     $9, $zero, $11
    por     $10, $zero, $12
    paddh   $13, $13, $t8
    paddh   $14, $14, $t8
    psrlh   $13, $13, 2
    psrlh   $14, $14, 2
    ppacb   $13, $14, $13
    bgtz    $v1, 1b
    sq      $13, -16($a0)
2:
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_PutNoRndPixels8XY:
    addiu   $v0, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 3
    mtsab   $a2, 0
    addu    $v0, $v0, $a1
    pnor    $t9, $zero, $zero
    psrlh   $t9, $t9, 15
    ld      $11,   0($v0)
    ld      $13,  64($v0)
    ld      $12, 384($v0)
    ld      $14, 448($v0)
    mtsab   $a2, 0
    pcpyld  $11, $12, $11
    pcpyld  $13, $14, $13
    qfsrv   $11, $11, $11
    qfsrv   $13, $13, $13
    addiu   $at, $zero, 1
    addiu   $v0, $v0, 8
    addiu   $v1, $v1, -1
    mtsab   $at, 0
    qfsrv   $12, $11, $11
    qfsrv   $14, $13, $13
    pextlb  $11, $zero, $11
    pextlb  $13, $zero, $13
    pextlb  $12, $zero, $12
    pextlb  $14, $zero, $14
    paddh   $11, $11, $12
    paddh   $12, $13, $14
    beq     $v1, $zero, 2f
    addiu   $a3, $a3, 1
1:
    ld      $13,   0($v0)
    ld      $15,  64($v0)
    ld      $14, 384($v0)
    ld      $t8, 448($v0)
    mtsab   $a2, 0
    pcpyld  $13, $14, $13
    pcpyld  $15, $t8, $15
    qfsrv   $13, $13, $13
    qfsrv   $15, $15, $15
    addiu   $at, $zero, 1
    addiu   $v0, $v0, 8
    addiu   $v1, $v1, -1
    mtsab   $at, 0
    qfsrv   $14, $13, $13
    qfsrv   $t8, $15, $15
    pextlb  $13, $zero, $13
    pextlb  $15, $zero, $15
    pextlb  $14, $zero, $14
    pextlb  $t8, $zero, $t8
    paddh   $13, $13, $14
    paddh   $14, $15, $t8
    paddh   $15, $11, $13
    paddh   $t8, $12, $14
    por     $11, $zero, $13
    por     $12, $zero, $14
    paddh   $15, $15, $t9
    paddh   $t8, $t8, $t9
    psrlh   $15, $15, 2
    psrlh   $t8, $t8, 2
    ppacb   $15, $zero, $15
    ppacb   $t8, $zero, $t8
    sd      $15,  0($a0)
    sd      $t8, 64($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 8
2:
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_AvgPixels16:
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    mtsab   $a2, 0
    addu    $v0, $v0, $a1
    pnor    $14, $zero, $zero
    psrlh   $14, $14, 15
1:
    lq      $10,   0($v0)
    lq      $11, 384($v0)
    addiu   $v0, $v0, 16
    addiu   $a0, $a0, 16
    addiu   $v1, $v1, -1
    lq      $12, -16($a0)
    qfsrv   $10, $11, $10
    pextub  $11, $zero, $10
    pextlb  $10, $zero, $10
    pextub  $13, $zero, $12
    pextlb  $12, $zero, $12
    paddh   $11, $11, $13
    paddh   $10, $10, $12
    paddh   $11, $11, $14
    paddh   $10, $10, $14
    psrlh   $11, $11, 1
    psrlh   $10, $10, 1
    ppacb   $10, $11, $10
    bgtz    $v1, 1b
    sq      $10, -16($a0)
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_AvgPixels8:
    addiu   $v0, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 3
    mtsab   $a2, 0
    addu    $v0, $v0, $a1
    pnor    $t9, $zero, $zero
    psrlh   $t9, $t9, 15
1:
    ld      $11,   0($v0)
    ld      $13,  64($v0)
    ld      $12, 384($v0)
    ld      $14, 448($v0)
    ld      $15,   0($a0)
    ld      $t8,  64($a0)
    addiu   $v0, $v0, 8
    addiu   $v1, $v1, -1
    pcpyld  $11, $12, $11
    pcpyld  $13, $14, $13
    qfsrv   $11, $11, $11
    qfsrv   $13, $13, $13
    pextlb  $11, $zero, $11
    pextlb  $13, $zero, $13
    pextlb  $15, $zero, $15
    pextlb  $t8, $zero, $t8
    paddh   $11, $11, $15
    paddh   $13, $13, $t8
    paddh   $11, $11, $t9
    paddh   $13, $13, $t9
    psrlh   $11, $11, 1
    psrlh   $13, $13, 1
    ppacb   $11, $zero, $11
    ppacb   $13, $zero, $13
    sd      $11,  0($a0)
    sd      $13, 64($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 8
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_AvgPixels16X:
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
    pnor    $14, $zero, $zero
    psrlh   $14, $14, 15
1:
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    mtsab   $a2, 0
    addiu   $a0, $a0, 16
    qfsrv   $11, $10, $9
    qfsrv   $12, $9, $10
    pextlb  $9, $zero, $11
    addiu   $v1, $v1, -1
    lq      $15,  -16($a0)
    pextub  $10, $zero, $11
    mtsab   $zero, 1
    qfsrv   $12, $12, $11
    pextlb  $11, $zero, $12
    pextub  $12, $zero, $12
    pextub  $t8, $zero, $15
    pextlb  $15, $zero, $15
    paddh   $9, $9, $11
    paddh   $10, $10, $12
    paddh   $9, $9, $14
    paddh   $10, $10, $14
    psrlh   $9, $9, 1
    psrlh   $10, $10, 1
    paddh   $9, $9, $15
    paddh   $10, $10, $t8
    paddh   $9, $9, $14
    paddh   $10, $10, $14
    psrlh   $9, $9, 1
    psrlh   $10, $10, 1
    addiu   $v0, $v0, 16
    ppacb   $9, $10, $9
    bgtz    $v1, 1b
    sq      $9, -16($a0)
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_AvgPixels8X:
    addiu   $v0, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 3
    addu    $v0, $v0, $a1
    pnor    $t8, $zero, $zero
    psrlh   $t8, $t8, 15
1:
    ld      $11,   0($v0)
    ld      $13,  64($v0)
    ld      $12, 384($v0)
    ld      $14, 448($v0)
    ld      $9,   0($a0)
    ld      $10,  64($a0)
    pcpyld  $11, $12, $11
    pcpyld  $13, $14, $13
    mtsab   $a2, 0
    qfsrv   $11, $11, $11
    qfsrv   $13, $13, $13
    addiu   $at, $zero, 1
    addiu   $v0, $v0, 8
    addiu   $v1, $v1, -1
    mtsab   $at, 0
    qfsrv   $12, $11, $11
    qfsrv   $14, $13, $13
    pextlb  $11, $zero, $11
    pextlb  $13, $zero, $13
    pextlb  $12, $zero, $12
    pextlb  $14, $zero, $14
    pextlb  $9, $zero, $9
    pextlb  $10, $zero, $10
    paddh   $11, $11, $12
    paddh   $13, $13, $14
    paddh   $11, $11, $t8
    paddh   $13, $13, $t8
    psrlh   $11, $11, 1
    psrlh   $13, $13, 1
    paddh   $11, $11, $9
    paddh   $13, $13, $10
    paddh   $11, $11, $t8
    paddh   $13, $13, $t8
    psrlh   $11, $11, 1
    psrlh   $13, $13, 1
    ppacb   $11, $zero, $11
    ppacb   $13, $zero, $13
    sd      $11,  0($a0)
    sd      $13, 64($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 8
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_AvgPixels16Y:
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    mtsab   $a2, 0
    addu    $v0, $v0, $a1
    pnor    $14, $zero, $zero
    psrlh   $14, $14, 15
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    addiu   $v0, $v0, 16
    addiu   $v1, $v1, -1
    qfsrv   $9, $10, $9
    pextub  $10, $zero, $9
    pextlb  $9, $zero, $9
    beq     $v1, $zero, 2f
    addiu   $a3, $a3, 1
1:
    lq      $11,   0($v0)
    lq      $12, 384($v0)
    addiu   $a0, $a0, 16
    addiu   $v0, $v0, 16
    addiu   $v1, $v1, -1
    lq      $at, -16($a0)
    qfsrv   $11, $12, $11
    pextub  $12, $zero, $11
    pextlb  $11, $zero, $11
    paddh   $15, $11, $9
    paddh   $t8, $12, $10
    por     $9, $zero, $11
    por     $10, $zero, $12
    pextlb  $11, $zero, $at
    pextub  $12, $zero, $at
    paddh   $15, $15, $14
    paddh   $t8, $t8, $14
    psrlh   $15, $15, 1
    psrlh   $t8, $t8, 1
    paddh   $15, $15, $11
    paddh   $t8, $t8, $12
    paddh   $15, $15, $14
    paddh   $t8, $t8, $14
    psrlh   $15, $15, 1
    psrlh   $t8, $t8, 1
    ppacb   $15, $t8, $15
    bgtz    $v1, 1b
    sq      $15, -16($a0)
2:
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_AvgPixels8Y:
    addiu   $v0, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 3
    mtsab   $a2, 0
    addu    $v0, $v0, $a1
    pnor    $t9, $zero, $zero
    psrlh   $t9, $t9, 15
    ld      $11,   0($v0)
    ld      $13,  64($v0)
    ld      $12, 384($v0)
    ld      $14, 448($v0)
    addiu   $v0, $v0, 8
    addiu   $v1, $v1, -1
    pcpyld  $11, $12, $11
    pcpyld  $13, $14, $13
    qfsrv   $11, $11, $11
    qfsrv   $13, $13, $13
    pextlb  $11, $zero, $11
    pextlb  $12, $zero, $13
    beq     $v1, $zero, 2f
    addiu   $a3, $a3, 1
1:
    ld      $13,   0($v0)
    ld      $15,  64($v0)
    ld      $14, 384($v0)
    ld      $t8, 448($v0)
    ld      $9,   0($a0)
    ld      $10,  64($a0)
    addiu   $v0, $v0, 8
    addiu   $v1, $v1, -1
    pcpyld  $13, $14, $13
    pcpyld  $15, $t8, $15
    qfsrv   $13, $13, $13
    qfsrv   $15, $15, $15
    pextlb  $13, $zero, $13
    pextlb  $14, $zero, $15
    pextlb  $9, $zero, $9
    pextlb  $10, $zero, $10
    paddh   $15, $13, $11
    paddh   $t8, $14, $12
    por     $11, $zero, $13
    por     $12, $zero, $14
    paddh   $15, $15, $t9
    paddh   $t8, $t8, $t9
    psrlh   $15, $15, 1
    psrlh   $t8, $t8, 1
    paddh   $15, $15, $9
    paddh   $t8, $t8, $10
    paddh   $15, $15, $t9
    paddh   $t8, $t8, $t9
    psrlh   $15, $15, 1
    psrlh   $t8, $t8, 1
    ppacb   $15, $zero, $15
    ppacb   $t8, $zero, $t8
    sd      $15,  0($a0)
    sd      $t8, 64($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 8
2:
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_AvgPixels16XY:
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
    pnor    $t8, $zero, $zero
    psrlh   $t8, $t8, 15
    psllh   $t8, $t8, 1
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    addiu   $v0, $v0, 16
    mtsab   $a2, 0
    qfsrv   $11, $10, $9
    qfsrv   $12, $9, $10
    pextlb  $9, $zero, $11
    addiu   $v1, $v1, -1
    pextub  $10, $zero, $11
    mtsab   $zero, 1
    qfsrv   $12, $12, $11
    pextlb  $11, $zero, $12
    pextub  $12, $zero, $12
    paddh   $9, $9, $11
    paddh   $10, $10, $12
    beq     $v1, $zero, 2f
    addiu   $a3, $a3, 1
1:
    lq      $11,   0($v0)
    lq      $12, 384($v0)
    addiu   $a0, $a0, 16
    addiu   $v0, $v0, 16
    mtsab   $a2, 0
    qfsrv   $13, $12, $11
    qfsrv   $14, $11, $12
    pextlb  $11, $zero, $13
    addiu   $v1, $v1, -1
    lq      $at, -16($a0)
    pextub  $12, $zero, $13
    mtsab   $zero, 1
    qfsrv   $14, $14, $13
    pextlb  $13, $zero, $14
    pextub  $14, $zero, $14
    paddh   $11, $11, $13
    paddh   $12, $12, $14
    paddh   $13, $9, $11
    paddh   $14, $10, $12
    por     $9, $zero, $11
    por     $10, $zero, $12
    pextlb  $11, $zero, $at
    pextub  $12, $zero, $at
    paddh   $13, $13, $t8
    paddh   $14, $14, $t8
    psrlh   $13, $13, 2
    psrlh   $14, $14, 2
    psrlh   $t8, $t8, 1
    paddh   $13, $13, $11
    paddh   $14, $14, $12
    paddh   $13, $13, $t8
    paddh   $14, $14, $t8
    psllh   $t8, $t8, 1
    psrlh   $13, $13, 1
    psrlh   $14, $14, 1
    ppacb   $13, $14, $13
    bgtz    $v1, 1b
    sq      $13, -16($a0)
2:
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra

DSP_AvgPixels8XY:
    addiu   $v0, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 3
    mtsab   $a2, 0
    addu    $v0, $v0, $a1
    pnor    $t9, $zero, $zero
    psrlh   $t9, $t9, 15
    psllh   $t9, $t9, 1
    ld      $11,   0($v0)
    ld      $13,  64($v0)
    ld      $12, 384($v0)
    ld      $14, 448($v0)
    mtsab   $a2, 0
    pcpyld  $11, $12, $11
    pcpyld  $13, $14, $13
    qfsrv   $11, $11, $11
    qfsrv   $13, $13, $13
    addiu   $at, $zero, 1
    addiu   $v0, $v0, 8
    addiu   $v1, $v1, -1
    mtsab   $at, 0
    qfsrv   $12, $11, $11
    qfsrv   $14, $13, $13
    pextlb  $11, $zero, $11
    pextlb  $13, $zero, $13
    pextlb  $12, $zero, $12
    pextlb  $14, $zero, $14
    paddh   $11, $11, $12
    paddh   $12, $13, $14
    beq     $v1, $zero, 2f
    addiu   $a3, $a3, 1
1:
    ld      $13,   0($v0)
    ld      $15,  64($v0)
    ld      $14, 384($v0)
    ld      $t8, 448($v0)
    ld      $9,   0($a0)
    ld      $10,  64($a0)
    mtsab   $a2, 0
    pcpyld  $13, $14, $13
    pcpyld  $15, $t8, $15
    qfsrv   $13, $13, $13
    qfsrv   $15, $15, $15
    addiu   $at, $zero, 1
    addiu   $v0, $v0, 8
    addiu   $v1, $v1, -1
    mtsab   $at, 0
    qfsrv   $14, $13, $13
    qfsrv   $t8, $15, $15
    pextlb  $13, $zero, $13
    pextlb  $15, $zero, $15
    pextlb  $14, $zero, $14
    pextlb  $t8, $zero, $t8
    pextlb  $9, $zero, $9
    pextlb  $10, $zero, $10
    paddh   $13, $13, $14
    paddh   $14, $15, $t8
    paddh   $15, $11, $13
    paddh   $t8, $12, $14
    por     $11, $zero, $13
    por     $12, $zero, $14
    paddh   $15, $15, $t9
    paddh   $t8, $t8, $t9
    psrlh   $15, $15, 2
    psrlh   $t8, $t8, 2
    psrlh   $t9, $t9, 1
    paddh   $15, $15, $9
    paddh   $t8, $t8, $10
    paddh   $15, $15, $t9
    paddh   $t8, $t8, $t9
    psllh   $t9, $t9, 1
    psrlh   $15, $15, 1
    psrlh   $t8, $t8, 1
    ppacb   $15, $zero, $15
    ppacb   $t8, $zero, $t8
    sd      $15,  0($a0)
    sd      $t8, 64($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 8
2:
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
    jr      $ra
    nop

DSP_GMC1_16:
    mult        $v0, $8, $9
    addiu       $at, $zero, 16
    subu        $v1, $at, $8
    mult1       $12, $v1, $9
    subu        $13, $at, $9
    pcpyh       $v0, $v0
    mult        $8, $8, $13
    pcpyld      $v0, $v0, $v0
    pcpyh       $12, $12
    mult1       $v1, $v1, $13
    pcpyld      $12, $12, $12
    pcpyh       $8, $8
    subu        $at, $at, $a3
    pcpyld      $8, $8, $8
    sll         $9, $a3, 4
    pcpyh       $v1, $v1
    addu        $9, $9, $a1
    pcpyh       $10, $10
    lq          $13,   0($9)
    lq          $14, 384($9)
    mtsab       $a2, 0
    pcpyld      $v1, $v1, $v1
    qfsrv       $13, $14, $13
    qfsrv       $15, $13, $14
    pcpyld      $10, $10, $10
    addiu       $9, $9, 16
    addiu       $at, $at, -1
    mtsab       $zero, 1
    qfsrv       $14, $15, $13
    beq         $at, $zero, 2f
    addiu       $a3, $a3, 1
1:
    lq          $15,   0($9)
    lq          $t8, 384($9)
    mtsab       $a2, 0
    qfsrv       $15, $t8, $15
    qfsrv       $t9, $15, $t8
    addiu       $at, $at, -1
    pmtlo       $10
    pmthi       $10
    mtsab       $zero, 1
    qfsrv       $t8, $t9, $15
    pextlb      $t9, $zero, $13
    pmaddh      $zero, $v1, $t9
    pextlb      $t9, $zero, $14
    pmaddh      $zero, $8, $t9
    pextlb      $t9, $zero, $15
    pmaddh      $zero, $12, $t9
    pextlb      $t9, $zero, $t8
    pmaddh      $zero, $v0, $t9
    addiu       $9, $9, 16
    pmfhl.lh    $t9
    pmtlo       $10
    psrah       $t9, $t9, 8
    pmthi       $10
    ppacb       $t9, $zero, $t9
    sd          $t9, 0($a0)
    pextub      $t9, $zero, $13
    pmaddh      $zero, $v1, $t9
    pextub      $t9, $zero, $14
    pmaddh      $zero, $8, $t9
    pextub      $t9, $zero, $15
    pmaddh      $zero, $12, $t9
    pextub      $t9, $zero, $t8
    pmaddh      $zero, $v0, $t9
    por         $13, $zero, $15
    por         $14, $zero, $t8
    pmfhl.lh    $t9
    psrah       $t9, $t9, 8
    ppacb       $t9, $zero, $t9
    sd          $t9, 8($a0)
    bgtz        $at, 1b
    addiu       $a0, $a0, 16
2:
    addu        $at, $zero, $a3
    addu        $9, $a1, $11
    bgtzl       $at, 1b
    addu        $a3, $zero, $zero
    jr          $ra
    nop

DSP_GMC1_8:
    mult        $v0, $8, $9
    addiu       $at, $zero, 16
    subu        $v1, $at, $8
    mult1       $12, $v1, $9
    subu        $13, $at, $9
    addiu       $at, $zero, 8
    pcpyh       $v0, $v0
    mult        $8, $8, $13
    pcpyld      $v0, $v0, $v0
    pcpyh       $12, $12
    mult1       $v1, $v1, $13
    pcpyld      $12, $12, $12
    pcpyh       $8, $8
    subu        $at, $at, $a3
    pcpyld      $8, $8, $8
    sll         $9, $a3, 3
    pcpyh       $v1, $v1
    addu        $9, $9, $a1
    pcpyh       $10, $10
    ld          $13,   0($9)
    ld          $14,  64($9)
    ld          $15, 384($9)
    ld          $t8, 448($9)
    mtsab       $a2, 0
    pcpyld      $v1, $v1, $v1
    pcpyld      $13, $15, $13
    pcpyld      $14, $t8, $14
    qfsrv       $13, $13, $13
    qfsrv       $14, $14, $14
    pcpyld      $10, $10, $10
    addiu       $9, $9, 8
    addiu       $at, $at, -1
    mtsab       $zero, 1
    qfsrv       $15, $13, $13
    qfsrv       $t8, $14, $14
    pcpyld      $13, $15, $13
    pcpyld      $14, $t8, $14
    beq         $at, $zero, 2f
    addiu       $a3, $a3, 1
1:
    ld          $15,   0($9)
    ld          $t8, 384($9)
    mtsab       $a2, 0
    pcpyld      $15, $t8, $15
    qfsrv       $15, $15, $15
    ld          $t8,  64($9)
    ld          $t9, 448($9)
    pcpyld      $t8, $t9, $t8
    qfsrv       $t8, $t8, $t8
    addiu       $at, $at, -1
    pmtlo       $10
    pmthi       $10
    mtsab       $zero, 1
    qfsrv       $t9, $15, $15
    pcpyld      $15, $t9, $15
    qfsrv       $t9, $t8, $t8
    pcpyld      $t8, $t9, $t8
    pextlb      $t9, $zero, $13
    pmaddh      $zero, $v1, $t9
    pextub      $t9, $zero, $13
    pmaddh      $zero, $8, $t9
    pextlb      $t9, $zero, $15
    pmaddh      $zero, $12, $t9
    pextub      $t9, $zero, $15
    pmaddh      $zero, $v0, $t9
    addiu       $9, $9, 8
    pmfhl.lh    $t9
    pmtlo       $10
    psrah       $t9, $t9, 8
    pmthi       $10
    ppacb       $t9, $zero, $t9
    sd          $t9, 0($a0)
    pextlb      $t9, $zero, $14
    pmaddh      $zero, $v1, $t9
    pextub      $t9, $zero, $14
    pmaddh      $zero, $8, $t9
    pextlb      $t9, $zero, $t8
    pmaddh      $zero, $12, $t9
    pextub      $t9, $zero, $t8
    pmaddh      $zero, $v0, $t9
    por         $13, $zero, $15
    por         $14, $zero, $t8
    pmfhl.lh    $t9
    psrah       $t9, $t9, 8
    ppacb       $t9, $zero, $t9
    sd          $t9, 64($a0)
    bgtz        $at, 1b
    addiu       $a0, $a0, 8
2:
    addu        $at, $zero, $a3
    addu        $9, $a1, $11
    bgtzl       $at, 1b
    addu        $a3, $zero, $zero
    jr          $ra

DSP_PutPixels8_16:
    addiu   $v0, $zero, 16
    addiu   $12, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    mtsab   $a2, 0
    addu    $v0, $v0, $a1
1:
    lq      $10,   0($v0)
    lq      $11, 384($v0)
    addiu   $v0, $v0, 16
    addiu   $12, $12, -1
    addiu   $v1, $v1, -1
    qfsrv   $10, $11, $10
    beq     $12, $zero, 2f
    sd      $10, 0($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
2:
    jr      $ra

DSP_PutPixels8X_16:
    addiu   $v0, $zero, 16
    addiu   $12, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
    pnor    $14, $zero, $zero
    psrlh   $14, $14, 15
1:
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    mtsab   $a2, 0
    qfsrv   $11, $10, $9
    addiu   $v1, $v1, -1
    addiu   $12, $12, -1
    addiu   $v0, $v0, 16
    mtsab   $zero, 1
    qfsrv   $9, $11, $11
    pextlb  $11, $zero, $11
    pextlb  $9, $zero, $9
    paddh   $9, $9, $11
    paddh   $9, $9, $14
    psrlh   $9, $9, 1
    ppacb   $9, $zero, $9
    beq     $12, $zero, 2f
    sd      $9, 0($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
    addu    $v0, $a1, $8
    addu    $v1, $zero, $a3
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
2:
    jr      $ra

DSP_PutPixels8Y_16:
    addiu   $v0, $zero, 16
    addiu   $13, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    mtsab   $a2, 0
    addu    $v0, $v0, $a1
    pnor    $14, $zero, $zero
    psrlh   $14, $14, 15
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    addiu   $v0, $v0, 16
    addiu   $v1, $v1, -1
    qfsrv   $9, $10, $9
    pextlb  $9, $zero, $9
    beq     $v1, $zero, 2f
    addiu   $a3, $a3, 1
1:
    lq      $10,   0($v0)
    lq      $11, 384($v0)
    addiu   $v0, $v0, 16
    addiu   $v1, $v1, -1
    addiu   $13, $13, -1
    qfsrv   $10, $11, $10
    pextlb  $10, $zero, $10
    paddh   $11, $10, $9
    paddh   $11, $11, $14
    por     $9, $zero, $10
    psrlh   $11, $11, 1
    ppacb   $11, $zero, $11
    beq     $13, $zero, 3f
    sd      $11, 0($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
2:
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
3:
    jr      $ra

DSP_PutPixels8XY_16:
    addiu   $v0, $zero, 16
    addiu   $15, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
    pnor    $t8, $zero, $zero
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    mtsab   $a2, 0
    psrlh   $t8, $t8, 15
    psllh   $t8, $t8, 1
    qfsrv   $9, $10, $9
    addiu   $v1, $v1, -1
    addiu   $v0, $v0, 16
    pextlb  $10, $zero, $9
    mtsab   $zero, 1
    qfsrv   $9, $9, $9
    pextlb  $9, $zero, $9
    paddh   $9, $9, $10
    beq     $v1, $zero, 2f
    addiu   $a3, $a3, 1
1:
    lq      $10,   0($v0)
    lq      $11, 384($v0)
    addiu   $v0, $v0, 16
    mtsab   $a2, 0
    qfsrv   $10, $11, $10
    addiu   $v1, $v1, -1
    addiu   $15, $15, -1
    pextlb  $11, $zero, $10
    mtsab   $zero, 1
    qfsrv   $10, $10, $10
    pextlb  $10, $zero, $10
    paddh   $11, $11, $10
    paddh   $12, $11, $9
    por     $9, $zero, $11
    paddh   $12, $12, $t8
    psrlh   $12, $12, 2
    ppacb   $12, $zero, $12
    beq     $15, $zero, 3f
    sd      $12, 0($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
2:
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
3:
    jr      $ra
    nop

DSP_PutNoRndPixels8X_16:
    addiu   $v0, $zero, 16
    addiu   $12, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
1:
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    mtsab   $a2, 0
    qfsrv   $11, $10, $9
    addiu   $v1, $v1, -1
    addiu   $12, $12, -1
    addiu   $v0, $v0, 16
    mtsab   $zero, 1
    qfsrv   $9, $11, $11
    pextlb  $11, $zero, $11
    pextlb  $9, $zero, $9
    paddh   $9, $9, $11
    psrlh   $9, $9, 1
    ppacb   $9, $zero, $9
    beq     $12, $zero, 2f
    sd      $9, 0($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
2:
    jr      $ra

DSP_PutNoRndPixels8Y_16:
    addiu   $v0, $zero, 16
    addiu   $13, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    mtsab   $a2, 0
    addu    $v0, $v0, $a1
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    addiu   $v0, $v0, 16
    addiu   $v1, $v1, -1
    qfsrv   $9, $10, $9
    pextlb  $9, $zero, $9
    beq     $v1, $zero, 2f
    addiu   $a3, $a3, 1
1:
    lq      $10,   0($v0)
    lq      $11, 384($v0)
    addiu   $v0, $v0, 16
    addiu   $v1, $v1, -1
    addiu   $13, $13, -1
    qfsrv   $10, $11, $10
    pextlb  $10, $zero, $10
    paddh   $11, $10, $9
    por     $9, $zero, $10
    psrlh   $11, $11, 1
    ppacb   $11, $zero, $11
    beq     $13, $zero, 3f
    sd      $11, 0($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
2:
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
3:
    jr      $ra

DSP_PutNoRndPixels8XY_16:
    addiu   $v0, $zero, 16
    addiu   $15, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
    pnor    $t8, $zero, $zero
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    mtsab   $a2, 0
    psrlh   $t8, $t8, 15
    qfsrv   $9, $10, $9
    addiu   $v1, $v1, -1
    addiu   $v0, $v0, 16
    pextlb  $10, $zero, $9
    mtsab   $zero, 1
    qfsrv   $9, $9, $9
    pextlb  $9, $zero, $9
    paddh   $9, $9, $10
    beq     $v1, $zero, 2f
    addiu   $a3, $a3, 1
1:
    lq      $10,   0($v0)
    lq      $11, 384($v0)
    addiu   $v0, $v0, 16
    mtsab   $a2, 0
    qfsrv   $10, $11, $10
    addiu   $v1, $v1, -1
    addiu   $15, $15, -1
    pextlb  $11, $zero, $10
    mtsab   $zero, 1
    qfsrv   $10, $10, $10
    pextlb  $10, $zero, $10
    paddh   $11, $11, $10
    paddh   $12, $11, $9
    por     $9, $zero, $11
    paddh   $12, $12, $t8
    psrlh   $12, $12, 2
    ppacb   $12, $zero, $12
    beq     $15, $zero, 3f
    sd      $12, 0($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
2:
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
3:
    jr      $ra

DSP_AvgPixels8_16:
    addiu   $v0, $zero, 16
    addiu   $12, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    mtsab   $a2, 0
    addu    $v0, $v0, $a1
    pnor    $14, $zero, $zero
    psrlh   $14, $14, 15
1:
    lq      $10,   0($v0)
    lq      $11, 384($v0)
    ld      $13,   0($a0)
    addiu   $v0, $v0, 16
    addiu   $12, $12, -1
    addiu   $v1, $v1, -1
    qfsrv   $10, $11, $10
    pextlb  $13, $zero, $13
    pextlb  $10, $zero, $10
    paddh   $10, $10, $13
    paddh   $10, $10, $14
    psrlh   $10, $10, 1
    ppacb   $10, $zero, $10
    beq     $12, $zero, 2f
    sd      $10, 0($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
2:
    jr      $ra

DSP_AvgPixels8X_16:
    addiu   $v0, $zero, 16
    addiu   $12, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
    pnor    $14, $zero, $zero
    psrlh   $14, $14, 15
1:
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    ld      $13,   0($a0)
    mtsab   $a2, 0
    qfsrv   $11, $10, $9
    addiu   $v1, $v1, -1
    addiu   $12, $12, -1
    addiu   $v0, $v0, 16
    mtsab   $zero, 1
    qfsrv   $9, $11, $11
    pextlb  $11, $zero, $11
    pextlb  $9, $zero, $9
    pextlb  $13, $zero, $13
    paddh   $9, $9, $11
    paddh   $9, $9, $14
    psrlh   $9, $9, 1
    paddh   $9, $9, $13
    paddh   $9, $9, $14
    psrlh   $9, $9, 1
    ppacb   $9, $zero, $9
    beq     $12, $zero, 2f
    sd      $9, 0($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
2:
    jr      $ra

DSP_AvgPixels8Y_16:
    addiu   $v0, $zero, 16
    addiu   $13, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    mtsab   $a2, 0
    addu    $v0, $v0, $a1
    pnor    $14, $zero, $zero
    psrlh   $14, $14, 15
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    addiu   $v0, $v0, 16
    addiu   $v1, $v1, -1
    qfsrv   $9, $10, $9
    pextlb  $9, $zero, $9
    beq     $v1, $zero, 2f
    addiu   $a3, $a3, 1
1:
    lq      $10,   0($v0)
    lq      $11, 384($v0)
    ld      $15,   0($a0)
    addiu   $v0, $v0, 16
    addiu   $v1, $v1, -1
    addiu   $13, $13, -1
    qfsrv   $10, $11, $10
    pextlb  $10, $zero, $10
    pextlb  $15, $zero, $15
    paddh   $11, $10, $9
    paddh   $11, $11, $14
    por     $9, $zero, $10
    psrlh   $11, $11, 1
    paddh   $11, $11, $15
    paddh   $11, $11, $14
    psrlh   $11, $11, 1
    ppacb   $11, $zero, $11
    beq     $13, $zero, 3f
    sd      $11, 0($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
2:
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
3:
    jr      $ra

DSP_AvgPixels8XY_16:
    addiu   $v0, $zero, 16
    addiu   $15, $zero, 8
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
    pnor    $t8, $zero, $zero
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    mtsab   $a2, 0
    psrlh   $t8, $t8, 15
    psllh   $t9, $t8, 1
    qfsrv   $9, $10, $9
    addiu   $v1, $v1, -1
    addiu   $v0, $v0, 16
    pextlb  $10, $zero, $9
    mtsab   $zero, 1
    qfsrv   $9, $9, $9
    pextlb  $9, $zero, $9
    paddh   $9, $9, $10
    beq     $v1, $zero, 2f
    addiu   $a3, $a3, 1
1:
    lq      $10,   0($v0)
    lq      $11, 384($v0)
    ld      $13,   0($a0)
    addiu   $v0, $v0, 16
    mtsab   $a2, 0
    qfsrv   $10, $11, $10
    addiu   $v1, $v1, -1
    addiu   $15, $15, -1
    pextlb  $11, $zero, $10
    pextlb  $13, $zero, $13
    mtsab   $zero, 1
    qfsrv   $10, $10, $10
    pextlb  $10, $zero, $10
    paddh   $11, $11, $10
    paddh   $12, $11, $9
    por     $9, $zero, $11
    paddh   $12, $12, $t9
    psrlh   $12, $12, 2
    paddh   $12, $12, $13
    paddh   $12, $12, $t8
    psrlh   $12, $12, 1
    ppacb   $12, $zero, $12
    beq     $15, $zero, 3f
    sd      $12, 0($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
2:
    addu    $v1, $zero, $a3
    addu    $v0, $a1, $8
    bgtzl   $v1, 1b
    addu    $a3, $zero, $zero
3:
    jr      $ra
    nop
