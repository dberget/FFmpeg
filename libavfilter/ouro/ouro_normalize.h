#ifndef AVFILTER_OURO_OURO_NORMALIZE_H
#define AVFILTER_OURO_OURO_NORMALIZE_H
// normalize.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   s: bytes, n long, only read
//   lo: bytes, 3 long, 0 before it begins
//   hi: bytes, 3 long, 0 before it begins
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of s stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   lo, hi: all 0 before each call. Clearing is the caller's work, and on a short call it can take longer than the call itself. A room that is written
//   before it is read may be called `dirty` in the program: then nobody clears it.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_normalize(const uint8_t *s, int64_t s_len, uint8_t *lo, int64_t lo_len, uint8_t *hi, int64_t hi_len);
#ifdef __cplusplus
}
#endif
#endif
