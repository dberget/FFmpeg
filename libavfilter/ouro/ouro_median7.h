#ifndef AVFILTER_OURO_OURO_MEDIAN7_H
#define AVFILTER_OURO_OURO_MEDIAN7_H
// ouro_median7.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   r0: bytes, n long, only read
//   r1: bytes, as long as the program looks into it, which nobody asks, only read
//   r2: bytes, as long as the program looks into it, which nobody asks, only read
//   r3: bytes, as long as the program looks into it, which nobody asks, only read
//   r4: bytes, as long as the program looks into it, which nobody asks, only read
//   r5: bytes, as long as the program looks into it, which nobody asks, only read
//   r6: bytes, as long as the program looks into it, which nobody asks, only read
//   out: bytes, n+16 long
//   s0: bytes, n+22 long
//   s1: bytes, n+22 long
//   s2: bytes, n+22 long
//   s3: bytes, n+22 long
//   s4: bytes, n+22 long
//   s5: bytes, n+22 long
//   s6: bytes, n+22 long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
// It needs (>= n 1); nothing asks for that here.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of r0, r1, r2, r3, r4, r5, r6, s0, s1, s2, s3, s4, s5, s6 stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if out, s0, s1, s2, s3, s4, s5, s6 begin on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_median7(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, const uint8_t *r5, int64_t r5_len, const uint8_t *r6, int64_t r6_len, uint8_t *out, int64_t out_len, uint8_t *s0, int64_t s0_len, uint8_t *s1, int64_t s1_len, uint8_t *s2, int64_t s2_len, uint8_t *s3, int64_t s3_len, uint8_t *s4, int64_t s4_len, uint8_t *s5, int64_t s5_len, uint8_t *s6, int64_t s6_len);
#ifdef __cplusplus
}
#endif
#endif
