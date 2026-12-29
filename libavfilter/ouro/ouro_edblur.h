#ifndef AVFILTER_OURO_OURO_EDBLUR_H
#define AVFILTER_OURO_OURO_EDBLUR_H
// ouro_edblur.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   k: bytes, n long, only read
//   a: bytes, as long as the program looks into it, which nobody asks, only read
//   b: bytes, as long as the program looks into it, which nobody asks, only read
//   c: bytes, as long as the program looks into it, which nobody asks, only read
//   d: bytes, as long as the program looks into it, which nobody asks, only read
//   e: bytes, as long as the program looks into it, which nobody asks, only read
//   o: bytes, n long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of a, b, c, d, e stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if o begins on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_edblur(const uint8_t *k, int64_t k_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const uint8_t *d, int64_t d_len, const uint8_t *e, int64_t e_len, uint8_t *o, int64_t o_len);
#ifdef __cplusplus
}
#endif
#endif
