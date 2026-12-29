#ifndef AVFILTER_OURO_OURO_XBCELL_H
#define AVFILTER_OURO_OURO_XBCELL_H
// ouro_xbcell.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   a: u16, n long, only read
//   au: u16, as long as the program looks into it, which nobody asks, only read
//   ad: u16, as long as the program looks into it, which nobody asks, only read
//   d: u16, as long as the program looks into it, which nobody asks, only read
//   du: u16, as long as the program looks into it, which nobody asks, only read
//   dd: u16, as long as the program looks into it, which nobody asks, only read
//   o: i16, as long as the program looks into it, which nobody asks, 0 before it begins
//   m: i16, as long as the program looks into it, which nobody asks, 0 before it begins
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of a, au, ad, d, du, dd stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_xbcell(const uint16_t *a, int64_t a_len, const uint16_t *au, int64_t au_len, const uint16_t *ad, int64_t ad_len, const uint16_t *d, int64_t d_len, const uint16_t *du, int64_t du_len, const uint16_t *dd, int64_t dd_len, int16_t *o, int64_t o_len, int16_t *m, int64_t m_len);
#ifdef __cplusplus
}
#endif
#endif
