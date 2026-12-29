#ifndef AVFILTER_OURO_OURO_XBMIX3_H
#define AVFILTER_OURO_OURO_XBMIX3_H
// ouro_xbmix3.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   e8: u32, n long
//   e7: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//   e6: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//   e5: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//   e2: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//   c: u16, as long as the program looks into it, which nobody asks, only read
//   f: u32, as long as the program looks into it, which nobody asks, only read
//   h: u32, as long as the program looks into it, which nobody asks, only read
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of e8, e7, e6, e5, e2, c, f, h stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_xbmix3(uint32_t *e8, int64_t e8_len, uint32_t *e7, int64_t e7_len, uint32_t *e6, int64_t e6_len, uint32_t *e5, int64_t e5_len, uint32_t *e2, int64_t e2_len, const uint16_t *c, int64_t c_len, const uint32_t *f, int64_t f_len, const uint32_t *h, int64_t h_len);
#ifdef __cplusplus
}
#endif
#endif
