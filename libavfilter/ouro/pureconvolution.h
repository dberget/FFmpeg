#ifndef AVFILTER_OURO_PURECONVOLUTION_H
#define AVFILTER_OURO_PURECONVOLUTION_H
// pureconvolution.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   c0: bytes, n long, only read
//   c1: bytes, as long as the program looks into it, which nobody asks, only read
//   c2: bytes, as long as the program looks into it, which nobody asks, only read
//   c3: bytes, as long as the program looks into it, which nobody asks, only read
//   c4: bytes, as long as the program looks into it, which nobody asks, only read
//   c5: bytes, as long as the program looks into it, which nobody asks, only read
//   c6: bytes, as long as the program looks into it, which nobody asks, only read
//   c7: bytes, as long as the program looks into it, which nobody asks, only read
//   c8: bytes, as long as the program looks into it, which nobody asks, only read
//   dst: bytes, n long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of c0, c1, c2, c3, c4, c5, c6, c7, c8 stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if dst begins on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void pureconvolution(const uint8_t *c0, int64_t c0_len, const uint8_t *c1, int64_t c1_len, const uint8_t *c2, int64_t c2_len, const uint8_t *c3, int64_t c3_len, const uint8_t *c4, int64_t c4_len, const uint8_t *c5, int64_t c5_len, const uint8_t *c6, int64_t c6_len, const uint8_t *c7, int64_t c7_len, const uint8_t *c8, int64_t c8_len, uint8_t *dst, int64_t dst_len);
#ifdef __cplusplus
}
#endif
#endif
