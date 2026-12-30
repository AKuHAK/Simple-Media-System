/*
#     ___  _ _      ___
#    |    | | |    |
# ___|    |   | ___|    PS2DEV Open Source Project.
#----------------------------------------------------------
# MUL64 is pulled from some binary library (I don't remember which one).
# mips_memcpy routine is pulled from 'sde' library from MIPS.
#
*/
.set noat
.set noreorder
.set nomacro

#define ABI_EABI64
#include <as_reg_compat.h>
#undef at

.globl MUL64
.globl PowerOf2
.globl PowF
.globl mips_memcpy
.globl mips_memset
.globl memcpy_swap16
.globl pcm_syn1
.globl pcm_syn2
.globl pcm_synN
.globl strlen
.globl strcat
.globl strcpy
.globl strncmp
.globl strncpy
.globl strchr
.globl strcmp
.globl strrchr
.globl strstr
.globl strpbrk
.globl memmove

.data
.align 4
s_MuxConst: .float 0.414214, 0.414214, 0.414214, 0.414214
            .float 0.292894, 0.292894, 0.292894, 0.292894

s_Const:    .word 0x0007FFFFF, 0x07F800000, 0x03FB504F3, 0x000800000
            .word 0x03F800000, 0x00000007F, 0x03E18EFE2, 0x04038AA3B
            .word 0x03E4CAF6F, 0x03EAAAABD, 0x0FF7FFFFF, 0x043BC00B5
            .word 0x041E77545, 0x0451E424B, 0x045E451C5, 0x040000000
            .word 0x0C2FC0000, 0x043000000, 0x07F7FFFFF

.text

MUL64:
    pmultuw	$v0, $a0, $a1
    dsra32	$a2, $a0, 0
    dsra32  $v1, $a1, 0
    mult    $v1, $a0, $v1
    mult1   $a2, $a2, $a1
    addu    $v1, $v1, $a2
    dsll32  $v1, $v1, 0
    jr      $ra
    daddu   $v0, $v0, $v1

memmove:
    subu    $8, $a1, $a0
    slti    $at, $8, 9
    beqz    $at, _memcpy
    nop
    bgtz    $8, small_memcpy
    move    $v0, $a0
    addu    $8, $a2, $8
    bltz    $8, _memcpy
    xor     $8, $a0, $a1
    beqz    $8, memmove_out
    move    $v0, $a0
small_rmemcpy:
    addu    $a0, $a0, $a2
    addu    $a1, $a1, $a2
    addiu   $10, $a2, -8
    bltz    $10, small_byte_rmemcpy
    nop
1:
    ldl     $8, -1($a1)
    ldr     $8, -8($a1)
    addiu   $10, $10, -8
    sdl     $8, -1($a0)
    sdr     $8, -8($a0)
    addiu   $a1, $a1, -8
    bgez    $10, 1b
    addiu   $a0, $a0, -8
    addiu   $a2, $10, 8
small_byte_rmemcpy:
    beqz    $a2, memmove_out
    nop
1:
    lbu     $8, -1($a1)
    addiu   $a2, $a2, -1
    addiu   $a0, $a0, 1
    addiu   $a1, $a1, 1
    sb      $8, -2($a0)
    bnez    $a2, 1b
    nop
memmove_out:
    jr      $ra
    move    $a2, $zero
mips_memcpy:
_memcpy:
    addu    $at, $a1, $a2
    slti    $v0, $a2, 32
    bnez    $v0, small_memcpy
    or      $v0, $zero, $a0
    xor     $8, $a1, $a0
    andi    $11, $8, 0x7
    bnez    $11, unaligned_memcpy
    andi    $10, $8, 0xF
    negu    $9, $a0
    andi    $9, $9, 0x7
    beqz    $9, try_double_word_cpy
    subu    $a2, $a2, $9
    ldr     $8, 0($a1)
    ldl     $8, 7($a1)
    addu    $a1, $a1, $9
    sdr     $8, 0($a0)
    sdl     $8, 7($a0)
    addu    $a0, $a0, $9
try_double_word_cpy:
    bnez    $10, memcpy_dword
    andi    $9, $a0, 0x8
align_quad_word:
    beqz    $9, memcpy_qword
    addiu   $10, $a2, -32
    ld      $8, 0($a1)
    addiu   $a1, $a1, 8
    sd      $8, 0($a0)
    addiu   $a0, $a0, 8
    addiu   $a2, $a2,  -8
    addiu   $10, $a2, -32
memcpy_qword:
    bltz    $10, memcpy_dword
    nop
1:
    lq      $8,  0($a1)
    addiu   $10, $10, -32
    lq      $9, 16($a1)
    addiu   $a1, $a1, 32
    sq      $8,  0($a0)
    sq      $9, 16($a0)
    bgez    $10, 1b
    addiu   $a0, $a0, 32
    beq     $zero, $zero, small_memcpy
    addiu   $a2, $10, 32
memcpy_dword:
    addiu   $10, $a2, -16
    nop
1:
    ld      $8, 0($a1)
    addiu   $10, $10, -16
    ld      $9, 8($a1)
    addiu   $a1, $a1, 16
    sd      $8, 0($a0)
    sd      $9, 8($a0)
    bgez    $10, 1b
    addiu   $a0, $a0, 16
    beq     $zero, $zero, small_memcpy
    addiu   $a2, $10, 16
unaligned_memcpy:
    negu    $9, $a1
    andi    $9, $9, 0x7
    beqz    $9, 1f
    subu    $a2, $a2, $9
    ldr     $8, 0($a1)
    ldl     $8, 7($a1)
    addu    $a1, $a1, $9
    sdr     $8, 0($a0)
    sdl     $8, 7($a0)
    addu    $a0, $a0, $9
1:
    addiu   $10, $a2, -16
    nop
1:
    ld      $8,  0($a1)
    addiu   $10, $10, -16
    ld      $9,  8($a1)
    addiu   $a1, $a1, 16
    sdr     $8,  0($a0)
    sdl     $8,  7($a0)
    sdr     $9,  8($a0)
    sdl     $9, 15($a0)
    bgez    $10, 1b
    addiu   $a0, $a0, 16
    addiu   $a2, $10, 16
    nop
small_memcpy:
    addiu   $10, $a2, -8
    bltz    $10, small_byte_memcpy
    nop
    nop
1:
    ldr     $8, 0($a1)
    ldl     $8, 7($a1)
    addiu   $10, $10, -8
    sdr     $8, 0($a0)
    sdl     $8, 7($a0)
    addiu   $a0, $a0, 8
    bgez    $10, 1b
    addiu   $a1, $a1, 8
    addiu   $a2, $10, 8
small_byte_memcpy:
    beqz    $a2, memcpy_out
    nop
1:
    lbu     $8, 0($a1)
    addiu   $a2, $a2, -1
    addiu   $a0, $a0, 1
    addiu   $a1, $a1, 1
    sb      $8, -1($a0)
    bnez    $a2, 1b
    nop
memcpy_out:
    jr      $ra
    move    $a2, $zero

mips_memset:
    beqz    $a2, 1f
    sltiu   $at, $a2, 16
    bnez    $at, 2f
    andi    $a1, $a1, 0xFF
    dsll    $at, $a1, 0x8
    or      $a1, $a1, $at
    dsll    $at, $a1, 0x10
    or      $a1, $a1, $at
    dsll32  $at, $a1, 0x0
    or      $a1, $a1, $at
    andi    $v1, $a0, 0x7
    beqz    $v1, 3f
    addiu   $a3, $zero, 8
    subu    $a3, $a3, $v1
    subu    $a2, $a2, $a3
    sdr     $a1, 0($a0)
    addu    $a0, $a0, $a3
3:
    andi    $v1, $a2, 0x1f
    subu    $a3, $a2, $v1
    beqz    $a3, 4f
    addu    $a2, $zero, $v1
    addu    $a3, $a3, $a0
5:
    sd      $a1,  0($a0)
    sd      $a1,  8($a0)
    sd      $a1, 16($a0)
    addiu   $a0, $a0, 32
    sd      $a1, -8($a0)
    bne     $a0, $a3, 5b
4:
    andi    $v1, $a2, 0x7
    subu    $a3, $a2, $v1
    beqz    $a3, 2f
    addu    $a2, $zero, $v1
    addu    $a3, $a3, $a0
6:
    addiu   $a0, $a0, 8
    beq     $a0, $a3, 2f
    sd      $a1, -8($a0)
    addiu   $a0, $a0, 8
    beq     $a0, $a3, 2f
    sd      $a1, -8($a0)
    addiu   $a0, $a0, 8
    bne     $a0, $a3, 6b
    sd      $a1, -8($a0)
2:
    beqz    $a2, 1f
    addu    $a3, $a2, $a0
7:
    addiu   $a0, $a0, 1
    beq     $a0, $a3, 1f
    sb      $a1, -1($a0)
    addiu   $a0, $a0, 1
    beq     $a0, $a3, 1f
    sb      $a1, -1($a0)
    addiu   $a0, $a0, 1
    bne     $a0, $a3, 7b
    sb      $a1, -1($a0)
1:
    jr  $ra
    nop

PowerOf2:
    pnor    $v1, $zero, $zero
    dsll32  $a1, $a1, 0
    psrlw   $v1, $v1, 31
    or      $a0, $a0, $a1
    psllw   $v0, $v1, 5
    psubw   $a0, $a0, $v1
    psubw   $v0, $v0, $v1
    plzcw   $a0, $a0
    psubw   $v0, $v0, $a0
    sw      $v0, 0($a2)
    dsrl32  $v0, $v0, 0
    jr      $ra
    sw      $v0, 0($a3)

PowF:
    lui     $v0, %hi( s_Const )
    mfc1    $8, $f12
    addiu   $v0, $v0, %lo( s_Const )
    cvt.w.s $f3, $f13
    lw      $9,  0($v0)
    lw      $10,  4($v0)
    lw      $v1,  8($v0)
    lw      $15, 12($v0)
    lw      $11, 16($v0)
    mfc1    $at, $f3
    and     $12, $8, $9
    sll     $at, $at, 31
    and     $13, $8, $10
    or      $12, $12, $11
    mtc1    $11, $f11
    srl     $13, $13, 23
    pcgtw   $v1, $12, $v1
    pceqw   $14, $zero, $13
    sub     $13, $13, $v1
    and     $v1, $v1, $15
    lw      $15, 20($v0)
    sub     $12, $12, $v1
    sub     $13, $13, $15
    mtc1    $12, $f2
    sub.s   $f3, $f2, $f11
    add.s   $f2, $f2, $f11
    div.s   $f7, $f11, $f2
    mtc1    $zero, $f8
    lwc1    $f5, 24($v0)
    lwc1    $f6, 28($v0)
    lwc1    $f9, 32($v0)
    lwc1    $f10, 36($v0)
    lw      $15,  40($v0)
    mtc1    $13, $f4
    mul.s   $f3, $f3, $f7
    cvt.s.w $f4, $f4
    mul.s   $f2, $f3, $f3
    mul.s   $f3, $f3, $f6
    mul.s   $f5, $f5, $f2
    mul.s   $f2, $f2, $f3
    add.s   $f5, $f5, $f9
    mul.s   $f5, $f5, $f2
    add.s   $f5, $f5, $f10
    mul.s   $f2, $f2, $f5
    and     $15, $15, $14
    add.s   $f3, $f3, $f2
    nor     $14, $14, $14
    add.s   $f3, $f3, $f4
    mfc1    $9, $f3
    and     $14, $14, $9
    mtc1    $14, $f4
    mul.s   $f4, $f4, $f13
    mfc1    $14, $f4
    or      $14, $14, $15
    mtc1    $14, $f4
    cvt.w.s $f1, $f4
    lwc1    $f5, 44($v0)
    mfc1    $15, $f1
    cvt.s.w $f1, $f1
    lwc1    $f2, 48($v0)
    sub.s   $f4, $f4, $f1
    lwc1    $f6, 52($v0)
    mul.s   $f3, $f4, $f4
    lwc1    $f7, 56($v0)
    add.s   $f5, $f5, $f3
    mul.s   $f2, $f2, $f3
    mul.s   $f5, $f5, $f3
    add.s   $f2, $f2, $f6
    lwc1    $f6, 60($v0)
    add.s   $f5, $f5, $f7
    mul.s   $f2, $f2, $f4
    sub.s   $f5, $f5, $f2
    mul.s   $f2, $f2, $f6
    div.s   $f7, $f11, $f5
    and     $at, $8, $at
    lw      $8, 64($v0)
    lw      $9, 68($v0)
    sll     $15, $15, 23
    pcgtw   $10, $14, $8
    sra     $12, $14, 31
    sra     $13, $8, 31
    and     $12, $12, $13
    mul.s   $f2, $f2, $f7
    xor     $10, $10, $12
    pcgtw   $11, $14, $9
    pceqw   $12, $14, $8
    add.s   $f2, $f2, $f11
    pceqw   $13, $14, $9
    or      $10, $10, $12
    or      $11, $11, $13
    lw      $9, 72($v0)
    mfc1    $t8, $f2
    add     $15, $15, $t8
    and     $9, $9, $11
    and     $10, $10, $15
    nor     $11, $11, $11
    and     $11, $11, $10
    or      $11, $11, $9
    xor     $11, $11, $at
    jr      $ra
    mtc1    $11, $f0

memcpy_swap16:
    srl     $at, $a2, 5
    beq     $at, $zero, 1f
    andi    $a2, $a2, 31
2:
    lq      $8,  0($a1)
    lq      $9, 16($a1)
    addiu   $a0, $a0, 32
    addiu   $a1, $a1, 32
    addiu   $at, $at, -1
    psllh   $10, $8, 8
    psrlh   $8, $8, 8
    psllh   $11, $9, 8
    psrlh   $9, $9, 8
    por     $8, $8, $10
    por     $9, $9, $11
    sq      $8, -32($a0)
    bgtz    $at, 2b
    sq      $9, -16($a0)
1:
    beq     $a2, $zero, 3f
    nop
4:
    lhu     $8, 0($a1)
    addiu   $a0, $a0,  2
    addiu   $a1, $a1,  2
    addiu   $a2, $a2, -2
    sll     $9, $8, 8
    srl     $8, $8, 8
    or      $8, $8, $9
    bgtz    $a2, 4b
    sh      $8, -2($a0)
3:
    jr      $ra

pcm_syn1:
    pnor  $v1, $zero, $zero
    lw    $a1, 0($a1)
    psllw $v0, $v1, 31
    psrlw $v1, $v1, 17
    psraw $v0, $v0, 16
    srl   $at, $a2, 4
    beq   $at, $zero, 1f
    andi  $a2, $a2, 15
2:
    lqc2  $vf1,  0($a1)
    lqc2  $vf2, 16($a1)
    lqc2  $vf3, 32($a1)
    lqc2  $vf4, 48($a1)
    addiu $a1, $a1, 64
    addiu $at, $at, -1
    vftoi0.xyzw   $vf1, $vf1
    vftoi0.xyzw   $vf2, $vf2
    vftoi0.xyzw   $vf3, $vf3
    vftoi0.xyzw   $vf4, $vf4
    qmfc2 $8, $vf1
    qmfc2 $9, $vf2
    qmfc2 $10, $vf3
    qmfc2 $11, $vf4
    pmaxw $8, $v0, $8
    pmaxw $9, $v0, $9
    pmaxw $10, $v0, $10
    pmaxw $11, $v0, $11
    pminw $8, $v1, $8
    pminw $9, $v1, $9
    pminw $10, $v1, $10
    pminw $11, $v1, $11
    ppach $8, $9, $8
    ppach $10, $11, $10
    sq    $8,  0($a0)
    sq    $10, 16($a0)
    bgtz  $at, 2b
    addiu $a0, $a0, 32
1:
    beq   $a2, $zero, 3f
    nop
4:
    lwc1  $f1, 0($a1)
    cvt.w.s   $f1, $f1
    addiu $a1, $a1, 4
    addiu $a0, $a0, 2
    addiu $a2, $a2, -1
    mfc1  $8, $f1
    pmaxw $8, $v0, $8
    pminw $8, $v1, $8
    bgtz  $a2, 4b
    sh    $8, -2($a0)
3:
    jr    $ra

pcm_syn2:
    pnor  $v1, $zero, $zero
    lw    $a3, 0($a1)
    lw    $a1, 4($a1)
    psllw $v0, $v1, 31
    psrlw $v1, $v1, 17
    psraw $v0, $v0, 16
    srl   $at, $a2, 3
    beq   $at, $zero, 1f
    andi  $a2, $a2, 7
2:
    lqc2  $vf1,  0($a3)
    lqc2  $vf2, 16($a3)
    lqc2  $vf3,  0($a1)
    lqc2  $vf4, 16($a1)
    addiu $a3, $a3, 32
    addiu $a1, $a1, 32
    vftoi0.xyzw   $vf1, $vf1
    vftoi0.xyzw   $vf2, $vf2
    vftoi0.xyzw   $vf3, $vf3
    vftoi0.xyzw   $vf4, $vf4
    addiu $at, $at, -1
    qmfc2 $8, $vf1
    qmfc2 $9, $vf2
    qmfc2 $10, $vf3
    qmfc2 $11, $vf4
    pmaxw $8, $v0, $8
    pmaxw $9, $v0, $9
    pmaxw $10, $v0, $10
    pmaxw $11, $v0, $11
    pminw $8, $v1, $8
    pminw $9, $v1, $9
    pminw $10, $v1, $10
    pminw $11, $v1, $11
    pinteh    $8, $10, $8
    pinteh    $9, $11, $9
    sq    $8,  0($a0)
    sq    $9, 16($a0)
    bgtz  $at, 2b
    addiu $a0, $a0, 32
1:
    beq   $a2, $zero, 3f
    nop
4:
    lwc1  $f1, 0($a3)
    lwc1  $f2, 0($a1)
    cvt.w.s   $f1, $f1
    cvt.w.s   $f2, $f2
    addiu $a3, $a3, 4
    addiu $a1, $a1, 4
    addiu $a0, $a0, 4
    addiu $a2, $a2, -1
    mfc1  $8, $f1
    mfc1  $9, $f2
    pinteh    $8, $9, $8
    pmaxw $8, $v0, $8
    pminw $8, $v1, $8
    bgtz  $a2, 4b
    sw    $8, -4($a0)
3:
    jr    $ra

pcm_synN:
    sll     $a2, $a2, 2
    lui     $9, %hi( s_MuxConst )
    addiu   $9, $9, %lo( s_MuxConst )
    lw      $13,  4($a1)                # t5 = ch1
    lw      $a3,  8($a1)                # a3 = ch2
    lw      $8, 12($a1)                # t0 = ch3
    lqc2    $vf1,  0($9)              # vf1 = DM_MUL
    lqc2    $vf2, 16($9)              # vf2 = RSQRT2 * DM_MUL
    lw      $9, 16($a1)                # t1 = ch4
    lw      $a1,  0($a1)                # a1 = ch0
    addu    $12, $13, $a2
    pnor    $v1, $zero, $zero
    psllw   $v0, $v1, 31
    psrlw   $v1, $v1, 17
    psraw   $v0, $v0, 16
1:
    lqc2    $vf3, 0($13)               # vf3 = ch1
    lqc2    $vf4, 0($a1)               # vf4 = ch0
    lqc2    $vf5, 0($8)               # vf5 = ch3
    lqc2    $vf6, 0($a3)               # vf6 = ch2
    lqc2    $vf7, 0($9)               # vf7 = ch4
.ifdef .gasversion.
    vmula.xyzw  $ACC, $vf3, $vf1
    vmadda.xyzw $ACC, $vf4, $vf2
.else
    vmula.xyzw  ACC, $vf3, $vf1
    vmadda.xyzw ACC, $vf4, $vf2
.endif
    vmadd.xyzw  $vf3, $vf5, $vf2
.ifdef .gasversion.
    vmula.xyzw  $ACC, $vf6, $vf1
    vmadda.xyzw $ACC, $vf4, $vf2
.else
    vmula.xyzw  ACC, $vf6, $vf1
    vmadda.xyzw ACC, $vf4, $vf2
.endif
    vmadd.xyzw  $vf4, $vf7, $vf2
    vftoi0.xyzw $vf3, $vf3
    addiu   $13, $13, 16
    addiu   $a1, $a1, 16
    vftoi0.xyzw $vf4, $vf4
    addiu   $8, $8, 16
    addiu   $a3, $a3, 16
    addiu   $9, $9, 16
    qmfc2   $10, $vf3
    qmfc2   $11, $vf4
    pmaxw   $10, $v0, $10
    pmaxw   $11, $v0, $11
    pminw   $10, $v1, $10
    pminw   $11, $v1, $11
    pinteh  $10, $11, $10
    sq      $10, 0($a0)
    bne     $13, $12, 1b
    addiu   $a0, $a0, 16
    jr      $ra

strlen:
    andi    $v0, $a0, 7
    bnez    $v0, 4f
    addu    $a3, $zero, $a0
    andi    $v1, $a0, 15
    ori     $v0, $zero, 0x0101
    addu    $a1, $zero, $a0
    bnez    $v1, 2f
    pcpyh   $v0, $v0
    lq      $v1, 0($a1)
    pcpyld  $8, $v0, $v0
    ori     $a0, $zero, 0x8080
    psubb   $v0, $v1, $8
    pcpyh   $a0, $a0
    pnor    $v1, $zero, $v1
    pcpyld  $9, $a0, $a0
    pand    $v0, $v0, $v1
    pand    $v0, $v0, $9
    pcpyud  $v1, $v0, $8
    or      $a2, $v1, $v0
    bnezl   $a2, 4f
    addu    $a0, $zero, $a1
    addiu   $a1, $a1, 16
1:
    lq      $v0, 0($a1)
    pnor    $v1, $zero, $v0
    psubb   $v0, $v0, $8
    pand    $v0, $v0, $v1
    pand    $a0, $v0, $9
    pcpyud  $v1, $a0, $a2
    or      $v1, $v1, $a0
    beqzl   $v1, 1b
    addiu   $a1, $a1, 16
    beq     $zero, $zero, 4f
    addu    $a0, $zero, $a1
2:
    ld      $v1, 0($a1)
    ori     $a0, $zero, 0x8080
    dsubu   $v0, $v1, $v0
    pcpyh   $a0, $a0
    nor     $v1, $zero, $v1
    and     $v0, $v0, $v1
    and     $v0, $v0, $a0
    bnezl   $v0, 4f
    addu    $a0, $zero, $a1
    ori     $a2, $zero, 0x0101
    addiu   $a1, $a1, 8
    pcpyh   $a2, $a2
3:
    ld      $v0, 0($a1)
    nor     $v1, $zero, $v0
    dsubu   $v0, $v0, $a2
    and     $v0, $v0, $v1
    and     $v0, $v0, $a0
    beqzl   $v0, 3b
    addiu   $a1, $a1, 8
    addu    $a0, $zero, $a1
4:
    lb      $v0, 0($a0)
    nop
    nop
    nop
    nop
    bnezl   $v0, 4b
    addiu   $a0, $a0, 1
    jr      $ra
    subu    $v0, $a0, $a3

strcat:
    addiu   $sp, $sp, -32
    sq      $s0,  0($sp)
    addu    $s0, $zero, $a0
    andi    $v0, $s0,0x7
    bnez    $v0, 4f
    sw      $ra, 16($sp)
    andi    $v0, $s0, 15
    ori     $v1, $zero, 0x0101
    ori     $a0, $zero, 0x8080
    pcpyh   $v1, $v1
    pcpyh   $a0, $a0
    bnez    $v0, 2f
    ld      $a2, 0($s0)
    lq      $v0, 0($s0)
    pcpyld  $a3, $v1, $v1
    pcpyld  $8, $a0, $a0
    psubb   $v1, $v0, $a3
    pnor    $v0, $zero, $v0
    pand    $v1, $v1, $v0
    pand    $v1, $v1, $8
    pcpyud  $v0, $v1, $v1
    or      $v1, $v0, $v1
    bnez    $v1, 4f
    addu    $a0, $zero, $s0
    addiu   $a2, $a0, 16
1:
    lq      $v0, 0($a2)
    pnor    $v1, $zero, $v0
    psubb   $v0, $v0, $a3
    pand    $v0, $v0, $v1
    pand    $v0, $v0, $8
    pcpyud  $v1, $v0, $v0
    or      $v0, $v0, $v1
    beqzl   $v0, 1b
    addiu   $a2, $a2, 16
    beq     $zero, $zero, 4f
    addu    $a0, $zero, $a2

2:
    addu    $a3, $zero, $v1
    addu    $8, $zero, $a0
    dsubu   $v1, $a2, $v1
    nor     $v0, $zero, $a2
    and     $v1, $v1, $v0
    and     $v1, $v1, $a0
    bnez    $v1, 4f
    addu    $a0, $zero, $s0
    addiu   $a2, $s0, 8
3:
    ld      $v0, 0($a2)
    nor     $v1, $zero, $v0
    dsubu   $v0, $v0, $a3
    and     $v0, $v0, $v1
    and     $v0, $v0, $8
    beqzl   $v0, 3b
    addiu   $a2, $a2, 8
    addu    $a0, $zero, $a2
4:
    lb      $v0, 0($a0)
    nop
    nop
    nop
    nop
    bnezl   $v0, 4b
    addiu   $a0, $a0, 1
    bgezal  $zero, _strcpy
    nop
    addu    $v0, $zero, $s0
    lw      $ra, 16($sp)
    lq      $s0,  0($sp)
    jr      $ra
    addiu   $sp, $sp, 32

strcpy :
_strcpy:
    addu    $a3, $zero, $a0
    or      $8, $a1, $a3
    andi    $v0, $8, 7
    bnez    $v0, 5f
    addu    $v1, $zero, $a3
    andi    $v0, $8, 15
    ori     $9, $zero, 0x0101
    ori     $a0, $zero, 0x8080
    pcpyh   $9, $9
    pcpyh   $a0, $a0
    bnezl   $v0, 2f
    ld      $10, 0($a1)
    pcpyld  $10, $9, $9
    lq      $9, 0($a1)
    pcpyld  $8, $a0, $a0
    psubb   $v0, $9, $10
    pnor    $v1, $zero, $9
    pand    $v0, $v0, $v1
    pand    $v0, $v0, $8
    pcpyud  $a0, $v0, $9
    or      $v1, $v0, $a0
    bnez    $v1, 4f
    addu    $a2, $zero, $a3
1:
    sq      $9, 0($a2)
    addiu   $a1, $a1, 16
    lq      $9, 0($a1)
    psubb   $v0, $9, $10
    pnor    $v1, $zero, $9
    pand    $v0, $v0, $v1
    pand    $v0, $v0, $8
    pcpyud  $a0, $v0, $9
    or      $v1, $v0, $a0
    beqz    $v1, 1b
    addiu   $a2, $a2, 16
    beq     $zero, $zero, 5f
    addu    $v1, $zero, $a2
2:
    dsubu   $v0, $10, $9
    nor     $v1, $zero, $10
    and     $v0, $v0, $v1
    and     $v0, $v0, $a0
    bnez    $v0, 4f
    addu    $a2, $zero, $a3
3:
    sd      $10, 0($a2)
    addiu   $a1, $a1, 8
    ld      $10, 0($a1)
    nor     $v0, $zero, $10
    dsubu   $v1, $10, $9
    and     $v1, $v1, $v0
    and     $v1, $v1, $a0
    beqz    $v1, 3b
    addiu   $a2, $a2, 8
4:
    addu    $v1, $zero, $a2
5:
    lbu     $v0, 0($a1)
    addiu   $a1, $a1, 1
    sb      $v0, 0($v1)
    sll     $v0, $v0, 24
    addiu   $v1, $v1, 1
    bnez    $v0, 5b
    nop
    jr      $ra
    addu    $v0, $zero, $a3

strncmp:
    bnez    $a2, 2f
    or      $v1, $a0, $a1
1:
    jr      $ra
    xor     $v0, $v0, $v0
2:
    andi    $v0, $v1, 7
    bnez    $v0, 8f
    addu    $v0, $zero, $a2
    andi    $v0, $v1, 15
    sltiu   $a3, $a2, 16
    ori     $9, $zero, 0x0101
    or      $v0, $v0, $a3
    pcpyh   $9, $9
    bnez    $v0, 4f
    addu    $a3, $zero, $a0
    lq      $v1, 0($a0)
    pcpyld  $10, $9, $9
    lq      $v0, 0($a1)
    ori     $8, $zero, 0x8080
    pcpyh   $8, $8
    psubw   $v1, $v1, $v0
    pcpyld  $9, $8, $8
    pcpyud  $v0, $v1, $a0
    addu    $8, $zero, $a1
    or      $v1, $v0, $v1
    bnez    $v1, 8f
    addu    $v0, $zero, $a2
    addiu   $a2, $a2, -16
3:
    beqz    $a2, 1b
    nop
    lq      $v0, 0($a3)
    pnor    $v1, $zero, $v0
    psubb   $v0, $v0, $10
    pand    $v0, $v0, $v1
    pand    $v1, $v0, $9
    pcpyud  $v0, $v1, $a0
    or      $v0, $v0, $v1
    bnez    $v0, 1b
    addiu   $a3, $a3, 16
    sltiu   $v0, $a2, 16
    lq      $v1, 0($a3)
    bnez    $v0, 6f
    addiu   $8, $8, 16
    lq      $v0, 0($8)
    psubw   $v1, $v1, $v0
    pcpyud  $v0, $v1, $a0
    or      $v0, $v0, $v1
    beqzl   $v0, 3b
    addiu   $a2, $a2, -16
    beq     $zero, $zero, 7f
    addu    $a0, $zero, $a3
4:
    sltiu   $v0, $a2, 8
    bnez    $v0, 6f
    addu    $8, $zero, $a1
    ld      $v1, 0($a0)
    ld      $v0, 0($a1)
    bne     $v1, $v0, 8f
    addu    $v0, $zero, $a2
    addiu   $a2, $a2, -8
    ori     $10, $zero, 0x8080
    pcpyh   $10, $10
5:
    beqz    $a2, 1b
    nop
    ld      $v0, 0($a3)
    nor     $v1, $zero, $v0
    dsubu   $v0, $v0, $9
    and     $v0, $v0, $v1
    and     $v0, $v0, $10
    bnez    $v0, 1b
    addiu   $a3, $a3, 8
    sltiu   $v0, $a2, 8
    bnez    $v0, 6f
    addiu   $8, $8, 8
    ld      $v1, 0($a3)
    ld      $v0, 0($8)
    beql    $v1, $v0, 5b
    addiu   $a2, $a2, -8
6:
    addu    $a0, $zero, $a3
7:
    addu    $a1, $zero, $8
    addu    $v0, $zero, $a2
8:
    beqz    $v0, 11f
    addiu   $a2, $a2, -1
    beq     $zero, $zero, 10f
    lb      $v1, 0($a0)
    nop
9:
    beqz    $a2, 1b
    nop
    beqz    $a3, 1b
    addiu   $a0, $a0, 1
    addiu   $a1, $a1, 1
    lb      $v1, 0($a0)
    addiu   $a2, $a2, -1
10:
    lb      $v0, 0($a1)
    beq     $v1, $v0, 9b
    lbu     $a3, 0($a0)
11:
    lbu     $v0, 0($a1)
    lbu     $v1, 0($a0)
    jr      $ra
    subu    $v0, $v1, $v0

strncpy:
    addu    $8, $zero, $a0
    or      $a3, $a1, $a0
    addiu   $10, $zero, 16
    andi    $v0, $a3, 7
    addiu   $9, $zero, 8
    bnez    $v0, 4f
    andi    $v0, $a3, 15
    movz    $9, $10, $v0
    bnez    $v0, 1f
    sltu    $v0, $a2, $9
    bnez    $v0, 4f
    nop
    ori     $a3, $zero, 0x0101
    lq      $v1, 0($a1)
    pcpyh   $a3, $a3
    pcpyld  $9, $a3, $a3
    pnor    $v1, $zero, $v1
    ori     $a3, $zero, 0x8080
    pcpyh   $a3, $a3
    psubb   $v0, $v1, $9
    pcpyld  $10, $a3, $a3
    pand    $v0, $v0, $v1
    pand    $v0, $v0, $10
    pcpyud  $v1, $v0, $a0
    or      $v1, $v0, $v1
    bnez    $v1, 3f
    addu    $a3, $zero, $8
    lq      $v1, 0($a1)
    addiu   $a2, $a2, -16
    addiu   $a1, $a1, 16
    sltiu   $v0, $a2, 16
    sq      $v1, 0($a3)
    bnez    $v0, 3f
    addiu   $a3, $a3, 16
    lq      $v0, 0($a1)
    pnor    $v1, $zero, $v0
    psubb   $v0, $v0, $9
    pand    $v0, $v0, $v1
    pand    $v0, $v0, $10
    pcpyud  $v1, $v0, $a0
    or	    $v0, $v0, $v1
    beqzl   $v0, 2f
    lq      $v1, 0($a1)
    beq     $zero, $zero, 4f
    addu    $a0, $zero, $a3
1:
    bnez    $v0, 4f
    nop
    ld      $v1, 0($a1)
    ori     $9, $zero, 0x0101
    ori     $10, $zero, 0x8080
    pcpyh   $9, $9
    pcpyh   $10, $10
    dsubu   $v0, $v1, $9
    nor     $v1, $zero, $v1
    and     $v0, $v0, $v1
    and     $v0, $v0, $10
    bnez    $v0, 3f
    addu    $a3, $zero, $8
    ld      $v1, 0($a1)
2:
    addiu   $a2, $a2, -8
    addiu   $a1, $a1, 8
    sltiu   $v0, $a2, 8
    sd      $v1, 0($a3)
    bnez    $v0, 3f
    addiu   $a3, $a3, 8
    ld      $v0, 0($a1)
    nor     $v1, $zero, $v0
    dsubu   $v0, $v0, $9
    and     $v0, $v0, $v1
    and     $v0, $v0, $10
    beqzl   $v0, 2b
    ld      $v1, 0($a1)
3:
    addu    $a0, $zero, $a3
4:
    beqz    $a2, 6f
    addu    $v0, $zero, $a2
    lbu     $v0, 0($a1)
    addiu   $a2, $a2, -1
    addiu   $a1, $a1, 1
    sb      $v0, 0($a0)
    sll     $v0, $v0, 24
    bnez    $v0, 4b
    addiu   $a0, $a0, 1
    addu    $v0, $zero, $a2
    beqz    $v0, 6f
    addiu   $a2, $a2, -1
5:
    sb      $zero, 0($a0)
    addu    $v0, $zero, $a2
    addiu   $a0, $a0, 1
    addiu   $a2, $a2, -1
    nop
    bnez    $v0, 5b
    nop
6:
    jr      $ra
    addu    $v0, $zero, $8

strchr:
_strchr:
    andi    $v0, $a0, 7
    bnez    $v0, 5f
    andi    $a1, $a1, 0xFF
    dsll    $v1, $a1, 8
    lui     $a2, 0x0101
    ori     $a2, $zero, 0x0101
    daddu   $10, $v1, $a1
    pcpyh   $a2, $a2
    andi    $v1, $a0, 15
    dsll    $v0, $10, 16
    ori     $8, $zero, 0x8080
    daddu   $v0, $v0, $10
    pcpyh   $8, $8
    dsll32  $10, $v0, 0
    bnez    $v1, 2f
    daddu   $a3, $v0, $10
1:
    lq      $9, 0($a0)
    pcpyld  $10, $a2, $a2
    pnor    $v1, $zero, $9
    psubb   $v0, $9, $10
    pcpyld  $a2, $8, $8
    pand    $v0, $v0, $v1
    pcpyld  $8, $a3, $a3
    pand    $v0, $v0, $a2
    pcpyud  $v1, $v0, $a3
    or      $v1, $v0, $v1
    bnezl   $v1, 6f
    lbu     $v0, 0($a0)
    pxor    $v0, $9, $8
    psubb   $v1, $v0, $10
    pnor    $v0, $zero, $v0
    ori     $8, $zero, 0x8080
    pand    $v1, $v1, $v0
    pcpyh   $8, $8
    pand    $v1, $v1, $a2
    ori     $a2, $zero, 0x0101
    pcpyud  $v0, $v1, $a1
    pcpyh   $a2, $a2
    or      $v1, $v0, $v1
    beqzl   $v1, 1b
    addiu   $a0, $a0, 16
    beq     $zero, $zero, 6f
    lbu     $v0, 0($a0)
2:
    ld      $9, 0($a0)
    nor     $v1, $zero, $9
    dsubu   $v0, $9, $a2
    and     $v0, $v0, $v1
    and     $v0, $v0, $8
    bnezl   $v0, 6f
    lbu     $v0, 0($a0)
    xor     $v0, $9, $a3
    dsubu   $v1, $v0, $a2
    nor     $v0, $zero, $v0
    and     $v1, $v1, $v0
    and     $v1, $v1, $8
    bnezl   $v1, 6f
    lbu     $v0, 0($a0)
    addu    $9, $zero, $a2
    addiu   $a0, $a0, 8
3:
    ld      $a2, 0($a0)
    dsubu   $v0, $a2, $9
    nor     $v1, $zero, $a2
    and     $v0, $v0, $v1
    and     $v0, $v0, $8
    bnez    $v0, 5f
    xor     $v0, $a2, $a3
    nor     $v1, $zero, $v0
    dsubu   $v0, $v0, $9
    and     $v0, $v0, $v1
    and     $v0, $v0, $8
    beqzl   $v0, 3b
    addiu   $a0, $a0, 8
    beq     $zero, $zero, 6f
    lbu     $v0, 0($a0)

4:
    beql    $v0, $a1, 7f
    lbu     $v1, 0($a0)
    addiu   $a0, $a0, 1
5:
    lbu     $v0, 0($a0)
6:
    bnez    $v0, 4b
    nop
    lbu     $v1, 0($a0)
7:
    xor     $v0, $v0, $v0
    xor     $v1, $v1, $a1
    jr      $ra
    movz    $v0, $a0, $v1

strcmp:
    or      $8, $a0, $a1
    andi    $v0, $8, 7
    bnezl   $v0, 7f
    lb      $v0, 0($a0)
    andi    $9, $8, 15
    ori     $a3, $zero, 0x0101
    ori     $a2, $zero, 0x8080
    pcpyh   $a3, $a3
    pcpyh   $a2, $a2
    bnez    $9, 3f
    ld      $v0, 0($a1)
    lq      $v1, 0($a0)
    pcpyld  $8, $a3, $a3
    lq      $v0, 0($a1)
    pcpyld  $10, $a2, $a2
    psubw   $a3, $v0, $v1
    pcpyud  $a2, $a3, $a0
    or      $v1, $a2, $a3
    bnezl   $v1, 7f
    lb      $v0, 0($a0)
    lq      $v0, 0($a0)
    pnor    $v1, $zero, $v0
1:
    psubb   $v0, $v0, $8
    pand    $v0, $v0, $v1
    pand    $v0, $v0, $10
    pcpyud  $v1, $v0, $a0
    or      $a2, $v1, $v0
    beqz    $a2, 2f
    addiu   $a0, $a0, 16
    jr      $ra
    xor     $v0, $v0, $v0
2:
    addiu   $a1, $a1, 16
    lq      $v0, 0($a0)
    lq      $v1, 0($a1)
    psubw   $a3, $v0, $v1
    pcpyud  $a2, $a3, $a0
    or      $9, $a2, $a3
    beqzl   $9, 1b
    pnor    $v1, $zero, $v0
    beq     $zero, $zero, 7f
    lb      $v0, 0($a0)
3:
    ld      $v1, 0($a0)
    bnel    $v1, $v0, 7f
    lb      $v0, 0($a0)
    ld      $v0, 0($a0)
    nor     $8, $zero, $v0
4:
    dsubu   $v0, $v0, $a3
    and     $v0, $v0, $8
    and     $v0, $v0, $a2
    beqz    $v0, 5f
    addiu   $a0, $a0, 8
    jr      $ra
    xor     $v0, $v0, $v0
5:
    addiu   $a1, $a1, 8
    ld      $v0, 0($a0)
    ld      $v1, 0($a1)
    beql    $v1, $v0, 4b
    nor     $8, $zero, $v0
    beq     $zero, $zero, 7f
    lb      $v0, 0($a0)
6:
    sll     $v0, $v1, 24
    lb      $v1, 0($a1)
    sra     $v0, $v0, 24
    bnel    $v0, $v1, 8f
    lbu     $v1, 0($a0)
    addiu   $a0, $a0, 1
    addiu   $a1, $a1, 1
    lb      $v0, 0($a0)
7:
    bnez    $v0, 6b
    lbu     $v1, 0($a0)
8:
    lbu     $v0, 0($a1)
    jr      $ra
    subu    $v0, $v1, $v0

strrchr:
    addu    $v0, $zero, $a0
    pcpyld  $ra, $ra, $ra
    pcpyld  $s0, $s0, $s0
    pcpyld  $s1, $s1, $s1
    addu    $s0, $zero, $a1
    beq     $a1, $zero, 1f
    xor     $s1, $s1, $s1
3:
    addu    $a0, $zero, $v0
    bgezal  $zero, _strchr
    addu    $a1, $zero, $s0
    bnezl   $v0, 2f
    addu    $s1, $zero, $v0
4:
    addu    $v0, $zero, $s1
    pcpyud  $ra, $ra, $ra
    pcpyud  $s0, $s0, $s0
    jr      $ra
    pcpyud  $s1, $s1, $s1
2:
    beq     $zero, $zero, 3b
    addiu   $v0, $v0, 1
1:
    bgezal  $zero, _strchr
    nop
    beq     $zero, $zero, 4b
    addu    $s1, $zero, $v0

strstr:
    lb      $15, 0($a0)
    bnez    $15, 1f
    addu    $v0, $zero, $a0
    lb      $15, 0($a1)
    jr      $ra
    movn    $v0, $zero, $15
1:
    xor     $12, $12, $12
3:
    addu    $15, $a1, $12
    lb      $13, 0($15)
    beqz    $13, 2f
    addu    $14, $v0, $12
    lb      $15, 0($14)
    beq     $13, $15, 3b
    addiu   $12, $12, 1
    addiu   $v0, $v0, 1
    lb      $15, 0($v0)
    bnezl   $15, 3b
    xor     $12, $12, $12
    xor     $v0, $v0, $v0
2:
    jr      $ra
    nop

strpbrk:
    lbu     $13, 0($a0)
    addu    $12, $zero, $a1
    beqz    $13, 1f
    xor     $v0, $v0, $v0
6:
    lbu     $14, 0($12)
    addu    $a1, $zero, $12
    beqz    $14, 2f
    addu    $15, $zero, $14
    sll     $13, $13, 24
    sra     $13, $13, 24
4:
    sll     $15, $15, 24
    sra     $15, $15, 24
    beql    $13, $15, 3f
    sll     $v0, $14, 24
    addiu   $a1, $a1, 1
    lbu     $14, 0($a1)
    bnez    $14, 4b
    addu    $15, $zero, $14
2:
    sll     $v0, $14, 24
3:
    sra     $v0, $v0, 24
    bnezl   $v0, 5f
    movz    $a0, $zero, $v0
    addiu   $a0, $a0, 1
    lbu     $15, 0($a0)
    bnez    $15, 6b
    addu    $13, $zero, $15
    movz    $a0, $zero, $v0
5:
    addu    $v0, $zero, $a0
1:
    jr      $ra
    nop
