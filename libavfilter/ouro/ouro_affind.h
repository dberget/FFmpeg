#ifndef AVFILTER_OURO_OURO_AFFIND_H
#define AVFILTER_OURO_OURO_AFFIND_H
// ouro_affind.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   place: i32, n long
//   x: u32, as long as the program looks into it, which nobody asks, only read
//   m: u32, 6 long, only read
//   e: i32, 3 long, only read
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of x stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_affind(int32_t *place, int64_t place_len, const uint32_t *x, int64_t x_len, const uint32_t *m, int64_t m_len, const int32_t *e, int64_t e_len);
#ifdef __cplusplus
}
#endif
#endif
