#ifndef AVFILTER_OURO_OURO_LUTCUBE16_H
#define AVFILTER_OURO_OURO_LUTCUBE16_H
// ouro_lutcube16.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   r: u16, n long, only read
//   g: u16, as long as the program looks into it, which nobody asks, only read
//   b: u16, as long as the program looks into it, which nobody asks, only read
//   key: whole, as long as the program looks into it, which nobody asks, only read
//   base: u32, as long as the program looks into it, which nobody asks, only read
//   lut: u32, as long as the program looks into it, which nobody asks, only read
//   set: u32, 1 long, only read
//   top: u32, 1 long, only read
//   f: u32, 4n long
//   o: u16, 4n long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of lut, f stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if f, o begin on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_lutcube16(const uint16_t *r, int64_t r_len, const uint16_t *g, int64_t g_len, const uint16_t *b, int64_t b_len, const int64_t *key, int64_t key_len, const uint32_t *base, int64_t base_len, const uint32_t *lut, int64_t lut_len, const uint32_t *set, int64_t set_len, const uint32_t *top, int64_t top_len, uint32_t *f, int64_t f_len, uint16_t *o, int64_t o_len);
#ifdef __cplusplus
}
#endif
#endif
