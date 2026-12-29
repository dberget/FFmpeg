/* Machine code for arm64 Macs, made by Ouro. Nothing for any other. */
#include "config.h"
#if ARCH_AARCH64 && defined(__APPLE__) && !defined(NO_OURO_LOOPS)
    .section __TEXT,__text,regular,pure_instructions
    .globl _ouro_sums3
    .p2align 6
_ouro_sums3:
    .long 0xaa0003e7, 0xaa0103e6, 0xaa0203e9
    adrp x0, l_ouro_sums3_table2@PAGE
    add x0, x0, l_ouro_sums3_table2@PAGEOFF
    .long 0x3dc00003, 0xd2e00001, 0x4f00e401, 0x4f00e422, 0xd503201f, 0xd503201f, 0xd503201f, 0x91004020
    .long 0xeb0000df, 0x5400010b, 0x3ce168e0, 0x4e030000, 0x6e829401, 0x91003021, 0x91004020, 0xeb0000df
    .long 0x54ffff4a, 0xd2e00003, 0xd2e00004, 0xd2e00005, 0xd503201f, 0xd503201f, 0xd503201f, 0x91000c22
    .long 0xeb0200df, 0x5400018b, 0x8b0100e1, 0x39400020, 0x8b000063, 0x39400420, 0x8b000084, 0x39400820
    .long 0x8b0000a5, 0xaa0203e1, 0x91000c22, 0xeb0200df, 0x54fffeca, 0x9e660021, 0x4e183c26, 0x92407c20
    .long 0x8b030002, 0x8b418080, 0x29000122, 0x92407cc0, 0x8b050000, 0x29017d20, 0xd65f03c0, 0x00000000
    .long 0x00000000, 0x00000000, 0x00000000

    .section __TEXT,__const
    .p2align 6
l_ouro_sums3_table2:
    .byte 0,3,6,9,1,4,7,10,2,5,8,11,255,255,255,255
    .space 128
#endif
