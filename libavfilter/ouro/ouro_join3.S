/* Machine code for arm64 Macs, made by Ouro. Nothing for any other. */
#include "config.h"
#if ARCH_AARCH64 && defined(__APPLE__) && !defined(NO_OURO_LOOPS)
    .section __TEXT,__text,regular,pure_instructions
    .globl _ouro_join3
    .p2align 6
_ouro_join3:
    .long 0xd10043ff, 0xf90003fe, 0xaa0003e7, 0xaa0103e5, 0xaa0203e3
    adrp x0, l_ouro_join3_table4@PAGE
    add x0, x0, l_ouro_join3_table4@PAGEOFF
    adrp x1, l_ouro_join3_table5@PAGE
    add x1, x1, l_ouro_join3_table5@PAGEOFF
    adrp x2, l_ouro_join3_table6@PAGE
    add x2, x2, l_ouro_join3_table6@PAGEOFF
    .long 0x3dc00006, 0x3dc00025, 0x3dc00044, 0xd2e00002, 0xd280007e, 0x91004041, 0xeb0100bf, 0x5400020b
    .long 0x3ce268e1, 0x3ce26862, 0x3ce26883, 0x9b1e7c40, 0x4e064020, 0x8b0000c0, 0x3d800000, 0x4e054020
    .long 0x3d800400, 0x4e044020, 0x3d800800, 0xaa0103e2, 0x91004041, 0xeb0100bf, 0x54fffe4a, 0xd280007e
    .long 0xd503201f, 0xeb05005f, 0x5400018a, 0x9b1e7c41, 0x386268e0, 0x8b0100c1, 0x39000020, 0x38626860
    .long 0x39000420, 0x38626880, 0x39000820, 0x91000442, 0xeb05005f, 0x54fffecb, 0xf94003fe, 0x910043ff
    .long 0xd65f03c0, 0x00000000, 0x00000000, 0x00000000, 0x00000000

    .section __TEXT,__const
    .p2align 6
l_ouro_join3_table4:
    .byte 0,16,32,1,17,33,2,18,34,3,19,35,4,20,36,5
    .space 128
    .p2align 6
l_ouro_join3_table5:
    .byte 21,37,6,22,38,7,23,39,8,24,40,9,25,41,10,26
    .space 128
    .p2align 6
l_ouro_join3_table6:
    .byte 42,11,27,43,12,28,44,13,29,45,14,30,46,15,31,47
    .space 128
#endif
