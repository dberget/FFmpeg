#ifndef AVFILTER_OURO_OURO_GFBOX_H
#define AVFILTER_OURO_OURO_GFBOX_H
// ouro_gfbox.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   s: u32, n long, only read
//   rows: i32, as long as the program looks into it, which nobody asks, only read
//   m: i32, 2 long, only read
//   o: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of s, o stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_gfbox(const uint32_t *s, int64_t s_len, const int32_t *rows, int64_t rows_len, const int32_t *m, int64_t m_len, uint32_t *o, int64_t o_len);
#ifdef __cplusplus
}
#endif
#endif
