/*
#     ___  _ _      ___
#    |    | | |    |
# ___|    |   | ___|    PS2DEV Open Source Project.
#----------------------------------------------------------
# (c) 2006 Eugene Plotnikov <e-plotnikov@operamail.com>
# Licenced under Academic Free License version 2.0
# Review ps2sdk README & LICENSE files for further details.
#
*/

#define ABI_EABI64
#include <as_reg_compat.h>
#undef at

.text

.set noat
.set volatile
.set noreorder
.set nomacro

.globl DSP_PutQPel16MC10
.globl DSP_PutQPel16MC20
.globl DSP_PutQPel16MC30
.globl DSP_PutQPel16MC01
.globl DSP_PutQPel16MC11
.globl DSP_PutQPel16MC21
.globl DSP_PutQPel16MC31
.globl DSP_PutQPel16MC02
.globl DSP_PutQPel16MC12
.globl DSP_PutQPel16MC22
.globl DSP_PutQPel16MC32
.globl DSP_PutQPel16MC03
.globl DSP_PutQPel16MC13
.globl DSP_PutQPel16MC23
.globl DSP_PutQPel16MC33
.globl DSP_PutNoRndQPel16MC10
.globl DSP_PutNoRndQPel16MC20
.globl DSP_PutNoRndQPel16MC30
.globl DSP_PutNoRndQPel16MC01
.globl DSP_PutNoRndQPel16MC11
.globl DSP_PutNoRndQPel16MC21
.globl DSP_PutNoRndQPel16MC31
.globl DSP_PutNoRndQPel16MC02
.globl DSP_PutNoRndQPel16MC12
.globl DSP_PutNoRndQPel16MC22
.globl DSP_PutNoRndQPel16MC32
.globl DSP_PutNoRndQPel16MC03
.globl DSP_PutNoRndQPel16MC13
.globl DSP_PutNoRndQPel16MC23
.globl DSP_PutNoRndQPel16MC33
.globl DSP_PutQPel816MC10
.globl DSP_PutQPel816MC20
.globl DSP_PutQPel816MC30
.globl DSP_PutQPel816MC01
.globl DSP_PutQPel816MC11
.globl DSP_PutQPel816MC21
.globl DSP_PutQPel816MC31
.globl DSP_PutQPel816MC02
.globl DSP_PutQPel816MC12
.globl DSP_PutQPel816MC22
.globl DSP_PutQPel816MC32
.globl DSP_PutQPel816MC03
.globl DSP_PutQPel816MC13
.globl DSP_PutQPel816MC23
.globl DSP_PutQPel816MC33
.globl DSP_PutNoRndQPel816MC10
.globl DSP_PutNoRndQPel816MC20
.globl DSP_PutNoRndQPel816MC30
.globl DSP_PutNoRndQPel816MC01
.globl DSP_PutNoRndQPel816MC11
.globl DSP_PutNoRndQPel816MC21
.globl DSP_PutNoRndQPel816MC31
.globl DSP_PutNoRndQPel816MC02
.globl DSP_PutNoRndQPel816MC12
.globl DSP_PutNoRndQPel816MC22
.globl DSP_PutNoRndQPel816MC32
.globl DSP_PutNoRndQPel816MC03
.globl DSP_PutNoRndQPel816MC13
.globl DSP_PutNoRndQPel816MC23
.globl DSP_PutNoRndQPel816MC33
.globl DSP_AvgQPel16MC10
.globl DSP_AvgQPel16MC20
.globl DSP_AvgQPel16MC30
.globl DSP_AvgQPel16MC01
.globl DSP_AvgQPel16MC11
.globl DSP_AvgQPel16MC21
.globl DSP_AvgQPel16MC31
.globl DSP_AvgQPel16MC02
.globl DSP_AvgQPel16MC12
.globl DSP_AvgQPel16MC22
.globl DSP_AvgQPel16MC32
.globl DSP_AvgQPel16MC03
.globl DSP_AvgQPel16MC13
.globl DSP_AvgQPel16MC23
.globl DSP_AvgQPel16MC33
.globl DSP_AvgQPel816MC10
.globl DSP_AvgQPel816MC20
.globl DSP_AvgQPel816MC30
.globl DSP_AvgQPel816MC01
.globl DSP_AvgQPel816MC11
.globl DSP_AvgQPel816MC21
.globl DSP_AvgQPel816MC31
.globl DSP_AvgQPel816MC02
.globl DSP_AvgQPel816MC12
.globl DSP_AvgQPel816MC22
.globl DSP_AvgQPel816MC32
.globl DSP_AvgQPel816MC03
.globl DSP_AvgQPel816MC13
.globl DSP_AvgQPel816MC23
.globl DSP_AvgQPel816MC33

_copy16:
    lui     $9, 0x7000
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    mtsab   $a2, 0
    lq      $14, 0x220($9)
    lq      $15, 0x230($9)
    lq      $t8, 0x250($9)
    lq      $13, 0x260($9)
    addu    $v0, $v0, $a1
    addiu   $12, $zero, 17
    addiu   $at, $zero, 1
    psrlh   $t9, $t8, 1
1:
    lq      $10,   0($v0)
    lq      $11, 384($v0)
    addiu   $12, $12, -1
    addiu   $v0, $v0, 16
    qfsrv   $10, $11, $10
    addiu   $v1, $v1, -1
    beq     $12, $zero, 2f
    sq      $10,  0($9)
    bgtz    $v1, 1b
    addiu   $9, $9, 16
    addu    $v0, $a1, $8
    addu    $v1, $zero, $a3
    beq     $zero, $zero, 1b
    addu    $v1, $v1, $at
2:
    jr      $ra
    addiu   $v0, $9, -256

_put_qpel16:
    addiu   $v1, $zero, 8
    pnor    $t9, $zero, $zero
    psrlh   $t9, $t9, 15
1:
    lq      $8,  0($a1)
    lq      $9, 16($a1)
    lq      $10,  0($a2)
    lq      $11, 16($a2)
    addiu   $v1, $v1, -1
    addiu   $a1, $a1, 32
    addiu   $a2, $a2, 32
    pextub  $12, $zero, $8
    pextlb  $8, $zero, $8
    pextub  $13, $zero, $9
    pextlb  $9, $zero, $9
    pextub  $14, $zero, $10
    pextlb  $10, $zero, $10
    pextub  $15, $zero, $11
    pextlb  $11, $zero, $11
    paddh   $8, $8, $10
    paddh   $12, $12, $14
    paddh   $9, $9, $11
    paddh   $13, $13, $15
    paddh   $8, $8, $t9
    paddh   $12, $12, $t9
    paddh   $9, $9, $t9
    paddh   $13, $13, $t9
    psrlh   $8, $8, 1
    psrlh   $12, $12, 1
    psrlh   $9, $9, 1
    psrlh   $13, $13, 1
    ppacb   $8, $12, $8
    ppacb   $9, $13, $9
    sq      $8,  0($a0)
    sq      $9, 16($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 32
    beq     $s1, $zero, 2f
    nop
    lq      $8, 0($a1)
    lq      $9, 0($a2)
    pextub  $10, $zero, $8
    pextlb  $8, $zero, $8
    pextub  $11, $zero, $9
    pextlb  $9, $zero, $9
    paddh   $8, $8, $9
    paddh   $10, $10, $11
    paddh   $8, $8, $t9
    paddh   $10, $10, $t9
    psrlh   $8, $8, 1
    psrlh   $10, $10, 1
    ppacb   $8, $10, $8
    sq      $8, 0($a0)
2:
    jr      $ra
    nop

_put_qpel16_h_lowpass:
    lui     $v0, 0x7000
    lq      $14, 0x220($v0)
    lq      $t8, 0x250($v0)
    lq      $s0, 0x270($v0)
    psrlh   $t9, $t8, 1
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
1:
    lq      $9,   0($v0)
    lq      $10, 384($v0)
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
    addiu   $v0, $v0, 16
    mtsah   $zero, 1
    paddh   $13, $9, $11
    pmulth  $zero, $13, $14
    qfsrv   $at, $12, $11
    pmsubh  $zero, $at, $t8
    pcpyh   $13, $9
    pcpyld  $13, $13, $13
    mtsah   $zero, -1
    qfsrv   $13, $9, $13
    pmsubh  $zero, $13, $t8
    pcpyh   $at, $11
    pcpyld  $at, $at, $at
    qfsrv   $at, $13, $at
    pmaddh  $zero, $at, $t9
    srl     $13, $11, 16
    pcpyh   $13, $13
    pcpyld  $13, $13, $13
    qfsrv   $at, $at, $13
    pmsubh  $zero, $at, $s0
    pnor    $13, $zero, $zero
    paddh   $zero, $zero, $zero
    mtsah   $zero, 3
    qfsrv   $at, $10, $9
    pmaddh  $zero, $at, $t9
    psrlh   $13, $13, 8
    pmaddh  $zero, $15, $s0
    mtsah   $zero, 4
    qfsrv   $at, $10, $9
    pmsubh  $zero, $at, $s0
    paddh   $9, $10, $12
    pmfhl.lh    $at
    pmulth  $zero, $9, $14
    mtsah   $zero, 6
    psrah   $at, $at, 5
    pminh   $at, $13, $at
    qfsrv   $13, $12, $11
    pmaxh   $at, $zero, $at
    ppacb   $at, $zero, $at
    sd      $at, 0($a0)
    mtsah   $zero, 1
    pmsubh  $zero, $13, $t8
    prevh   $at, $12
    pcpyud  $at, $at, $at
    qfsrv   $13, $at, $12
    pmsubh  $zero, $13, $t8
    qfsrv   $at, $at, $at
    qfsrv   $13, $at, $13
    pmaddh  $zero, $13, $t9
    qfsrv   $at, $at, $at
    qfsrv   $13, $at, $13
    pmsubh  $zero, $13, $s0
    pcpyud  $at, $11, $zero
    pmaddh  $zero, $15, $s0
    pcpyld  $at, $12, $at
    pcpyud  $12, $12, $zero
    pmsubh  $zero, $at, $s0
    qfsrv   $at, $12, $at
    pmaddh  $zero, $at, $t9
    pnor    $13, $zero, $13
    psrlh   $13, $13, 8
    pmfhl.lh    $at
    psrah   $at, $at, 5
    pminh   $at, $13, $at
    pmaxh   $at, $zero, $at
    ppacb   $at, $zero, $at
    sd      $at, 8($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
    addu    $v0, $a1, $8
    addu    $v1, $zero, $a3
    addu    $v1, $v1, $s1
    addu    $a3, $zero, $zero
    bgtz    $v1, 1b
    addu    $s1, $zero, $zero
    jr      $ra
    nop

_put_qpel16_h_lowpass_copy:
    lui     $v0, 0x7000
    lq      $14, 0x220($v0)
    lq      $t8, 0x250($v0)
    lq      $s0, 0x270($v0)
    psrlh   $t9, $t8, 1
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
1:
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    mtsab   $a2, 0
    qfsrv   $11, $10, $9
    qfsrv   $12, $9, $10
    pextlb  $9, $zero, $11
    addiu   $v1, $v1, -1
    sq      $11, 0($s2)
    pextub  $10, $zero, $11
    mtsab   $zero, 1
    qfsrv   $12, $12, $11
    pextlb  $11, $zero, $12
    pextub  $12, $zero, $12
    addiu   $v0, $v0, 16
    mtsah   $zero, 1
    paddh   $13, $9, $11
    pmulth  $zero, $13, $14
    qfsrv   $at, $12, $11
    pmsubh  $zero, $at, $t8
    pcpyh   $13, $9
    pcpyld  $13, $13, $13
    mtsah   $zero, -1
    qfsrv   $13, $9, $13
    pmsubh  $zero, $13, $t8
    pcpyh   $at, $11
    pcpyld  $at, $at, $at
    qfsrv   $at, $13, $at
    pmaddh  $zero, $at, $t9
    srl     $13, $11, 16
    pcpyh   $13, $13
    pcpyld  $13, $13, $13
    qfsrv   $at, $at, $13
    pmsubh  $zero, $at, $s0
    pnor    $13, $zero, $zero
    paddh   $zero, $zero, $zero
    mtsah   $zero, 3
    qfsrv   $at, $10, $9
    pmaddh  $zero, $at, $t9
    psrlh   $13, $13, 8
    pmaddh  $zero, $15, $s0
    mtsah   $zero, 4
    qfsrv   $at, $10, $9
    pmsubh  $zero, $at, $s0
    paddh   $9, $10, $12
    pmfhl.lh    $at
    pmulth  $zero, $9, $14
    mtsah   $zero, 6
    psrah   $at, $at, 5
    pminh   $at, $13, $at
    qfsrv   $13, $12, $11
    pmaxh   $at, $zero, $at
    ppacb   $at, $zero, $at
    sd      $at, 0($a0)
    mtsah   $zero, 1
    pmsubh  $zero, $13, $t8
    prevh   $at, $12
    pcpyud  $at, $at, $at
    qfsrv   $13, $at, $12
    pmsubh  $zero, $13, $t8
    qfsrv   $at, $at, $at
    qfsrv   $13, $at, $13
    pmaddh  $zero, $13, $t9
    qfsrv   $at, $at, $at
    qfsrv   $13, $at, $13
    pmsubh  $zero, $13, $s0
    addiu   $s2, $s2, 16
    pmaddh  $zero, $15, $s0
    pcpyud  $at, $11, $zero
    pcpyld  $at, $12, $at
    pcpyud  $12, $12, $zero
    pmsubh  $zero, $at, $s0
    qfsrv   $at, $12, $at
    pmaddh  $zero, $at, $t9
    pnor    $13, $zero, $13
    psrlh   $13, $13, 8
    pmfhl.lh    $at
    psrah   $at, $at, 5
    pminh   $at, $13, $at
    pmaxh   $at, $zero, $at
    ppacb   $at, $zero, $at
    sd      $at, 8($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
    addu    $v0, $a1, $8
    addu    $v1, $zero, $a3
    addu    $v1, $v1, $s1
    addu    $a3, $zero, $zero
    bgtz    $v1, 1b
    addu    $s1, $zero, $zero
    jr      $ra
    nop

_put_qpel16_h_lowpass_copy_x:
    lui     $v0, 0x7000
    lq      $14, 0x220($v0)
    lq      $t8, 0x250($v0)
    lq      $s0, 0x270($v0)
    psrlh   $t9, $t8, 1
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
1:
    lq      $9,   0($v0)
    lq      $10, 384($v0)
    mtsab   $a2, 0
    qfsrv   $11, $10, $9
    qfsrv   $12, $9, $10
    pextlb  $9, $zero, $11
    addiu   $v1, $v1, -1
    pextub  $10, $zero, $11
    mtsab   $zero, 1
    qfsrv   $12, $12, $11
    pextlb  $11, $zero, $12
    sq      $12, 0($s2)
    pextub  $12, $zero, $12
    addiu   $v0, $v0, 16
    mtsah   $zero, 1
    paddh   $13, $9, $11
    pmulth  $zero, $13, $14
    qfsrv   $at, $12, $11
    pmsubh  $zero, $at, $t8
    pcpyh   $13, $9
    pcpyld  $13, $13, $13
    mtsah   $zero, -1
    qfsrv   $13, $9, $13
    pmsubh  $zero, $13, $t8
    pcpyh   $at, $11
    pcpyld  $at, $at, $at
    qfsrv   $at, $13, $at
    pmaddh  $zero, $at, $t9
    srl     $13, $11, 16
    pcpyh   $13, $13
    pcpyld  $13, $13, $13
    qfsrv   $at, $at, $13
    pmsubh  $zero, $at, $s0
    pnor    $13, $zero, $zero
    paddh   $zero, $zero, $zero
    mtsah   $zero, 3
    qfsrv   $at, $10, $9
    pmaddh  $zero, $at, $t9
    psrlh   $13, $13, 8
    pmaddh  $zero, $15, $s0
    mtsah   $zero, 4
    qfsrv   $at, $10, $9
    pmsubh  $zero, $at, $s0
    paddh   $9, $10, $12
    pmfhl.lh    $at
    pmulth  $zero, $9, $14
    mtsah   $zero, 6
    psrah   $at, $at, 5
    pminh   $at, $13, $at
    qfsrv   $13, $12, $11
    pmaxh   $at, $zero, $at
    ppacb   $at, $zero, $at
    sd      $at, 0($a0)
    mtsah   $zero, 1
    pmsubh  $zero, $13, $t8
    prevh   $at, $12
    pcpyud  $at, $at, $at
    qfsrv   $13, $at, $12
    pmsubh  $zero, $13, $t8
    qfsrv   $at, $at, $at
    qfsrv   $13, $at, $13
    pmaddh  $zero, $13, $t9
    qfsrv   $at, $at, $at
    qfsrv   $13, $at, $13
    pmsubh  $zero, $13, $s0
    addiu   $s2, $s2, 16
    pmaddh  $zero, $15, $s0
    pcpyud  $at, $11, $zero
    pcpyld  $at, $12, $at
    pcpyud  $12, $12, $zero
    pmsubh  $zero, $at, $s0
    qfsrv   $at, $12, $at
    pmaddh  $zero, $at, $t9
    pnor    $13, $zero, $13
    psrlh   $13, $13, 8
    pmfhl.lh    $at
    psrah   $at, $at, 5
    pminh   $at, $13, $at
    pmaxh   $at, $zero, $at
    ppacb   $at, $zero, $at
    sd      $at, 8($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
    addu    $v0, $a1, $8
    addu    $v1, $zero, $a3
    addu    $v1, $v1, $s1
    addu    $a3, $zero, $zero
    bgtz    $v1, 1b
    addu    $s1, $zero, $zero
    jr      $ra
    nop

_put_qpel16_v_lowpass:
    ld      $a1,  0($v0)
    ld      $a2, 16($v0)
    ld      $a3, 32($v0)
    ld      $at, 48($v0)
    ld      $v1, 64($v0)
    pextlb  $a1, $zero, $a1
    pextlb  $a2, $zero, $a2
    pextlb  $a3, $zero, $a3
    pextlb  $at, $zero, $at
    pextlb  $v1, $zero, $v1
    paddh   $8, $a1, $a2
    pmulth  $zero, $8, $14
    paddh   $9, $a1, $a3
    paddh   $10, $a2, $at
    pmfhl.lh    $8
    pmulth  $zero, $9, $t8
    paddh   $8, $8, $15
    paddh   $9, $a3, $v1
    pmfhl.lh    $11
    pmulth  $zero, $10, $t9
    psubh   $8, $8, $11
    paddh   $11, $a2, $a3
    psubh   $8, $8, $9
    pmfhl.lh    $9
    pmulth  $zero, $11, $14
    paddh   $11, $a1, $at
    paddh   $8, $8, $9
    psrah   $8, $8, 5
    pminh   $8, $13, $8
    pmfhl.lh    $10
    ld      $12, 80($v0)
    pmulth  $zero, $11, $t8
    paddh   $10, $10, $15
    paddh   $11, $a1, $v1
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    pextlb  $12, $zero, $12
    sd      $8, 0($a0)
    pmfhl.lh    $8
    pmulth  $zero, $11, $t9
    paddh   $11, $a2, $12
    psubh   $8, $10, $8
    psubh   $8, $8, $11
    pmfhl.lh    $9
    paddh   $8, $8, $9
    paddh   $9, $a3, $at
    psrah   $8, $8, 5
    pmulth  $zero, $9, $14
    paddh   $9, $a2, $v1
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    pmfhl.lh    $10
    pmulth  $zero, $9, $t8
    paddh   $10, $10, $15
    paddh   $11, $a1, $12
    sd      $8, 16($a0)
    pmfhl.lh    $8
    pmulth  $zero, $11, $t9
    ld      $9, 96($v0)
    psubh   $8, $10, $8
    pextlb  $9, $zero, $9
    paddh   $10, $9, $a1
    psubh   $8, $8, $10
    pmfhl.lh    $10
    paddh   $8, $8, $10
    paddh   $10, $at, $v1
    pmulth  $zero, $10, $14
    paddh   $10, $a3, $12
    psrah   $8, $8, 5
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $10, $t8
    paddh   $10, $a2, $9
    ppacb   $8, $zero, $8
    sd      $8, 32($a0)
    paddh   $8, $11, $15
    pmfhl.lh    $11
    pmulth  $zero, $10, $t9
    ld      $10, 112($v0)
    psubh   $8, $8, $11
    pextlb  $10, $zero, $10
    paddh   $11, $a1, $10
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $a1, $v1, $12
    psrah   $8, $8, 5
    pmulth  $zero, $a1, $14
    paddh   $a1, $at, $9
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $a1, $t8
    sd      $8, 48($a0)
    paddh   $8, $11, $15
    paddh   $a1, $a3, $10
    pmfhl.lh    $11
    pmulth  $zero, $a1, $t9
    ld      $a1, 128($v0)
    psubh   $8, $8, $11
    pextlb  $a1, $zero, $a1
    paddh   $11, $a2, $a1
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $12, $9
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    paddh   $a2, $v1, $10
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $a2, $t8
    sd      $8, 64($a0)
    paddh   $8, $11, $15
    paddh   $a2, $at, $a1
    pmfhl.lh    $11
    pmulth  $zero, $a2, $t9
    ld      $a2, 144($v0)
    psubh   $8, $8, $11
    pextlb  $a2, $zero, $a2
    paddh   $11, $a3, $a2
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $9, $10
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    paddh   $a3, $12, $a1
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $a3, $t8
    sd      $8, 80($a0)
    paddh   $8, $11, $15
    paddh   $a3, $v1, $a2
    pmfhl.lh    $11
    pmulth  $zero, $a3, $t9
    ld      $a3, 160($v0)
    psubh   $8, $8, $11
    pextlb  $a3, $zero, $a3
    paddh   $11, $at, $a3
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $10, $a1
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    paddh   $at, $9, $a2
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $at, $t8
    sd      $8, 96($a0)
    paddh   $8, $11, $15
    paddh   $at, $12, $a3
    pmfhl.lh    $11
    pmulth  $zero, $at, $t9
    ld      $at, 176($v0)
    psubh   $8, $8, $11
    pextlb  $at, $zero, $at
    paddh   $11, $v1, $at
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $a1, $a2
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    paddh   $v1, $10, $a3
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $v1, $t8
    sd      $8, 112($a0)
    paddh   $8, $11, $15
    paddh   $v1, $9, $at
    pmfhl.lh    $11
    pmulth  $zero, $v1, $t9
    ld      $v1, 192($v0)
    psubh   $8, $8, $11
    pextlb  $v1, $zero, $v1
    paddh   $11, $12, $v1
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $a2, $a3
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    paddh   $12, $a1, $at
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $12, $t8
    sd      $8, 128($a0)
    paddh   $8, $11, $15
    paddh   $12, $10, $v1
    pmfhl.lh    $11
    pmulth  $zero, $12, $t9
    ld      $12, 208($v0)
    psubh   $8, $8, $11
    pextlb  $12, $zero, $12
    paddh   $11, $9, $12
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $a3, $at
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    paddh   $9, $a2, $v1
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $9, $t8
    sd      $8, 144($a0)
    paddh   $8, $11, $15
    paddh   $9, $a1, $12
    pmfhl.lh    $11
    pmulth  $zero, $9, $t9
    ld      $9, 224($v0)
    psubh   $8, $8, $11
    pextlb  $9, $zero, $9
    paddh   $11, $10, $9
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $at, $v1
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    paddh   $10, $a3, $12
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $10, $t8
    sd      $8, 160($a0)
    paddh   $8, $11, $15
    paddh   $10, $a2, $9
    pmfhl.lh    $11
    pmulth  $zero, $10, $t9
    ld      $10, 240($v0)
    psubh   $8, $8, $11
    pextlb  $10, $zero, $10
    paddh   $11, $a1, $10
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $v1, $12
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    paddh   $a1, $at, $9
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    ppacb   $8, $8, $8
    pmfhl.lh    $11
    pmulth  $zero, $a1, $t8
    sd      $8, 176($a0)
    paddh   $8, $11, $15
    paddh   $a1, $a3, $10
    pmfhl.lh    $11
    pmulth  $zero, $a1, $t9
    ld      $a1, 256($v0)
    psubh   $8, $8, $11
    pextlb  $a1, $zero, $a1
    paddh   $11, $a2, $a1
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $12, $9
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    paddh   $a2, $v1, $10
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $a2, $t8
    sd      $8, 192($a0)
    paddh   $8, $11, $15
    paddh   $a2, $at, $a1
    pmfhl.lh    $11
    pmulth  $zero, $a2, $t9
    psubh   $8, $8, $11
    paddh   $11, $a3, $a1
    psubh   $8, $8, $11
    paddh   $a2, $9, $10
    pmfhl.lh    $11
    pmulth  $zero, $a2, $14
    paddh   $8, $8, $11
    paddh   $a3, $12, $a1
    psrah   $8, $8, 5
    pminh   $8, $13, $8
    pmfhl.lh    $11
    pmulth  $zero, $a3, $t8
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    sd      $8, 208($a0)
    paddh   $8, $11, $15
    paddh   $a2, $v1, $a1
    pmfhl.lh    $11
    pmulth  $zero, $a2, $t9
    psubh   $8, $8, $11
    psubh   $8, $8, $at
    psubh   $8, $8, $10
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $at, $10, $a1
    psrah   $8, $8, 5
    pmulth  $zero, $at, $14
    paddh   $a2, $9, $a1
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $a2, $t8
    sd      $8, 224($a0)
    paddh   $8, $11, $15
    paddh   $11, $12, $10
    psubh   $8, $8, $v1
    pmfhl.lh    $at
    pmulth  $zero, $11, $t9
    psubh   $8, $8, $9
    psubh   $8, $8, $at
    pmfhl.lh    $11
    paddh   $8, $8, $11
    psrah   $8, $8, 5
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    sd      $8, 240($a0)
    addiu   $a0, $a0, 8
    jr      $ra
    addiu   $v0, $v0, 8

_avg_qpel16:
    addiu   $v1, $zero, 8
    pnor    $t9, $zero, $zero
    psrlh   $t9, $t9, 15
1:
    lq      $8,  0($a1)
    lq      $9, 16($a1)
    lq      $10,  0($a2)
    lq      $11, 16($a2)
    lq      $t8,  0($a0)
    lq      $v0, 16($a0)
    addiu   $v1, $v1, -1
    addiu   $a1, $a1, 32
    addiu   $a2, $a2, 32
    pextub  $12, $zero, $8
    pextlb  $8, $zero, $8
    pextub  $13, $zero, $9
    pextlb  $9, $zero, $9
    pextub  $14, $zero, $10
    pextlb  $10, $zero, $10
    pextub  $15, $zero, $11
    pextlb  $11, $zero, $11
    paddh   $8, $8, $10
    paddh   $12, $12, $14
    paddh   $9, $9, $11
    paddh   $13, $13, $15
    paddh   $8, $8, $t9
    paddh   $12, $12, $t9
    paddh   $9, $9, $t9
    paddh   $13, $13, $t9
    psrlh   $8, $8, 1
    psrlh   $12, $12, 1
    psrlh   $9, $9, 1
    psrlh   $13, $13, 1
    pextub  $10, $zero, $t8
    pextlb  $t8, $zero, $t8
    pextub  $11, $zero, $v0
    pextlb  $v0, $zero, $v0
    paddh   $8, $8, $t8
    paddh   $12, $12, $10
    paddh   $9, $9, $v0
    paddh   $13, $13, $11
    paddh   $8, $8, $t9
    paddh   $12, $12, $t9
    paddh   $9, $9, $t9
    paddh   $13, $13, $t9
    psrlh   $8, $8, 1
    psrlh   $12, $12, 1
    psrlh   $9, $9, 1
    psrlh   $13, $13, 1
    ppacb   $8, $12, $8
    ppacb   $9, $13, $9
    sq      $8,  0($a0)
    sq      $9, 16($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 32
    jr      $ra
    nop

_avg_qpel16_h_lowpass:
    lui     $v0, 0x7000
    lq      $14, 0x220($v0)
    lq      $15, 0x230($v0)
    lq      $t8, 0x250($v0)
    lq      $s0, 0x270($v0)
    psrlh   $t9, $t8, 1
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
1:
    lq      $9,   0($v0)
    lq      $10, 384($v0)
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
    addiu   $v0, $v0, 16
    mtsah   $zero, 1
    paddh   $13, $9, $11
    pmulth  $zero, $13, $14
    qfsrv   $at, $12, $11
    pmsubh  $zero, $at, $t8
    pcpyh   $13, $9
    pcpyld  $13, $13, $13
    mtsah   $zero, -1
    qfsrv   $13, $9, $13
    pmsubh  $zero, $13, $t8
    pcpyh   $at, $11
    pcpyld  $at, $at, $at
    qfsrv   $at, $13, $at
    pmaddh  $zero, $at, $t9
    srl     $13, $11, 16
    pcpyh   $13, $13
    pcpyld  $13, $13, $13
    qfsrv   $at, $at, $13
    pmsubh  $zero, $at, $s0
    pnor    $13, $zero, $zero
    paddh   $zero, $zero, $zero
    mtsah   $zero, 3
    qfsrv   $at, $10, $9
    pmaddh  $zero, $at, $t9
    psrlh   $13, $13, 8
    pmaddh  $zero, $15, $s0
    mtsah   $zero, 4
    qfsrv   $at, $10, $9
    pmsubh  $zero, $at, $s0
    paddh   $9, $10, $12
    pmfhl.lh    $at
    pmulth  $zero, $9, $14
    ld      $9, 0($a0)
    mtsah   $zero, 6
    psrah   $at, $at, 5
    pminh   $at, $13, $at
    qfsrv   $13, $12, $11
    pextlb  $9, $zero, $9
    pmaxh   $at, $zero, $at
    paddh   $at, $at, $9
    paddh   $at, $at, $s0
    psrlh   $at, $at, 1
    ppacb   $at, $zero, $at
    sd      $at, 0($a0)
    mtsah   $zero, 1
    pmsubh  $zero, $13, $t8
    prevh   $at, $12
    pcpyud  $at, $at, $at
    qfsrv   $13, $at, $12
    pmsubh  $zero, $13, $t8
    qfsrv   $at, $at, $at
    qfsrv   $13, $at, $13
    pmaddh  $zero, $13, $t9
    qfsrv   $at, $at, $at
    qfsrv   $13, $at, $13
    pmsubh  $zero, $13, $s0
    ld      $9, 8($a0)
    pmaddh  $zero, $15, $s0
    pcpyud  $at, $11, $zero
    pcpyld  $at, $12, $at
    pcpyud  $12, $12, $zero
    pmsubh  $zero, $at, $s0
    qfsrv   $at, $12, $at
    pmaddh  $zero, $at, $t9
    pnor    $13, $zero, $13
    pextlb  $9, $zero, $9
    psrlh   $13, $13, 8
    pmfhl.lh    $at
    psrah   $at, $at, 5
    pminh   $at, $13, $at
    pmaxh   $at, $zero, $at
    paddh   $at, $at, $9
    paddh   $at, $at, $s0
    psrlh   $at, $at, 1
    ppacb   $at, $zero, $at
    sd      $at, 8($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
    addu    $v0, $a1, $8
    addu    $v1, $zero, $a3
    addu    $v1, $v1, $s1
    addu    $a3, $zero, $zero
    bgtz    $v1, 1b
    addu    $s1, $zero, $zero
    jr      $ra
    nop

_avg_qpel16_v_lowpass:
    ld      $a1,  0($v0)
    ld      $a2, 16($v0)
    ld      $a3, 32($v0)
    ld      $at, 48($v0)
    ld      $v1, 64($v0)
    pextlb  $a1, $zero, $a1
    pextlb  $a2, $zero, $a2
    pextlb  $a3, $zero, $a3
    pextlb  $at, $zero, $at
    pextlb  $v1, $zero, $v1
    paddh   $8, $a1, $a2
    pmulth  $zero, $8, $14
    paddh   $9, $a1, $a3
    paddh   $10, $a2, $at
    pmfhl.lh    $8
    pmulth  $zero, $9, $t8
    paddh   $8, $8, $15
    paddh   $9, $a3, $v1
    pmfhl.lh     $11
    pmulth  $zero, $10, $t9
    psubh   $8, $8, $11
    paddh   $11, $a2, $a3
    psubh   $8, $8, $9
    pmfhl.lh    $9
    pmulth  $zero, $11, $14
    paddh   $11, $a1, $at
    paddh   $8, $8, $9
    psrah   $8, $8, 5
    pminh   $8, $13, $8
    pmfhl.lh    $10
    ld      $12, 80($v0)
    ld      $9,  0($a0)
    pmulth  $zero, $11, $t8
    paddh   $10, $10, $15
    paddh   $11, $a1, $v1
    pextlb  $9, $zero, $9
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $9
    paddh   $8, $8, $s0
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    pextlb  $12, $zero, $12
    sd      $8, 0($a0)
    pmfhl.lh    $8
    pmulth  $zero, $11, $t9
    paddh   $11, $a2, $12
    psubh   $8, $10, $8
    psubh   $8, $8, $11
    ld      $10, 16($a0)
    pmfhl.lh    $9
    paddh   $8, $8, $9
    paddh   $9, $a3, $at
    psrah   $8, $8, 5
    pmulth  $zero, $9, $14
    pextlb  $10, $zero, $10
    paddh   $9, $a2, $v1
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $10
    paddh   $8, $8, $s0
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    pmfhl.lh    $10
    pmulth  $zero, $9, $t8
    paddh   $10, $10, $15
    paddh   $11, $a1, $12
    sd      $8, 16($a0)
    pmfhl.lh    $8
    pmulth  $zero, $11, $t9
    ld      $9, 96($v0)
    psubh   $8, $10, $8
    pextlb  $9, $zero, $9
    paddh   $10, $9, $a1
    psubh   $8, $8, $10
    pmfhl.lh    $10
    paddh   $8, $8, $10
    paddh   $10, $at, $v1
    pmulth  $zero, $10, $14
    paddh   $10, $a3, $12
    psrah   $8, $8, 5
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    ld      $s1, 32($a0)
    pmfhl.lh    $11
    pmulth  $zero, $10, $t8
    pextlb  $s1, $zero, $s1
    paddh   $10, $a2, $9
    paddh   $8, $8, $s1
    paddh   $8, $8, $s0
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    sd      $8, 32($a0)
    paddh   $8, $11, $15
    pmfhl.lh    $11
    pmulth  $zero, $10, $t9
    ld      $10, 112($v0)
    psubh   $8, $8, $11
    pextlb  $10, $zero, $10
    paddh   $11, $a1, $10
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $a1, $v1, $12
    psrah   $8, $8, 5
    pmulth  $zero, $a1, $14
    ld      $s1, 48($a0)
    paddh   $a1, $at, $9
    pminh   $8, $13, $8
    pextlb  $s1, $zero, $s1
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $s1
    paddh   $8, $8, $s0
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $a1, $t8
    sd      $8, 48($a0)
    paddh   $8, $11, $15
    paddh   $a1, $a3, $10
    pmfhl.lh    $11
    pmulth  $zero, $a1, $t9
    ld      $a1, 128($v0)
    psubh   $8, $8, $11
    pextlb  $a1, $zero, $a1
    paddh   $11, $a2, $a1
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $12, $9
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    ld      $s1, 64($a0)
    paddh   $a2, $v1, $10
    pminh   $8, $13, $8
    pextlb  $s1, $zero, $s1
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $s1
    paddh   $8, $8, $s0
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $a2, $t8
    sd      $8, 64($a0)
    paddh   $8, $11, $15
    paddh   $a2, $at, $a1
    pmfhl.lh    $11
    pmulth  $zero, $a2, $t9
    ld      $a2, 144($v0)
    psubh   $8, $8, $11
    pextlb  $a2, $zero, $a2
    paddh   $11, $a3, $a2
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $9, $10
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    ld      $s1, 80($a0)
    paddh   $a3, $12, $a1
    pminh   $8, $13, $8
    pextlb  $s1, $zero, $s1
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $s1
    paddh   $8, $8, $s0
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $a3, $t8
    sd      $8, 80($a0)
    paddh   $8, $11, $15
    paddh   $a3, $v1, $a2
    pmfhl.lh    $11
    pmulth  $zero, $a3, $t9
    ld      $a3, 160($v0)
    psubh   $8, $8, $11
    pextlb  $a3, $zero, $a3
    paddh   $11, $at, $a3
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $10, $a1
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    ld      $s1, 96($a0)
    paddh   $at, $9, $a2
    pminh   $8, $13, $8
    pextlb  $s1, $zero, $s1
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $s1
    paddh   $8, $8, $s0
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $at, $t8
    sd      $8, 96($a0)
    paddh   $8, $11, $15
    paddh   $at, $12, $a3
    pmfhl.lh    $11
    pmulth  $zero, $at, $t9
    ld      $at, 176($v0)
    psubh   $8, $8, $11
    pextlb  $at, $zero, $at
    paddh   $11, $v1, $at
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $a1, $a2
    psrah   $8, $8, 5
    pmulth   $zero, $11, $14
    ld      $s1, 112($a0)
    paddh   $v1, $10, $a3
    pminh   $8, $13, $8
    pextlb  $s1, $zero, $s1
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $s1
    paddh   $8, $8, $s0
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $v1, $t8
    sd      $8, 112($a0)
    paddh   $8, $11, $15
    paddh   $v1, $9, $at
    pmfhl.lh    $11
    pmulth  $zero, $v1, $t9
    ld      $v1, 192($v0)
    psubh   $8, $8, $11
    pextlb  $v1, $zero, $v1
    paddh   $11, $12, $v1
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $a2, $a3
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    ld      $s1, 128($a0)
    paddh   $12, $a1, $at
    pminh   $8, $13, $8
    pextlb  $s1, $zero, $s1
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $s1
    paddh   $8, $8, $s0
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $12, $t8
    sd      $8, 128($a0)
    paddh   $8, $11, $15
    paddh   $12, $10, $v1
    pmfhl.lh    $11
    pmulth  $zero, $12, $t9
    ld      $12, 208($v0)
    psubh   $8, $8, $11
    pextlb  $12, $zero, $12
    paddh   $11, $9, $12
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $a3, $at
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    ld      $s1, 144($a0)
    paddh   $9, $a2, $v1
    pminh   $8, $13, $8
    pextlb  $s1, $zero, $s1
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $s1
    paddh   $8, $8, $s0
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $9, $t8
    sd      $8, 144($a0)
    paddh   $8, $11, $15
    paddh   $9, $a1, $12
    pmfhl.lh    $11
    pmulth  $zero, $9, $t9
    ld      $9, 224($v0)
    psubh   $8, $8, $11
    pextlb  $9, $zero, $9
    paddh   $11, $10, $9
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $at, $v1
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    ld      $s1, 160($a0)
    paddh   $10, $a3, $12
    pminh   $8, $13, $8
    pextlb  $s1, $zero, $s1
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $s1
    paddh   $8, $8, $s0
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $10, $t8
    sd      $8, 160($a0)
    paddh   $8, $11, $15
    paddh   $10, $a2, $9
    pmfhl.lh    $11
    pmulth  $zero, $10, $t9
    ld      $10, 240($v0)
    psubh   $8, $8, $11
    pextlb  $10, $zero, $10
    paddh   $11, $a1, $10
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $v1, $12
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    ld      $s1, 176($a0)
    paddh   $a1, $at, $9
    pminh   $8, $13, $8
    pextlb  $s1, $zero, $s1
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $s1
    paddh   $8, $8, $s0
    psrlh   $8, $8, 1
    ppacb   $8, $8, $8
    pmfhl.lh    $11
    pmulth  $zero, $a1, $t8
    sd      $8, 176($a0)
    paddh   $8, $11, $15
    paddh   $a1, $a3, $10
    pmfhl.lh    $11
    pmulth  $zero, $a1, $t9
    ld      $a1, 256($v0)
    psubh   $8, $8, $11
    pextlb  $a1, $zero, $a1
    paddh   $11, $a2, $a1
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $12, $9
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    ld      $s1, 192($a0)
    paddh   $a2, $v1, $10
    pminh   $8, $13, $8
    pextlb  $s1, $zero, $s1
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $s1
    paddh   $8, $8, $s0
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $a2, $t8
    sd      $8, 192($a0)
    paddh   $8, $11, $15
    paddh   $a2, $at, $a1
    pmfhl.lh    $11
    pmulth  $zero, $a2, $t9
    psubh   $8, $8, $11
    paddh   $11, $a3, $a1
    psubh   $8, $8, $11
    paddh   $a2, $9, $10
    pmfhl.lh    $11
    pmulth  $zero, $a2, $14
    ld      $s1, 208($a0)
    paddh   $8, $8, $11
    paddh   $a3, $12, $a1
    pextlb  $s1, $zero, $s1
    psrah   $8, $8, 5
    pminh   $8, $13, $8
    pmfhl.lh    $11
    pmulth  $zero, $a3, $t8
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $s1
    paddh   $8, $8, $s0
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    sd      $8, 208($a0)
    paddh   $8, $11, $15
    paddh   $a2, $v1, $a1
    pmfhl.lh    $11
    pmulth  $zero, $a2, $t9
    psubh   $8, $8, $11
    psubh   $8, $8, $at
    psubh   $8, $8, $10
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $at, $10, $a1
    psrah   $8, $8, 5
    pmulth  $zero, $at, $14
    ld      $s1, 224($a0)
    paddh   $a2, $9, $a1
    pminh   $8, $13, $8
    pextlb  $s1, $zero, $s1
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $s1
    paddh   $8, $8, $s0
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $a2, $t8
    sd      $8, 224($a0)
    paddh   $8, $11, $15
    paddh   $11, $12, $10
    psubh   $8, $8, $v1
    pmfhl.lh    $at
    pmulth  $zero, $11, $t9
    psubh   $8, $8, $9
    psubh   $8, $8, $at
    ld      $s1, 240($a0)
    pmfhl.lh    $11
    paddh   $8, $8, $11
    psrah   $8, $8, 5
    pextlb  $s1, $zero, $s1
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $s1
    paddh   $8, $8, $s0
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    sd      $8, 240($a0)
    addiu   $a0, $a0, 8
    jr      $ra
    addiu   $v0, $v0, 8

_put_no_rnd_qpel16:
    addiu   $v1, $zero, 8
1:
    lq      $8,  0($a1)
    lq      $9, 16($a1)
    lq      $10,  0($a2)
    lq      $11, 16($a2)
    addiu   $v1, $v1, -1
    addiu   $a1, $a1, 32
    addiu   $a2, $a2, 32
    pextub  $12, $zero, $8
    pextlb  $8, $zero, $8
    pextub  $13, $zero, $9
    pextlb  $9, $zero, $9
    pextub  $14, $zero, $10
    pextlb  $10, $zero, $10
    pextub  $15, $zero, $11
    pextlb  $11, $zero, $11
    paddh   $8, $8, $10
    paddh   $12, $12, $14
    paddh   $9, $9, $11
    paddh   $13, $13, $15
    psrlh   $8, $8, 1
    psrlh   $12, $12, 1
    psrlh   $9, $9, 1
    psrlh   $13, $13, 1
    ppacb   $8, $12, $8
    ppacb   $9, $13, $9
    sq      $8,  0($a0)
    sq      $9, 16($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 32
    beq     $s1, $zero, 2f
    nop
    lq      $8, 0($a1)
    lq      $9, 0($a2)
    pextub  $10, $zero, $8
    pextlb  $8, $zero, $8
    pextub  $11, $zero, $9
    pextlb  $9, $zero, $9
    paddh   $8, $8, $9
    paddh   $10, $10, $11
    psrlh   $8, $8, 1
    psrlh   $10, $10, 1
    ppacb   $8, $10, $8
    sq      $8, 0($a0)
2:
    jr      $ra
    nop

_copy8_16:
    lui     $9, 0x7000
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    mtsab   $a2, 0
    lq      $14, 0x220($9)
    lq      $15, 0x230($9)
    lq      $t8, 0x250($9)
    lq      $13, 0x260($9)
    addu    $v0, $v0, $a1
    addiu   $12, $zero, 9
    psrlh   $t9, $t8, 1
1:
    lq      $10,   0($v0)
    lq      $11, 384($v0)
    addiu   $v0, $v0, 16
    addiu   $12, $12, -1
    qfsrv   $10, $11, $10
    addiu   $v1, $v1, -1
    beq     $12, $zero, 2f
    sq      $10,  0($9)
    bgtz    $v1, 1b
    addiu   $9, $9, 16
    addu    $v0, $a1, $8
    addu    $v1, $zero, $a3
    beq     $zero, $zero, 1b
    addu    $a3, $zero, $zero
2:
    jr      $ra
    addiu   $v0, $9, -128

_put_qpel8_16:
    addiu   $v1, $zero, 4
    pnor    $t9, $zero, $zero
    psrlh   $t9, $t9, 15
1:
    ld      $8,  0($a1)
    ld      $9, 16($a1)
    ld      $10,  0($a2)
    ld      $11, 16($a2)
    addiu   $v1, $v1, -1
    addiu   $a1, $a1, 32
    addiu   $a2, $a2, 32
    pextlb  $8, $zero, $8 
    pextlb  $9, $zero, $9
    pextlb  $10, $zero, $10
    pextlb  $11, $zero, $11
    paddh   $8, $8, $10
    paddh   $9, $9, $11
    paddh   $8, $8, $t9
    paddh   $9, $9, $t9
    psrlh   $8, $8, 1
    psrlh   $9, $9, 1
    ppacb   $8, $zero, $8
    ppacb   $9, $zero, $9
    sd      $8,  0($a0)
    sd      $9, 16($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 32
    beq     $s1, $zero, 2f
    nop
    ld      $8, 0($a1)
    ld      $9, 0($a2)
    pextlb  $8, $zero, $8
    pextlb  $9, $zero, $9
    paddh   $8, $8, $9
    paddh   $8, $8, $t9
    psrlh   $8, $8, 1
    ppacb   $8, $10, $8
    sd      $8, 0($a0)
2:
    jr      $ra
    nop

_put_qpel8_16_h_lowpass:
    lui     $v0, 0x7000
    lq      $14, 0x220($v0)
    lq      $t8, 0x250($v0)
    lq      $s1, 0x260($v0)
    psrlh   $t9, $t8, 1
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
    addiu   $12, $zero, 8
    addu    $12, $12, $s0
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
    paddh   $at, $11, $9
    mtsah   $zero, -1
    pmulth  $zero, $at, $14
    pcpyh   $at, $11
    pcpyld  $at, $at, $at
    qfsrv   $10, $11, $at
    prevh   $at, $9
    pcpyh   $at, $at
    pcpyud  $at, $at, $at
    mtsah   $zero, 1
    qfsrv   $13, $at, $9
    paddh   $at, $10, $13
    pmsubh  $zero, $at, $t8
    pcpyh   $at, $9
    pcpyld  $at, $at, $at
    mtsah   $zero, -1
    qfsrv   $10, $10, $at
    prevh   $at, $11
    pcpyh   $at, $at
    pcpyud  $at, $at, $at
    mtsah   $zero, 1
    qfsrv   $13, $at, $13
    paddh   $at, $10, $13
    pmaddh  $zero, $at, $t9
    prevh   $at, $13
    qfsrv   $13, $at, $13
    prevh   $at, $10
    pmfhl.lh    $9
    psubh   $9, $9, $13
    mtsah   $zero, -1
    qfsrv   $10, $10, $at
    psubh   $9, $9, $10
    paddh   $9, $9, $15
    psrah   $9, $9, 5
    pminh   $9, $s1, $9
    pmaxh   $9, $zero, $9
    ppacb   $9, $zero, $9
    beq     $12, $zero, 2f
    sd      $9, 0($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
    addu    $v0, $a1, $8
    addu    $v1, $zero, $a3
    addu    $a3, $zero, $zero
    beq     $zero, $zero, 1b
    addiu   $v1, $v1, 16
2:
    jr      $ra
    nop

_put_qpel8_16_h_lowpass_copy:
    lui     $v0, 0x7000
    lq      $14, 0x220($v0)
    lq      $t8, 0x250($v0)
    lq      $s1, 0x260($v0)
    psrlh   $t9, $t8, 1
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
    addiu   $12, $zero, 8
    addu    $12, $12, $s0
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
    sd      $11, 0($s2)
    pextlb  $11, $zero, $11
    pextlb  $9, $zero, $9
    paddh   $at, $11, $9
    mtsah   $zero, -1
    pmulth  $zero, $at, $14
    pcpyh   $at, $11
    pcpyld  $at, $at, $at
    qfsrv   $10, $11, $at
    prevh   $at, $9
    pcpyh   $at, $at
    pcpyud  $at, $at, $at
    mtsah   $zero, 1
    qfsrv   $13, $at, $9
    paddh   $at, $10, $13
    pmsubh  $zero, $at, $t8
    pcpyh   $at, $9
    pcpyld  $at, $at, $at
    mtsah   $zero, -1
    qfsrv   $10, $10, $at
    prevh   $at, $11
    pcpyh   $at, $at
    pcpyud  $at, $at, $at
    mtsah   $zero, 1
    qfsrv   $13, $at, $13
    paddh   $at, $10, $13
    pmaddh  $zero, $at, $t9
    prevh   $at, $13
    qfsrv   $13, $at, $13
    prevh   $at, $10
    addiu   $s2, $s2, 16
    pmfhl.lh    $9
    psubh   $9, $9, $13
    mtsah   $zero, -1
    qfsrv   $10, $10, $at
    psubh   $9, $9, $10
    paddh   $9, $9, $15
    psrah   $9, $9, 5
    pminh   $9, $s1, $9
    pmaxh   $9, $zero, $9
    ppacb   $9, $zero, $9
    beq     $12, $zero, 2f
    sd      $9, 0($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
    addu    $v0, $a1, $8
    addu    $v1, $zero, $a3
    addu    $a3, $zero, $zero
    beq     $zero, $zero, 1b
    addiu   $v1, $v1, 16
2:
    jr      $ra
    nop

_put_qpel8_16_h_lowpass_copy_x:
    lui     $v0, 0x7000
    lq      $14, 0x220($v0)
    lq      $t8, 0x250($v0)
    lq      $s1, 0x260($v0)
    psrlh   $t9, $t8, 1
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
    addiu   $12, $zero, 8
    addu    $12, $12, $s0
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
    sd      $9, 0($s2)
    pextlb  $9, $zero, $9
    paddh   $at, $11, $9
    mtsah   $zero, -1
    pmulth  $zero, $at, $14
    pcpyh   $at, $11
    pcpyld  $at, $at, $at
    qfsrv   $10, $11, $at
    prevh   $at, $9
    pcpyh   $at, $at
    pcpyud  $at, $at, $at
    mtsah   $zero, 1
    qfsrv   $13, $at, $9
    paddh   $at, $10, $13
    pmsubh  $zero, $at, $t8
    pcpyh   $at, $9
    pcpyld  $at, $at, $at
    mtsah   $zero, -1
    qfsrv   $10, $10, $at
    prevh   $at, $11
    pcpyh   $at, $at
    pcpyud  $at, $at, $at
    mtsah   $zero, 1
    qfsrv   $13, $at, $13
    paddh   $at, $10, $13
    pmaddh  $zero, $at, $t9
    prevh   $at, $13
    qfsrv   $13, $at, $13
    prevh   $at, $10
    addiu   $s2, $s2, 16
    pmfhl.lh    $9
    psubh   $9, $9, $13
    mtsah   $zero, -1
    qfsrv   $10, $10, $at
    psubh   $9, $9, $10
    paddh   $9, $9, $15
    psrah   $9, $9, 5
    pminh   $9, $s1, $9
    pmaxh   $9, $zero, $9
    ppacb   $9, $zero, $9
    beq     $12, $zero, 2f
    sd      $9, 0($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
    addu    $v0, $a1, $8
    addu    $v1, $zero, $a3
    addu    $a3, $zero, $zero
    beq     $zero, $zero, 1b
    addiu   $v1, $v1, 16
2:
    jr      $ra
    nop

_put_qpel8_16_v_lowpass:
    ld      $a1,  0($v0)
    ld      $a2, 16($v0)
    ld      $a3, 32($v0)
    ld      $at, 48($v0)
    ld      $v1, 64($v0)
    pextlb  $a1, $zero, $a1 
    pextlb  $a2, $zero, $a2 
    pextlb  $a3, $zero, $a3 
    pextlb  $at, $zero, $at 
    pextlb  $v1, $zero, $v1 
    paddh   $8, $a1, $a2
    pmulth  $zero, $8, $14
    paddh   $9, $a1, $a3
    paddh   $10, $a2, $at
    pmfhl.lh    $8
    pmulth  $zero, $9, $t8
    paddh   $8, $8, $15
    paddh   $9, $a3, $v1
    pmfhl.lh    $11
    pmulth  $zero, $10, $t9
    psubh   $8, $8, $11
    paddh   $11, $a2, $a3
    psubh   $8, $8, $9
    pmfhl.lh    $9
    pmulth  $zero, $11, $14
    paddh   $11, $a1, $at
    paddh   $8, $8, $9
    psrah   $8, $8, 5
    pminh   $8, $13, $8
    pmfhl.lh    $10
    ld      $12, 80($v0)
    pmulth  $zero, $11, $t8
    paddh   $10, $10, $15
    paddh   $11, $a1, $v1
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    pextlb  $12, $zero, $12
    sd      $8, 0($a0)
    pmfhl.lh    $8
    pmulth  $zero, $11, $t9
    paddh   $11, $a2, $12
    psubh   $8, $10, $8
    psubh   $8, $8, $11
    pmfhl.lh    $9
    paddh   $8, $8, $9
    paddh   $9, $a3, $at
    psrah   $8, $8, 5
    pmulth  $zero, $9, $14
    paddh   $9, $a2, $v1
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8 
    pmfhl.lh    $10
    pmulth  $zero, $9, $t8
    paddh   $10, $10, $15
    paddh   $11, $a1, $12
    sd      $8, 16($a0)
    pmfhl.lh    $8
    pmulth  $zero, $11, $t9
    ld      $9, 96($v0)
    psubh   $8, $10, $8
    pextlb  $9, $zero, $9
    paddh   $10, $9, $a1
    psubh   $8, $8, $10
    pmfhl.lh    $10
    paddh   $8, $8, $10
    paddh   $10, $at, $v1
    pmulth  $zero, $10, $14
    paddh   $10, $a3, $12
    psrah   $8, $8, 5 
    pminh   $8, $13, $8 
    pmaxh   $8, $zero, $8 
    pmfhl.lh    $11
    pmulth  $zero, $10, $t8
    paddh   $10, $a2, $9
    ppacb   $8, $zero, $8
    sd      $8, 32($a0)
    paddh   $8, $11, $15
    pmfhl.lh    $11
    pmulth  $zero, $10, $t9
    ld      $10, 112($v0)
    psubh   $8, $8, $11
    pextlb  $10, $zero, $10
    paddh   $11, $a1, $10
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $a1, $v1, $12
    psrah   $8, $8, 5
    pmulth  $zero, $a1, $14
    paddh   $a1, $at, $9
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $a1, $t8
    sd      $8, 48($a0)
    paddh   $8, $11, $15
    paddh   $a1, $a3, $10
    pmfhl.lh    $11
    pmulth  $zero, $a1, $t9
    ld      $a1, 128($v0)
    psubh   $8, $8, $11
    pextlb  $a1, $zero, $a1
    paddh   $11, $a2, $a1
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $12, $9
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    paddh   $a2, $v1, $10
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $a2, $t8
    sd      $8, 64($a0)
    paddh   $8, $11, $15
    paddh   $a2, $at, $a1
    pmfhl.lh    $11
    pmulth  $zero, $a2, $t9
    psubh   $8, $8, $11
    paddh   $11, $a3, $a1
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $9, $10
    psrah   $8, $8, 5 
    pmulth  $zero, $11, $14
    paddh   $a3, $12, $a1
    pminh   $8, $13, $8 
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $a3, $t8
    sd      $8, 80($a0)
    paddh   $8, $11, $15
    paddh   $a3, $v1, $a1
    pmfhl.lh    $11
    pmulth  $zero, $a3, $t9
    psubh   $8, $8, $11
    paddh   $11, $at, $10
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $10, $a1
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    paddh   $at, $9, $a1
    pminh   $8, $13, $8 
    pmaxh   $8, $zero, $8 
    ppacb   $8, $zero, $8 
    pmfhl.lh    $11
    pmulth  $zero, $at, $t8
    sd      $8, 96($a0)
    paddh   $8, $11, $15
    paddh   $at, $12, $10
    pmfhl.lh    $11
    pmulth  $zero, $at, $t9
    psubh   $8, $8, $11
    paddh   $11, $v1, $9
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    psrah   $8, $8, 5
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    ppacb   $8, $zero, $8
    jr      $ra
    sd      $8, 112($a0)

_avg_qpel8_16:
    addiu   $v1, $zero, 4
    pnor    $t9, $zero, $zero
    psrlh   $t9, $t9, 15
1:
    ld      $8,  0($a1)
    ld      $9, 16($a1)
    ld      $10,  0($a2)
    ld      $11, 16($a2)
    ld      $12,  0($a0)
    ld      $13, 16($a0)
    addiu   $v1, $v1, -1
    addiu   $a1, $a1, 32
    addiu   $a2, $a2, 32
    pextlb  $8, $zero, $8
    pextlb  $9, $zero, $9
    pextlb  $10, $zero, $10
    pextlb  $11, $zero, $11
    pextlb  $12, $zero, $12
    pextlb  $13, $zero, $13
    paddh   $8, $8, $10
    paddh   $9, $9, $11
    paddh   $8, $8, $t9
    paddh   $9, $9, $t9
    psrlh   $8, $8, 1
    psrlh   $9, $9, 1
    paddh   $8, $8, $12
    paddh   $9, $9, $13
    paddh   $8, $8, $t9
    paddh   $9, $9, $t9
    psrlh   $8, $8, 1
    psrlh   $9, $9, 1
    ppacb   $8, $zero, $8
    ppacb   $9, $zero, $9
    sd      $8,  0($a0)
    sd      $9, 16($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 32
    jr      $ra
    nop

_avg_qpel8_16_h_lowpass:
    lui     $v0, 0x7000
    lq      $14, 0x220($v0)
    lq      $15, 0x230($v0)
    lq      $t8, 0x250($v0)
    lq      $s1, 0x260($v0)
    psrlh   $t9, $t8, 1
    addiu   $v0, $zero, 16
    subu    $v1, $v0, $a3
    sll     $v0, $a3, 4
    addu    $v0, $v0, $a1
    addiu   $12, $zero, 8
    psrlh   $s0, $t9, 1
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
    paddh   $at, $11, $9
    mtsah   $zero, -1
    pmulth  $zero, $at, $14
    pcpyh   $at, $11
    pcpyld  $at, $at, $at
    qfsrv   $10, $11, $at
    prevh   $at, $9
    pcpyh   $at, $at
    pcpyud  $at, $at, $at
    mtsah   $zero, 1
    qfsrv   $13, $at, $9
    paddh   $at, $10, $13
    pmsubh  $zero, $at, $t8
    pcpyh   $at, $9
    pcpyld  $at, $at, $at
    mtsah   $zero, -1
    qfsrv   $10, $10, $at
    prevh   $at, $11
    pcpyh   $at, $at
    pcpyud  $at, $at, $at
    mtsah   $zero, 1
    qfsrv   $13, $at, $13
    paddh   $at, $10, $13
    pmaddh  $zero, $at, $t9
    prevh   $at, $13
    qfsrv   $13, $at, $13
    prevh   $at, $10
    pmfhl.lh    $9
    psubh   $9, $9, $13
    mtsah   $zero, -1
    qfsrv   $10, $10, $at
    psubh   $9, $9, $10
    ld      $10, 0($a0)
    paddh   $9, $9, $15
    psrah   $9, $9, 5
    pextlb  $10, $zero, $10
    pminh   $9, $s1, $9
    pmaxh   $9, $zero, $9
    paddh   $9, $9, $10
    paddh   $9, $9, $s0
    psrlh   $9, $9, 1
    ppacb   $9, $zero, $9
    beq     $12, $zero, 2f
    sd      $9, 0($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 16
    addu    $v0, $a1, $8
    addu    $v1, $zero, $a3
    addu    $a3, $zero, $zero
    beq     $zero, $zero, 1b
    addiu   $v1, $v1, 16
2:
    jr      $ra
    nop

_avg_qpel8_16_v_lowpass:
    ld      $a1,  0($v0)
    ld      $a2, 16($v0)
    ld      $a3, 32($v0)
    ld      $at, 48($v0)
    ld      $v1, 64($v0)
    pextlb  $a1, $zero, $a1
    pextlb  $a2, $zero, $a2
    pextlb  $a3, $zero, $a3
    pextlb  $at, $zero, $at
    pextlb  $v1, $zero, $v1
    paddh   $8, $a1, $a2
    pmulth  $zero, $8, $14
    paddh   $9, $a1, $a3
    paddh   $10, $a2, $at
    pmfhl.lh    $8
    pmulth  $zero, $9, $t8
    paddh   $8, $8, $15
    paddh   $9, $a3, $v1
    pmfhl.lh    $11
    pmulth  $zero, $10, $t9
    psubh   $8, $8, $11
    paddh   $11, $a2, $a3
    psubh   $8, $8, $9
    pmfhl.lh    $9
    pmulth  $zero, $11, $14
    paddh   $11, $a1, $at
    paddh   $8, $8, $9
    psrah   $8, $8, 5
    pminh   $8, $13, $8
    pmfhl.lh    $10
    ld      $12, 80($v0)
    ld      $9,  0($a0)
    pmulth  $zero, $11, $t8
    paddh   $10, $10, $15
    paddh   $11, $a1, $v1
    pextlb  $9, $zero, $9
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $9
    paddh   $8, $8, $s3
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    pextlb  $12, $zero, $12
    sd      $8, 0($a0)
    pmfhl.lh    $8
    pmulth  $zero, $11, $t9
    paddh   $11, $a2, $12
    psubh   $8, $10, $8
    psubh   $8, $8, $11
    pmfhl.lh    $9
    paddh   $8, $8, $9
    paddh   $9, $a3, $at
    psrah   $8, $8, 5
    pmulth  $zero, $9, $14
    ld      $11, 16($a0)
    paddh   $9, $a2, $v1
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    pextlb  $11, $zero, $11
    paddh   $8, $8, $11
    paddh   $8, $8, $s3
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    pmfhl.lh    $10
    pmulth  $zero, $9, $t8
    paddh   $10, $10, $15
    paddh   $11, $a1, $12
    sd      $8, 16($a0)
    pmfhl.lh    $8
    pmulth  $zero, $11, $t9
    ld      $9, 96($v0)
    psubh   $8, $10, $8
    pextlb  $9, $zero, $9
    paddh   $10, $9, $a1
    psubh   $8, $8, $10
    pmfhl.lh    $10
    paddh   $8, $8, $10
    paddh   $10, $at, $v1
    pmulth  $zero, $10, $14
    paddh   $10, $a3, $12
    ld      $11, 32($a0)
    psrah   $8, $8, 5
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    pextlb  $11, $zero, $11
    paddh   $8, $8, $11
    paddh   $8, $8, $s3
    psrlh   $8, $8, 1
    pmfhl.lh    $11
    pmulth  $zero, $10, $t8
    paddh   $10, $a2, $9
    ppacb   $8, $zero, $8
    sd      $8, 32($a0)
    paddh   $8, $11, $15
    pmfhl.lh    $11
    pmulth  $zero, $10, $t9
    ld      $10, 112($v0)
    psubh   $8, $8, $11
    pextlb  $10, $zero, $10
    paddh   $11, $a1, $10
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $a1, $v1, $12
    psrah   $8, $8, 5
    pmulth  $zero, $a1, $14
    ld      $11, 48($a0)
    paddh   $a1, $at, $9
    pminh   $8, $13, $8
    pextlb  $11, $zero, $11
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $11
    paddh   $8, $8, $s3
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $a1, $t8
    sd      $8, 48($a0)
    paddh   $8, $11, $15
    paddh   $a1, $a3, $10
    pmfhl.lh    $11
    pmulth  $zero, $a1, $t9
    ld      $a1, 128($v0)
    psubh   $8, $8, $11
    pextlb  $a1, $zero, $a1
    paddh   $11, $a2, $a1
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $12, $9
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    ld      $11, 64($a0)
    paddh   $a2, $v1, $10
    pminh   $8, $13, $8
    pextlb  $11, $zero, $11
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $11
    paddh   $8, $8, $s3
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $a2, $t8
    sd      $8, 64($a0)
    paddh   $8, $11, $15
    paddh   $a2, $at, $a1
    pmfhl.lh    $11
    pmulth  $zero, $a2, $t9
    psubh   $8, $8, $11
    paddh   $11, $a3, $a1
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $9, $10
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    ld      $11, 80($a0)
    paddh   $a3, $12, $a1
    pminh   $8, $13, $8
    pextlb  $11, $zero, $11
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $11
    paddh   $8, $8, $s3
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $a3, $t8
    sd      $8, 80($a0)
    paddh   $8, $11, $15
    paddh   $a3, $v1, $a1
    pmfhl.lh    $11
    pmulth  $zero, $a3, $t9
    psubh   $8, $8, $11
    paddh   $11, $at, $10
    psubh   $8, $8, $11
    pmfhl.lh    $11
    paddh   $8, $8, $11
    paddh   $11, $10, $a1
    psrah   $8, $8, 5
    pmulth  $zero, $11, $14
    ld      $11, 96($a0)
    paddh   $at, $9, $a1
    pminh   $8, $13, $8
    pextlb  $11, $zero, $11
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $11
    paddh   $8, $8, $s3
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    pmfhl.lh    $11
    pmulth  $zero, $at, $t8
    sd      $8, 96($a0)
    paddh   $8, $11, $15
    paddh   $at, $12, $10
    pmfhl.lh    $11
    pmulth  $zero, $at, $t9
    ld      $at, 112($a0)
    psubh   $8, $8, $11
    paddh   $11, $v1, $9
    psubh   $8, $8, $11
    pmfhl.lh    $11
    pextlb  $at, $zero, $at
    paddh   $8, $8, $11
    psrah   $8, $8, 5
    pminh   $8, $13, $8
    pmaxh   $8, $zero, $8
    paddh   $8, $8, $at
    paddh   $8, $8, $s3
    psrlh   $8, $8, 1
    ppacb   $8, $zero, $8
    jr      $ra
    sd      $8, 112($a0)

_put_no_rnd_qpel8_16:
    addiu   $v1, $zero, 4
1:
    ld      $8,  0($a1)
    ld      $9, 16($a1)
    ld      $10,  0($a2)
    ld      $11, 16($a2)
    addiu   $v1, $v1, -1
    addiu   $a1, $a1, 32
    addiu   $a2, $a2, 32
    pextlb  $8, $zero, $8
    pextlb  $9, $zero, $9
    pextlb  $10, $zero, $10
    pextlb  $11, $zero, $11
    paddh   $8, $8, $10
    paddh   $9, $9, $11
    psrlh   $8, $8, 1
    psrlh   $9, $9, 1
    ppacb   $8, $zero, $8
    ppacb   $9, $zero, $9
    sd      $8,  0($a0)
    sd      $9, 16($a0)
    bgtz    $v1, 1b
    addiu   $a0, $a0, 32
    beq     $s1, $zero, 2f
    nop
    ld      $8, 0($a1)
    ld      $9, 0($a2)
    pextlb  $8, $zero, $8
    pextlb  $9, $zero, $9
    paddh   $8, $8, $9
    psrlh   $8, $8, 1
    ppacb   $8, $10, $8
    sd      $8, 0($a0)
2:
    jr      $ra
    nop

DSP_PutQPel16MC10:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addu    $s1, $zero, $zero
    bgezal  $zero, _put_qpel16_h_lowpass_copy
    lq      $15, 0x230($a0)
    addiu   $a1, $a0, -256
    addiu   $a2, $s2, -256
    bgezal  $zero, _put_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutQPel16MC20:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    sw      $s0, 4($sp)
    sw      $s1, 8($sp)
    lui     $v1, 0x7000
    addu    $s1, $zero, $zero
    bgezal  $zero, _put_qpel16_h_lowpass
    lq      $15, 0x230($v1)
    lw      $ra, 0($sp)
    lw      $s0, 4($sp)
    lw      $s1, 8($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutQPel16MC30:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $a0, 0x7000
    lui     $s2, 0x7000
    ori     $a0, $a0, 0x0110
    addu    $s1, $zero, $zero
    bgezal  $zero, _put_qpel16_h_lowpass_copy_x
    lq      $15, 0x230($s2)
    addiu   $a1, $a0, -256
    addiu   $a2, $s2, -256
    bgezal  $zero, _put_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutQPel16MC01:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    sw      $a0, 4($sp)
    bgezal  $zero, _copy16
    sw      $s1, 8($sp)
    lui     $a0, 0x7000
    bgezal  $zero, _put_qpel16_v_lowpass
    ori     $a0, $a0, 0x0110
    bgezal  $zero, _put_qpel16_v_lowpass
    addu    $s1, $zero, $zero
    addiu   $a2, $v0, -16
    addiu   $a1, $a0, -16
    bgezal  $zero, _put_qpel16
    lw      $a0, 4($sp)
    lw      $ra, 0($sp)
    lw      $s1, 8($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutQPel16MC11:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass_copy
    lq      $15, 0x230($a0)
    addiu   $a0, $a0, -272
    addu    $a1, $zero, $a0
    addiu   $a2, $s2, -272
    bgezal  $zero, _put_qpel16
    addiu   $s1, $zero, 1
    addiu   $v0, $a0, -256
    addiu   $a0, $a2, -256
    lq      $14, 0x220($v0)
    lq      $15, 0x230($v0)
    lq      $13, 0x260($v0)
    bgezal  $zero, _put_qpel16_v_lowpass
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel16_v_lowpass
    addu    $s1, $zero, $zero
    addiu   $a1, $v0, -16
    addiu   $a2, $a0, -16
    bgezal  $zero, _put_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutQPel16MC21:
    addiu   $sp, $sp, -16
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    lui     $a0, 0x7000
    addiu   $s1, $zero,  1
    bgezal  $zero, _put_qpel16_h_lowpass
    lq      $15, 0x230($a0)
    addiu   $v0, $a0, -272
    lui     $a0,  0x7000
    ori     $a0,  $a0, 0x0110
    bgezal  $zero, _put_qpel16_v_lowpass
    lq      $13, 0x260($v0)
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $s0,  8($sp)
    addiu   $a1, $v0, -16
    addiu   $a2, $a0, -16
    bgezal  $zero, _put_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s1, 12($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutQPel16MC31:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $a0, 0x7000
    lui     $s2, 0x7000
    ori     $a0, 0x0110
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass_copy_x
    lq      $15, 0x230($s2)
    addiu   $a0, $a0, -272
    addu    $a1, $zero, $a0
    addiu   $a2, $s2, -272
    bgezal  $zero, _put_qpel16
    addiu   $s1, $zero,  1
    addiu   $v0, $a0, -256
    addiu   $a0, $s2, -272
    lq      $14, 0x220($a0)
    lq      $15, 0x230($a0)
    lq      $13, 0x260($a0)
    bgezal  $zero, _put_qpel16_v_lowpass
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel16_v_lowpass
    addu    $s1, $zero,  $zero
    addiu   $a1, $a0, -16
    addiu   $a2, $v0, -16
    bgezal  $zero, _put_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutQPel16MC02:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    bgezal  $zero, _copy16
    nop
    bgezal  $zero, _put_qpel16_v_lowpass
    nop
    lw      $ra, 0($sp)
    j       _put_qpel16_v_lowpass
    addiu   $sp, $sp, 16

DSP_PutQPel16MC12:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $a0, 0x7000
    lui     $s2, 0x7000
    ori     $a0, 0x0110
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass_copy
    lq      $15, 0x230($s2)
    addiu   $a0, $a0, -272
    addu    $a1, $zero, $a0
    addiu   $a2, $s2, -272
    bgezal  $zero, _put_qpel16
    addiu   $s1, $zero, 1
    lui     $v0, 0x7000
    lq      $14, 0x220($v0)
    lq      $15, 0x230($v0)
    lq      $13, 0x260($v0)
    ori     $v0, $v0, 0x0110
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $a0, 4($sp)
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $s0,  8($sp)
    lw      $ra,  0($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutQPel16MC22:
    addiu   $sp, $sp, -16
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    lui     $a0, 0x7000
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass
    lq      $15, 0x230($a0)
    addiu   $v0, $a0, -272
    lq      $13, 0x260($v0)
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $a0, 4($sp)
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $s0,  8($sp)
    lw      $ra,  0($sp)
    lw      $s1, 12($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutQPel16MC32:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, 0x0110
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass_copy_x
    lq      $15, 0x230($a0)
    addiu   $a0, $a0, -272
    addu    $a1, $zero, $a0
    addiu   $a2, $s2, -272
    bgezal  $zero, _put_qpel16
    addiu   $s1, $zero, 1
    lui     $v0, 0x7000
    lq      $14, 0x220($v0)
    lq      $15, 0x230($v0)
    lq      $13, 0x260($v0)
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $a0, 4($sp)
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $s0,  8($sp)
    lw      $ra,  0($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutQPel16MC03:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    sw      $a0, 4($sp)
    bgezal  $zero,  _copy16
    sw      $s1, 8($sp)
    lui     $a0, 0x7000
    bgezal  $zero, _put_qpel16_v_lowpass
    ori     $a0, $a0, 0x0110
    bgezal  $zero, _put_qpel16_v_lowpass
    addu    $s1, $zero, $zero
    addu    $a2, $zero, $v0
    addiu   $a1, $a0, -16
    bgezal  $zero, _put_qpel16
    lw      $a0, 4($sp)
    lw      $ra, 0($sp)
    lw      $s1, 8($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutQPel16MC13:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass_copy
    lq      $15, 0x230($a0)
    addiu   $a0, $a0, -272
    addu    $a1, $zero, $a0
    addiu   $a2, $s2, -272
    bgezal  $zero, _put_qpel16
    addiu   $s1, $zero, 1
    addiu   $v0, $a0, -256
    addiu   $a0, $a2, -256
    lq      $14, 0x220($v0)
    lq      $15, 0x230($v0)
    lq      $13, 0x260($v0)
    bgezal  $zero, _put_qpel16_v_lowpass
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel16_v_lowpass
    addu    $s1, $zero, $zero
    addu    $a1, $zero, $v0
    addiu   $a2, $a0, -16
    bgezal  $zero, _put_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutQPel16MC23:
    addiu   $sp, $sp, -16
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    lui     $a0, 0x7000
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass
    lq      $15, 0x230($a0)
    addiu   $v0, $a0, -272
    lui     $a0,  0x7000
    lq      $13, 0x260($a0)
    bgezal  $zero, _put_qpel16_v_lowpass
    ori     $a0,  $a0, 0x0110
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $s0,  8($sp)
    addu    $a1, $zero, $v0
    addiu   $a2, $a0, -16
    bgezal  $zero, _put_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s1, 12($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutQPel16MC33:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $a0, 0x7000
    lui     $s2, 0x7000
    ori     $a0, $a0, 0x0110
    addiu   $s1, $zero,  1
    bgezal  $zero, _put_qpel16_h_lowpass_copy_x
    lq      $15, 0x230($s2)
    addiu   $a0, $a0, -272
    addu    $a1, $zero, $a0
    addiu   $a2, $s2, -272
    bgezal  $zero, _put_qpel16
    addiu   $s1, $zero,  1
    addiu   $v0, $a0, -256
    addiu   $a0, $s2, -272
    lq      $14, 0x220($a0)
    lq      $15, 0x230($a0)
    lq      $13, 0x260($a0)
    bgezal  $zero, _put_qpel16_v_lowpass
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel16_v_lowpass
    addu    $s1, $zero, $zero
    addiu   $a1, $a0, -16
    addu    $a2, $zero, $v0
    bgezal  $zero, _put_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutNoRndQPel16MC10:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addu    $s1, $zero, $zero
    bgezal  $zero, _put_qpel16_h_lowpass_copy
    lq      $15, 0x240($a0)
    addiu   $a1, $a0, -256
    addiu   $a2, $s2, -256
    bgezal  $zero, _put_no_rnd_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutNoRndQPel16MC20:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    sw      $s0, 4($sp)
    sw      $s1, 8($sp)
    addiu   $s1, $zero, 0
    lui     $v1, 0x7000
    bgezal  $zero, _put_qpel16_h_lowpass
    lq      $15, 0x240($v1)
    lw      $ra, 0($sp)
    lw      $s0, 4($sp)
    lw      $s1, 8($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutNoRndQPel16MC30:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $a0, 0x7000
    lui     $s2, 0x7000
    ori     $a0, $a0, 0x0110
    addiu   $s1, $zero,  0
    bgezal  $zero, _put_qpel16_h_lowpass_copy_x
    lq      $15, 0x240($s2)
    addiu   $a1, $a0, -256
    addiu   $a2, $s2, -256
    bgezal  $zero, _put_no_rnd_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutNoRndQPel16MC01:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    sw      $a0, 4($sp)
    bgezal  $zero, _copy16
    sw      $s1, 8($sp)
    lui     $a0, 0x7000
    psubh   $15, $zero, $15
    ori     $a0, $a0, 0x0110
    bgezal  $zero, _put_qpel16_v_lowpass
    psrlh   $15, $15, 12
    bgezal  $zero, _put_qpel16_v_lowpass
    addu    $s1, $zero, $zero
    addiu   $a2, $v0, -16
    addiu   $a1, $a0, -16
    bgezal  $zero, _put_no_rnd_qpel16
    lw      $a0, 4($sp)
    lw      $ra, 0($sp)
    lw      $s1, 8($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutNoRndQPel16MC11:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, 0x0110
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass_copy
    lq      $15, 0x240($a0)
    addiu   $a0, $a0, -272
    addu    $a1, $zero, $a0
    addiu   $a2, $s2, -272
    bgezal  $zero, _put_no_rnd_qpel16
    addiu   $s1, $zero, 1
    addiu   $v0, $a0, -256
    addiu   $a0, $a2, -256
    lq      $14, 0x220($v0)
    lq      $15, 0x240($v0)
    lq      $13, 0x260($v0)
    bgezal  $zero, _put_qpel16_v_lowpass
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel16_v_lowpass
    addu    $s1, $zero, $zero
    addiu   $a1, $v0, -16
    addiu   $a2, $a0, -16
    bgezal  $zero, _put_no_rnd_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutNoRndQPel16MC21:
    addiu   $sp, $sp, -16
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    lui     $a0, 0x7000
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass
    lq      $15, 0x240($a0)
    addiu   $v0, $a0, -272
    lui     $a0, 0x7000
    lq      $13, 0x260($a0)
    bgezal  $zero, _put_qpel16_v_lowpass
    ori     $a0,  $a0, 0x0110
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $s0,  8($sp)
    addiu   $a1, $v0, -16
    addiu   $a2, $a0, -16
    bgezal  $zero, _put_no_rnd_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s1, 12($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutNoRndQPel16MC31:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $a0, 0x7000
    lui     $s2, 0x7000
    ori     $a0, $a0, 0x0110
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass_copy_x
    lq      $15, 0x240($s2)
    addiu   $a0, $a0, -272
    addu    $a1, $zero, $a0
    addiu   $a2, $s2, -272
    bgezal  $zero, _put_no_rnd_qpel16
    addiu   $s1, $zero, 1
    addiu   $v0, $a0, -256
    addiu   $a0, $s2, -272
    lq      $14, 0x220($a0)
    lq      $15, 0x240($a0)
    lq      $13, 0x260($a0)
    bgezal  $zero, _put_qpel16_v_lowpass
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel16_v_lowpass
    addu    $s1, $zero,  $zero
    addiu   $a1, $a0, -16
    addiu   $a2, $v0, -16
    bgezal  $zero, _put_no_rnd_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutNoRndQPel16MC02:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    bgezal  $zero, _copy16
    nop
    psubh   $15, $zero, $15
    bgezal  $zero, _put_qpel16_v_lowpass
    psrlh   $15, $15, 12
    lw      $ra, 0($sp)
    j       _put_qpel16_v_lowpass
    addiu   $sp, $sp, 16

DSP_PutNoRndQPel16MC12:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $a0, 0x7000
    lui     $s2, 0x7000
    ori     $a0, $a0, 0x0110
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass_copy
    lq      $15, 0x240($s2)
    addiu   $a0, $a0, -272
    addu    $a1, $zero, $a0
    addiu   $a2, $s2, -272
    bgezal  $zero, _put_no_rnd_qpel16
    addiu   $s1, $zero, 1
    lui     $v0, 0x7000
    lq      $14, 0x220($v0)
    lq      $15, 0x240($v0)
    lq      $13, 0x260($v0)
    ori     $v0, $v0, 0x0110
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $a0, 4($sp)
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $s0,  8($sp)
    lw      $ra,  0($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutNoRndQPel16MC22:
    addiu   $sp, $sp, -16
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    lui     $a0, 0x7000
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass
    lq      $15, 0x240($a0)
    addiu   $v0, $a0, -272
    lq      $13, 0x260($v0)
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $a0, 4($sp)
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $s0,  8($sp)
    lw      $ra,  0($sp)
    lw      $s1, 12($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutNoRndQPel16MC32:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass_copy_x
    lq      $15, 0x240($a0)
    addiu   $a0, $a0, -272
    addu    $a1, $zero, $a0
    addiu   $a2, $s2, -272
    bgezal  $zero, _put_no_rnd_qpel16
    addiu   $s1, $zero, 1
    lui     $v0, 0x7000
    lq      $14, 0x220($v0)
    lq      $15, 0x240($v0)
    lq      $13, 0x260($v0)
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $a0, 4($sp)
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $s0,  8($sp)
    lw      $ra,  0($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutNoRndQPel16MC03:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    sw      $a0, 4($sp)
    bgezal  $zero, _copy16
    sw      $s1, 8($sp)
    lui     $a0, 0x7000
    psubh   $15, $zero, $15
    ori     $a0,  $a0, 0x0110
    bgezal  $zero, _put_qpel16_v_lowpass
    psrlh   $15, $15, 12
    bgezal  $zero, _put_qpel16_v_lowpass
    addu    $s1, $zero, $zero
    addu    $a2, $zero, $v0
    addiu   $a1, $a0, -16
    bgezal  $zero, _put_no_rnd_qpel16
    lw      $a0, 4($sp)
    lw      $ra, 0($sp)
    lw      $s1, 8($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutNoRndQPel16MC13:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, 0x0110
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass_copy
    lq      $15, 0x240($a0)
    addiu   $a0, $a0, -272
    addu    $a1, $zero, $a0
    addiu   $a2, $s2, -272
    bgezal  $zero, _put_no_rnd_qpel16
    addiu   $s1, $zero, 1
    addiu   $v0, $a0, -256
    addiu   $a0, $a2, -256
    lq      $14, 0x220($v0)
    lq      $15, 0x240($v0)
    lq      $13, 0x260($v0)
    bgezal  $zero, _put_qpel16_v_lowpass
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel16_v_lowpass
    addu    $s1, $zero, $zero
    addu    $a1, $zero, $v0
    addiu   $a2, $a0, -16
    bgezal  $zero, _put_no_rnd_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutNoRndQPel16MC23:
    addiu   $sp, $sp, -16
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    lui     $a0, 0x7000
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass
    lq      $15, 0x240($a0)
    addiu   $v0, $a0, -272
    lui     $a0, 0x7000
    lq      $13, 0x260($a0)
    bgezal  $zero, _put_qpel16_v_lowpass
    ori     $a0, $a0, 0x0110
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $s0,  8($sp)
    addu    $a1, $zero, $v0
    addiu   $a2, $a0, -16
    bgezal  $zero, _put_no_rnd_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s1, 12($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutNoRndQPel16MC33:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $a0, 0x7000
    lui     $s2, 0x7000
    ori     $a0, $a0, 0x0110
    addiu   $s1, $zero,  1
    bgezal  $zero, _put_qpel16_h_lowpass_copy_x
    lq      $15, 0x240($s2)
    addiu   $a0, $a0, -272
    addu    $a1, $zero, $a0
    addiu   $a2, $s2, -272
    bgezal  $zero, _put_no_rnd_qpel16
    addiu   $s1, $zero, 1
    addiu   $v0, $a0, -256
    addiu   $a0, $s2, -272
    lq      $14, 0x220($a0)
    lq      $15, 0x240($a0)
    lq      $13, 0x260($a0)
    bgezal  $zero, _put_qpel16_v_lowpass
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel16_v_lowpass
    addu    $s1, $zero, $zero
    addiu   $a1, $a0, -16
    addu    $a2, $zero, $v0
    bgezal  $zero, _put_no_rnd_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutQPel816MC10:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addu    $s0, $zero, $zero
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy
    lq      $15, 0x230($a0)
    addiu   $a1, $a0, -112
    addiu   $a2, $s2, -128
    addu    $s1, $zero, $zero
    bgezal  $zero, _put_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutQPel816MC20:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    sw      $s0, 4($sp)
    sw      $s1, 8($sp)
    lui     $v1, 0x7000
    addu    $s0, $zero, $zero
    bgezal  $zero, _put_qpel8_16_h_lowpass
    lq      $15, 0x230($v1)
    lw      $ra, 0($sp)
    lw      $s0, 4($sp)
    lw      $s1, 8($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutQPel816MC30:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addu    $s0, $zero, $zero
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy_x
    lq      $15, 0x230($a0)
    addiu   $a1, $a0, -112
    addiu   $a2, $s2, -128
    addu    $s1, $zero, $zero
    bgezal  $zero, _put_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutQPel816MC01:
    addiu   $sp, $sp, -16
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    bgezal  $zero, _copy8_16
    sw      $s1, 12($sp)
    lui     $a0, 0x7000
    bgezal  $zero, _put_qpel8_16_v_lowpass
    ori     $a0, $a0, 0x0110
    addu    $a1, $zero, $a0
    addu    $a2, $zero, $v0
    addu    $s1, $zero, $zero
    bgezal  $zero, _put_qpel8_16
    lw      $a0, 4($sp)
    lw      $ra, 0($sp)
    lw      $s0, 8($sp)
    lw      $s1, 12($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutQPel816MC11:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy
    lq      $15, 0x230($a0)
    addiu   $a0, $a0, -128
    addiu   $a2, $s2, -144
    bgezal  $zero, _put_qpel8_16
    addu    $a1, $zero, $a0
    addiu   $v0, $a0, -128
    addiu   $a0, $a2, -128
    lq      $13, 0x260($v0)
    bgezal  $zero, _put_qpel8_16_v_lowpass
    psrlh   $t9, $t8, 1
    addu    $s1, $zero, $zero
    addu    $a2, $zero, $a0
    addu    $a1, $zero, $v0
    bgezal  $zero, _put_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutQPel816MC21:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy
    lq      $15, 0x230($a0)
    addiu   $v0, $a0, -128
    addiu   $a0, $s2, -144
    bgezal  $zero, _put_qpel8_16_v_lowpass
    lq      $13, 0x260($v0)
    addu    $s1, $zero, $zero
    addu    $a2, $zero, $a0
    addu    $a1, $zero, $v0
    bgezal  $zero, _put_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutQPel816MC31:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy_x
    lq      $15, 0x230($a0)
    addiu   $a0, $a0, -128
    addiu   $a2, $s2, -144
    bgezal  $zero, _put_qpel8_16
    addu    $a1, $zero, $a0
    addiu   $v0, $a0, -128
    addiu   $a0, $a2, -128
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel8_16_v_lowpass
    lq      $13, 0x260($v0)
    addu    $s1, $zero, $zero
    addu    $a2, $zero, $a0
    addu    $a1, $zero, $v0
    bgezal  $zero, _put_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutQPel816MC02:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    bgezal  $zero, _copy8_16
    nop
    lw      $ra, 0($sp)
    j       _put_qpel8_16_v_lowpass
    addiu   $sp, $sp, 16

DSP_PutQPel816MC12:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy
    lq      $15, 0x230($a0)
    addiu   $a0, $a0, -128
    addiu   $a2, $s2, -144
    bgezal  $zero, _put_qpel8_16
    addu    $a1, $zero, $a0
    addiu   $v0, $a0, -128
    lq      $13, 0x260($v0)
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel8_16_v_lowpass
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutQPel816MC22:
    addiu   $sp, $sp, -16
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    lui     $a0, 0x7000
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass
    lq      $15, 0x230($a0)
    addiu   $v0, $a0, -128
    lq      $13, 0x260($v0)
    bgezal  $zero, _put_qpel8_16_v_lowpass
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutQPel816MC32:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    sw      $s3, 20($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy_x
    lq      $15, 0x230($a0)
    addiu   $a0, $a0, -128
    addiu   $a2, $s2, -144
    bgezal  $zero, _put_qpel8_16
    addu    $a1, $zero, $a0
    addiu   $v0, $a0, -128
    paddh   $s3, $zero, $t9
    lq      $13, 0x260($v0)
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel8_16_v_lowpass
    lw      $a0, 4($sp)
    lw      $ra, 0($sp)
    lw      $s0, 8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    lw      $s3, 20($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutQPel816MC03:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    sw      $a0, 4($sp)
    bgezal  $zero, _copy8_16
    sw      $s1, 8($sp)
    lui     $a0, 0x7000
    bgezal  $zero, _put_qpel8_16_v_lowpass
    ori     $a0, $a0, 0x0110
    addu    $a1, $zero, $a0
    addiu   $a2, $v0, 16
    addu    $s1, $zero, $zero
    bgezal  $zero, _put_qpel8_16
    lw      $a0, 4($sp)
    lw      $ra, 0($sp)
    lw      $s1, 8($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutQPel816MC13:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy
    lq      $15, 0x230($a0)
    addiu   $a0, $a0, -128
    addiu   $a2, $s2, -144
    bgezal  $zero, _put_qpel8_16
    addu    $a1, $zero, $a0
    addiu   $v0, $a0, -128
    addiu   $a0, $a2, -128
    lq      $13, 0x260($v0)
    bgezal  $zero, _put_qpel8_16_v_lowpass
    psrlh   $t9, $t8, 1
    addu    $s1, $zero, $zero
    addu    $a2, $zero, $a0
    addiu   $a1, $v0, 16
    bgezal  $zero, _put_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutQPel816MC23:
    addiu   $sp, $sp, -16
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    lui     $a0, 0x7000
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass
    lq      $15, 0x230($a0)
    addiu   $v0, $a0, -128
    lui     $a0, 0x7000
    lq      $13, 0x260($a0)
    bgezal  $zero, _put_qpel8_16_v_lowpass
    ori     $a0, $a0, 0x0110
    addiu   $a1, $v0, 16
    addu    $a2, $zero, $a0
    addu    $s1, $zero, $zero
    bgezal  $zero, _put_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutQPel816MC33:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy_x
    lq      $15, 0x230($a0)
    addiu   $a0, $a0, -128
    addu    $a1, $zero, $a0
    bgezal  $zero, _put_qpel8_16
    addiu   $a2, $s2, -144
    addiu   $v0, $a0, -128
    addiu   $a0, $a2, -128
    lq      $13, 0x260($v0)
    bgezal  $zero, _put_qpel8_16_v_lowpass
    psrlh   $t9, $t8, 1
    addiu   $a1, $v0, 16
    addu    $a2, $zero, $a0
    addu    $s1, $zero, $zero
    bgezal  $zero, _put_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutNoRndQPel816MC10:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, 0x0110
    addu    $s0, $zero, $zero
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy
    lq      $15, 0x240($a0)
    addiu   $a1, $a0, -112
    addiu   $a2, $s2, -128
    addu    $s1, $zero, $zero
    bgezal  $zero, _put_no_rnd_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutNoRndQPel816MC20:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    sw      $s0, 4($sp)
    sw      $s1, 8($sp)
    lui     $v1, 0x7000
    addu    $s0, $zero, $zero
    bgezal  $zero, _put_qpel8_16_h_lowpass
    lq      $15, 0x240($v1)
    lw      $ra, 0($sp)
    lw      $s0, 4($sp)
    lw      $s1, 8($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutNoRndQPel816MC30:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addu    $s0, $zero, $zero
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy_x
    lq      $15, 0x240($a0)
    addiu   $a1, $a0, -112
    addiu   $a2, $s2, -128
    addu    $s1, $zero, $zero
    bgezal  $zero, _put_no_rnd_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutNoRndQPel816MC01:
    addiu   $sp, $sp, -16
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    bgezal  $zero, _copy8_16
    sw      $s1, 12($sp)
    lui     $a0, 0x7000
    ori     $a0, $a0, 0x0110
    psubh   $15, $zero, $15
    bgezal  $zero, _put_qpel8_16_v_lowpass
    psrlh   $15, $15, 12
    addu    $a1, $zero, $a0
    addu    $a2, $zero, $v0
    addu    $s1, $zero, $zero
    bgezal  $zero, _put_no_rnd_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutNoRndQPel816MC11:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy
    lq      $15, 0x240($a0)
    addiu   $a0, $a0, -128
    addiu   $a2, $s2, -144
    bgezal  $zero, _put_no_rnd_qpel8_16
    addu    $a1, $zero, $a0
    addiu   $v0, $a0, -128
    addiu   $a0, $a2, -128
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel8_16_v_lowpass
    lq      $13, 0x260($v0)
    addu    $s1, $zero, $zero
    addu    $a2, $zero, $a0
    addu    $a1, $zero, $v0
    bgezal  $zero, _put_no_rnd_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutNoRndQPel816MC21:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy
    lq      $15, 0x240($a0)
    addiu   $v0, $a0, -128
    addiu   $a0, $s2, -144
    bgezal  $zero, _put_qpel8_16_v_lowpass
    lq      $13, 0x260($v0)
    addu    $s1, $zero, $zero
    addu    $a2, $zero, $a0
    addu    $a1, $zero, $v0
    bgezal  $zero, _put_no_rnd_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutNoRndQPel816MC31:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy_x
    lq      $15, 0x240($a0)
    addiu   $a0, $a0, -128
    addiu   $a2, $s2, -144
    bgezal  $zero, _put_no_rnd_qpel8_16
    addu    $a1, $zero, $a0
    addiu   $v0, $a0, -128
    addiu   $a0, $a2, -128
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel8_16_v_lowpass
    lq      $13, 0x260($v0)
    addu    $s1, $zero, $zero
    addu    $a2, $zero, $a0
    addu    $a1, $zero, $v0
    bgezal  $zero, _put_no_rnd_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutNoRndQPel816MC02:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    bgezal  $zero, _copy8_16
    nop
    psubh   $15, $zero, $15
    psrlh   $15, $15, 12
    lw      $ra, 0($sp)
    j       _put_qpel8_16_v_lowpass
    addiu   $sp, $sp, 16

DSP_PutNoRndQPel816MC12:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy
    lq      $15, 0x240($a0)
    addiu   $a0, $a0, -128
    addiu   $a2, $s2, -144
    bgezal  $zero, _put_no_rnd_qpel8_16
    addu    $a1, $zero, $a0
    addiu   $v0, $a0, -128
    psrlh   $t9, $t8, 1
    lq      $13, 0x260($v0)
    bgezal  $zero, _put_qpel8_16_v_lowpass
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutNoRndQPel816MC22:
    addiu   $sp, $sp,  -16
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    lui     $a0, 0x7000
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass
    lq      $15, 0x240($a0)
    addiu   $v0, $a0, -128
    lq      $13, 0x260($v0)
    bgezal  $zero, _put_qpel8_16_v_lowpass
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutNoRndQPel816MC32:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    sw      $s3, 20($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy_x
    lq      $15, 0x240($a0)
    addiu   $a0, $a0, -128
    addiu   $a2, $s2, -144
    bgezal  $zero, _put_no_rnd_qpel8_16
    addu    $a1, $zero, $a0
    addiu   $v0, $a0, -128
    paddh   $s3, $zero, $t9
    psrlh   $t9, $t8, 1
    lq      $13, 0x260($v0)
    bgezal  $zero, _put_qpel8_16_v_lowpass
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    lw      $s3, 20($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutNoRndQPel816MC03:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    sw      $a0, 4($sp)
    bgezal  $zero, _copy8_16
    sw      $s1, 8($sp)
    lui     $a0, 0x7000
    ori     $a0, $a0, 0x0110
    psubh   $15, $zero, $15
    bgezal  $zero, _put_qpel8_16_v_lowpass
    psrlh   $15, $15, 12
    addu    $a1, $zero, $a0
    addiu   $a2, $v0, 16
    addu    $s1, $zero, $zero
    bgezal  $zero, _put_no_rnd_qpel8_16
    lw      $a0, 4($sp)
    lw      $ra, 0($sp)
    lw      $s1, 8($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutNoRndQPel816MC13:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy
    lq      $15, 0x240($a0)
    addiu   $a0, $a0, -128
    addiu   $a2, $s2, -144
    bgezal  $zero, _put_no_rnd_qpel8_16
    addu    $a1, $zero, $a0
    addiu   $v0, $a0, -128
    addiu   $a0, $a2, -128
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel8_16_v_lowpass
    lq      $13, 0x260($v0)
    addu    $s1, $zero, $zero
    addu    $a2, $zero, $a0
    addiu   $a1, $v0, 16
    bgezal  $zero, _put_no_rnd_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_PutNoRndQPel816MC23:
    addiu   $sp, $sp, -16
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    lui     $a0, 0x7000
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass
    lq      $15, 0x240($a0)
    addiu   $v0, $a0, -128
    lui     $a0, 0x7000
    lq      $13, 0x260($a0)
    bgezal  $zero, _put_qpel8_16_v_lowpass
    ori     $a0, $a0, 0x0110
    addiu   $a1, $v0, 16
    addu    $a2, $zero, $a0
    bgezal  $zero, _put_no_rnd_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_PutNoRndQPel816MC33:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy_x
    lq      $15, 0x240($a0)
    addiu   $a0, $a0, -128
    addu    $a1, $zero, $a0
    bgezal  $zero, _put_no_rnd_qpel8_16
    addiu   $a2, $s2, -144
    addiu   $v0, $a0, -128
    addiu   $a0, $a2, -128
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel8_16_v_lowpass
    lq      $13, 0x260($v0)
    addiu   $a1, $v0, 16
    addu    $a2, $zero, $a0
    addu    $s1, $zero, $zero
    bgezal  $zero, _put_no_rnd_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_AvgQPel16MC10:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, 0x0110
    addu    $s1, $zero, $zero
    bgezal  $zero, _put_qpel16_h_lowpass_copy
    lq      $15, 0x230($a0)
    addiu   $a1, $a0, -256
    addiu   $a2, $s2, -256
    bgezal  $zero, _avg_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_AvgQPel16MC20:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    sw      $s0, 4($sp)
    sw      $s1, 8($sp)
    bgezal  $zero, _avg_qpel16_h_lowpass
    addiu   $s1, $zero, 0
    lw      $ra, 0($sp)
    lw      $s0, 4($sp)
    lw      $s1, 8($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_AvgQPel16MC30:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addu    $s1, $zero, $zero
    bgezal  $zero, _put_qpel16_h_lowpass_copy_x
    lq      $15, 0x230($a0)
    addiu   $a1, $a0, -256
    addiu   $a2, $s2, -256
    bgezal  $zero, _avg_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_AvgQPel16MC01:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    sw      $a0, 4($sp)
    bgezal  $zero, _copy16
    sw      $s1, 8($sp)
    lui     $a0, 0x7000
    bgezal  $zero, _put_qpel16_v_lowpass
    ori     $a0, $a0, 0x0110
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $s1, 8($sp)
    addiu   $a2, $v0, -16
    addiu   $a1, $a0, -16
    bgezal  $zero, _avg_qpel16
    lw      $a0, 4($sp)
    lw      $ra, 0($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_AvgQPel16MC11:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass_copy
    lq      $15, 0x230($a0)
    addiu   $a0, $a0, -272
    addu    $a1, $zero, $a0
    addiu   $a2, $s2, -272
    bgezal  $zero, _put_qpel16
    addiu   $s1, $zero, 1
    addiu   $v0, $a0, -256
    addiu   $a0, $a2, -256
    lq      $14, 0x220($v0)
    lq      $15, 0x230($v0)
    lq      $13, 0x260($v0)
    bgezal  $zero, _put_qpel16_v_lowpass
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $s0,  8($sp)
    addiu   $a1, $v0, -16
    addiu   $a2, $a0, -16
    bgezal  $zero, _avg_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_AvgQPel16MC21:
    addiu   $sp, $sp, -16
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    lui     $a0, 0x7000
    addiu   $s1, $zero,  1
    bgezal  $zero, _put_qpel16_h_lowpass
    lq      $15, 0x230($a0)
    addiu   $v0, $a0, -272
    lui     $a0, 0x7000
    lq      $13, 0x260($v0)
    bgezal  $zero, _put_qpel16_v_lowpass
    ori     $a0, $a0, 0x0110
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $s0,  8($sp)
    addiu   $a1, $v0, -16
    addiu   $a2, $a0, -16
    bgezal  $zero, _avg_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s1, 12($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_AvgQPel16MC31:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $a0, 0x7000
    lui     $s2, 0x7000
    ori     $a0, 0x0110
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass_copy_x
    lq      $15, 0x230($s2)
    addiu   $a0, $a0, -272
    addu    $a1, $zero, $a0
    addiu   $a2, $s2, -272
    bgezal  $zero, _put_qpel16
    addiu   $s1, $zero, 1
    addiu   $v0, $a0, -256
    addiu   $a0, $s2, -272
    lq      $14, 0x220($a0)
    lq      $15, 0x230($a0)
    lq      $13, 0x260($a0)
    bgezal  $zero, _put_qpel16_v_lowpass
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $s0,  8($sp)
    addiu   $a1, $a0, -16
    addiu   $a2, $v0, -16
    bgezal  $zero, _avg_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_AvgQPel16MC02:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    sw      $s0, 4($sp)
    bgezal  $zero, _copy16
    sw      $s1, 8($sp)
    bgezal  $zero, _avg_qpel16_v_lowpass
    psrlh   $s0, $13, 7
    bgezal  $zero, _avg_qpel16_v_lowpass
    nop
    lw      $ra, 0($sp)
    lw      $s0, 4($sp)
    lw      $s1, 8($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_AvgQPel16MC12:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $a0, 0x7000
    lui     $s2, 0x7000
    ori     $a0, $a0, 0x0110
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass_copy
    lq      $15, 0x230($s2)
    addiu   $a0, $a0, -272
    addu    $a1, $zero, $a0
    addiu   $a2, $s2, -272
    bgezal  $zero, _put_qpel16
    addiu   $s1, $zero, 1
    lui     $v0, 0x7000
    lq      $14, 0x220($v0)
    lq      $15, 0x230($v0)
    lq      $13, 0x260($v0)
    ori     $v0, $v0, 0x0110
    psrlh   $t9, $t8, 1
    bgezal  $zero, _avg_qpel16_v_lowpass
    lw      $a0, 4($sp)
    bgezal  $zero, _avg_qpel16_v_lowpass
    nop
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_AvgQPel16MC22:
    addiu   $sp, $sp, -16
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    lui     $a0, 0x7000
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass
    lq      $15, 0x230($a0)
    addiu   $v0, $a0, -272
    lq      $13, 0x260($v0)
    bgezal  $zero, _avg_qpel16_v_lowpass
    lw      $a0, 4($sp)
    bgezal  $zero, _avg_qpel16_v_lowpass
    nop
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_AvgQPel16MC32:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    sw      $s3, 20($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass_copy_x
    lq      $15, 0x230($a0)
    addiu   $a0, $a0, -272
    addu    $a1, $zero, $a0
    addiu   $a2, $s2, -272
    bgezal  $zero, _put_qpel16
    addiu   $s1, $zero, 1
    lui     $v0, 0x7000
    lq      $14, 0x220($v0)
    lq      $15, 0x230($v0)
    lq      $13, 0x260($v0)
    psrlh   $t9, $t8, 1
    por     $s3, $zero, $s0
    bgezal  $zero, _avg_qpel16_v_lowpass
    lw      $a0, 4($sp)
    bgezal  $zero, _avg_qpel16_v_lowpass
    nop
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    lw      $s3, 20($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_AvgQPel16MC03:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    bgezal  $zero, _copy16
    sw      $a0, 4($sp)
    lui     $a0, 0x7000
    bgezal  $zero, _put_qpel16_v_lowpass
    ori     $a0, 0x0110
    bgezal  $zero, _put_qpel16_v_lowpass
    nop
    addu    $a2, $zero, $v0
    addiu   $a1, $a0, -16
    bgezal  $zero, _avg_qpel16
    lw      $a0, 4($sp)
    lw      $ra, 0($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_AvgQPel16MC13:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass_copy
    lq      $15, 0x230($a0)
    addiu   $a0, $a0, -272
    addu    $a1, $zero, $a0
    addiu   $a2, $s2, -272
    bgezal  $zero, _put_qpel16
    addiu   $s1, $zero, 1
    addiu   $v0, $a0, -256
    addiu   $a0, $a2, -256
    lq      $14, 0x220($v0)
    lq      $15, 0x230($v0)
    lq      $13, 0x260($v0)
    bgezal  $zero, _put_qpel16_v_lowpass
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $s0,  8($sp)
    addu    $a1, $zero, $v0
    addiu   $a2, $a0, -16
    bgezal  $zero, _avg_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_AvgQPel16MC23:
    addiu   $sp, $sp, -16
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    lui     $a0, 0x7000
    addiu   $s1, $zero, 1
    bgezal  $zero, _put_qpel16_h_lowpass
    lq      $15, 0x230($a0)
    addiu   $v0, $a0, -272
    lui     $a0, 0x7000
    lq      $13, 0x260($a0)
    bgezal  $zero, _put_qpel16_v_lowpass
    ori     $a0, $a0, 0x0110
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $s0,  8($sp)
    addiu   $a1, $a0, -16
    addu    $a2, $zero, $v0
    bgezal  $zero, _avg_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s1, 12($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_AvgQPel16MC33:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $a0, 0x7000
    lui     $s2, 0x7000
    ori     $a0, $a0, 0x0110
    addiu   $s1, $zero,  1
    bgezal  $zero, _put_qpel16_h_lowpass_copy_x
    lq      $15, 0x230($s2)
    addiu   $a0, $a0, -272
    addu    $a1, $zero, $a0
    addiu   $a2, $s2, -272
    bgezal  $zero, _put_qpel16
    addiu   $s1, $zero, 1
    addiu   $v0, $a0, -256
    addiu   $a0, $s2, -272
    psrlh   $t9, $t8, 1
    lq      $14, 0x220($a0)
    lq      $15, 0x230($a0)
    bgezal  $zero, _put_qpel16_v_lowpass
    lq      $13, 0x260($a0)
    bgezal  $zero, _put_qpel16_v_lowpass
    lw      $s0,  8($sp)
    addiu   $a1, $a0, -16
    addu    $a2, $zero, $v0
    bgezal  $zero, _avg_qpel16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_AvgQPel816MC10:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addu    $s0, $zero, $zero
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy
    lq      $15, 0x230($a0)
    addiu   $a1, $a0, -112
    addiu   $a2, $s2, -128
    bgezal  $zero, _avg_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_AvgQPel816MC20:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    sw      $s0, 4($sp)
    bgezal  $zero, _avg_qpel8_16_h_lowpass
    sw      $s1, 8($sp)
    lw      $ra, 0($sp)
    lw      $s0, 4($sp)
    lw      $s1, 8($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_AvgQPel816MC30:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addu    $s0, $zero, $zero
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy_x
    lq      $15, 0x230($a0)
    addiu   $a1, $a0, -112
    addiu   $a2, $s2, -128
    bgezal  $zero, _avg_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_AvgQPel816MC01:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    sw      $a0, 4($sp)
    bgezal  $zero, _copy8_16
    sw      $s0, 8($sp)
    lui     $a0, 0x7000
    bgezal  $zero, _put_qpel8_16_v_lowpass
    ori     $a0, $a0, 0x0110
    addu    $a1, $zero, $a0
    addu    $a2, $zero, $v0
    bgezal  $zero, _avg_qpel8_16
    lw      $a0, 4($sp)
    lw      $ra, 0($sp)
    lw      $s0, 8($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_AvgQPel816MC11:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy
    lq      $15, 0x230($a0)
    addiu   $a0, $a0, -128
    addiu   $a2, $s2, -144
    bgezal  $zero, _put_qpel8_16
    addu    $a1, $zero, $a0
    addiu   $v0, $a0, -128
    addiu   $a0, $a2, -128
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel8_16_v_lowpass
    lq      $13, 0x260($v0)
    addu    $s1, $zero, $zero
    addu    $a2, $zero, $a0
    addu    $a1, $zero, $v0
    bgezal  $zero, _avg_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_AvgQPel816MC21:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy
    lq      $15, 0x230($a0)
    addiu   $v0, $a0, -128
    addiu   $a0, $s2, -144
    bgezal  $zero, _put_qpel8_16_v_lowpass
    lq      $13, 0x260($v0)
    addu    $s1, $zero, $zero
    addu    $a2, $zero, $a0
    addu    $a1, $zero, $v0
    bgezal  $zero, _avg_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_AvgQPel816MC31:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy_x
    lq      $15, 0x230($a0)
    addiu   $a0, $a0, -128
    addiu   $a2, $s2, -144
    bgezal  $zero, _put_qpel8_16
    addu    $a1, $zero, $a0
    addiu   $v0, $a0, -128
    addiu   $a0, $a2, -128
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel8_16_v_lowpass
    lq      $13, 0x260($v0)
    addu    $s1, $zero, $zero
    addu    $a2, $zero, $a0
    addu    $a1, $zero, $v0
    bgezal  $zero, _avg_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_AvgQPel816MC02:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    bgezal  $zero, _copy8_16
    sw      $s3, 4($sp)
    pnor    $s3, $zero, $zero
    bgezal  $zero, _avg_qpel8_16_v_lowpass
    psrlh   $s3, $s3, 15
    lw      $ra, 0($sp)
    lw      $s3, 4($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_AvgQPel816MC12:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    sw      $s3, 20($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy
    lq      $15, 0x230($a0)
    addiu   $a0, $a0, -128
    addiu   $a2, $s2, -144
    bgezal  $zero, _put_qpel8_16
    addu    $a1, $zero, $a0
    addiu   $v0, $a0, -128
    paddh   $s3, $zero, $t9
    psrlh   $t9, $t8, 1
    lq      $13, 0x260($v0)
    bgezal  $zero, _avg_qpel8_16_v_lowpass
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    lw      $s3, 20($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_AvgQPel816MC22:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s3, 16($sp)
    lui     $a0, 0x7000
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass
    lq      $15, 0x230($a0)
    addiu   $v0, $a0, -128
    psrlh   $s3, $15, 4
    lq      $13, 0x260($v0)
    bgezal  $zero, _avg_qpel8_16_v_lowpass
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s3, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_AvgQPel816MC32:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    sw      $s3, 20($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy_x
    lq      $15, 0x230($a0)
    addiu   $a0, $a0, -128
    addiu   $a2, $s2, -144
    bgezal  $zero, _put_qpel8_16
    addu    $a1, $zero, $a0
    addiu   $v0, $a0, -128
    paddh   $s3, $zero, $t9
    psrlh   $t9, $t8, 1
    lq      $13, 0x260($v0)
    bgezal  $zero, _avg_qpel8_16_v_lowpass
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    lw      $s3, 20($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_AvgQPel816MC03:
    addiu   $sp, $sp, -16
    sw      $ra, 0($sp)
    bgezal  $zero, _copy8_16
    sw      $a0, 4($sp)
    lui     $a0, 0x7000
    bgezal  $zero, _put_qpel8_16_v_lowpass
    ori     $a0, $a0, 0x0110
    addu    $a1, $zero, $a0
    addiu   $a2, $v0, 16
    bgezal  $zero, _avg_qpel8_16
    lw      $a0, 4($sp)
    lw      $ra, 0($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_AvgQPel816MC13:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy
    lq      $15, 0x230($a0)
    addiu   $a0, $a0, -128
    addiu   $a2, $s2, -144
    bgezal  $zero, _put_qpel8_16
    addu    $a1, $zero, $a0
    addiu   $v0, $a0, -128
    addiu   $a0, $a2, -128
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel8_16_v_lowpass
    lq      $13, 0x260($v0)
    addu    $s1, $zero, $zero
    addu    $a2, $zero, $a0
    addiu   $a1, $v0, 16
    bgezal  $zero, _avg_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32

DSP_AvgQPel816MC23:
    addiu   $sp, $sp, -16
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    lui     $a0, 0x7000
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass
    lq      $15, 0x230($a0)
    addiu   $v0, $a0, -128
    lui     $a0, 0x7000
    lq      $13, 0x260($a0)
    bgezal  $zero, _put_qpel8_16_v_lowpass
    ori     $a0, $a0, 0x0110
    addiu   $a1, $v0, 16
    addu    $a2, $zero, $a0
    bgezal  $zero, _avg_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    jr      $ra
    addiu   $sp, $sp, 16

DSP_AvgQPel816MC33:
    addiu   $sp, $sp, -32
    sw      $ra,  0($sp)
    sw      $a0,  4($sp)
    sw      $s0,  8($sp)
    sw      $s1, 12($sp)
    sw      $s2, 16($sp)
    lui     $s2, 0x7000
    lui     $a0, 0x7000
    ori     $s2, $s2, 0x0110
    addiu   $s0, $zero, 1
    bgezal  $zero, _put_qpel8_16_h_lowpass_copy_x
    lq      $15, 0x230($a0)
    addiu   $a0, $a0, -128
    addu    $a1, $zero, $a0
    bgezal  $zero, _put_qpel8_16
    addiu   $a2, $s2, -144
    addiu   $v0, $a0, -128
    addiu   $a0, $a2, -128
    psrlh   $t9, $t8, 1
    bgezal  $zero, _put_qpel8_16_v_lowpass
    lq      $13, 0x260($v0)
    addiu   $a1, $v0, 16
    addu    $a2, $zero, $a0
    bgezal  $zero, _avg_qpel8_16
    lw      $a0,  4($sp)
    lw      $ra,  0($sp)
    lw      $s0,  8($sp)
    lw      $s1, 12($sp)
    lw      $s2, 16($sp)
    jr      $ra
    addiu   $sp, $sp, 32
