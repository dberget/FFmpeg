#ifndef AVFILTER_OURO_OURO_HQINDEX_H
#define AVFILTER_OURO_OURO_HQINDEX_H
// ouro_hqindex.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   w0: bytes, n long, only read
//   w1: bytes, as long as the program looks into it, which nobody asks, only read
//   w2: bytes, as long as the program looks into it, which nobody asks, only read
//   w3: bytes, as long as the program looks into it, which nobody asks, only read
//   w5: bytes, as long as the program looks into it, which nobody asks, only read
//   w6: bytes, as long as the program looks into it, which nobody asks, only read
//   w7: bytes, as long as the program looks into it, which nobody asks, only read
//   w8: bytes, as long as the program looks into it, which nobody asks, only read
//   f15: bytes, as long as the program looks into it, which nobody asks, only read
//   f73: bytes, as long as the program looks into it, which nobody asks, only read
//   f31: bytes, as long as the program looks into it, which nobody asks, only read
//   f57: bytes, as long as the program looks into it, which nobody asks, only read
//   o: u16, n long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of w0, w1, w2, w3, w5, w6, w7, w8, f15, f73, f31, f57 stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if o begins on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_hqindex(const uint8_t *w0, int64_t w0_len, const uint8_t *w1, int64_t w1_len, const uint8_t *w2, int64_t w2_len, const uint8_t *w3, int64_t w3_len, const uint8_t *w5, int64_t w5_len, const uint8_t *w6, int64_t w6_len, const uint8_t *w7, int64_t w7_len, const uint8_t *w8, int64_t w8_len, const uint8_t *f15, int64_t f15_len, const uint8_t *f73, int64_t f73_len, const uint8_t *f31, int64_t f31_len, const uint8_t *f57, int64_t f57_len, uint16_t *o, int64_t o_len);
#ifdef __cplusplus
}
#endif
#endif
