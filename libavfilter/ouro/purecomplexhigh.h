#ifndef AVFILTER_OURO_PURECOMPLEXHIGH_H
#define AVFILTER_OURO_PURECOMPLEXHIGH_H
// purecomplexhigh.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   r0: bytes, n long, only read
//   r1: bytes, as long as the program looks into it, which nobody asks, only read
//   r2: bytes, as long as the program looks into it, which nobody asks, only read
//   r3: bytes, as long as the program looks into it, which nobody asks, only read
//   r4: bytes, as long as the program looks into it, which nobody asks, only read
//   r5: bytes, as long as the program looks into it, which nobody asks, only read
//   r6: bytes, as long as the program looks into it, which nobody asks, only read
//   r7: bytes, as long as the program looks into it, which nobody asks, only read
//   r8: bytes, as long as the program looks into it, which nobody asks, only read
//   r9: bytes, as long as the program looks into it, which nobody asks, only read
//   weights: i16, 5 long, only read
//   prev: i32, as long as the program looks into it, which nobody asks, only read
//   dst: i32, n long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, prev stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if dst begins on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void purecomplexhigh(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, const uint8_t *r5, int64_t r5_len, const uint8_t *r6, int64_t r6_len, const uint8_t *r7, int64_t r7_len, const uint8_t *r8, int64_t r8_len, const uint8_t *r9, int64_t r9_len, const int16_t *weights, int64_t weights_len, const int32_t *prev, int64_t prev_len, int32_t *dst, int64_t dst_len);
#ifdef __cplusplus
}
#endif
#endif
