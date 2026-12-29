#ifndef AVFILTER_OURO_OURO_NLBOX_H
#define AVFILTER_OURO_OURO_NLBOX_H
// ouro_nlbox.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   a: bytes, n long, only read
//   b: bytes, as long as the program looks into it, which nobody asks, only read
//   set: i32, 6 long, only read
//   lut: u32, as long as the program looks into it, which nobody asks, only read
//   tot: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//   sum: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//   ring: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//   c: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//   add: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//   w: u32, 64 long
//   d: u32, 64 long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of a, b, tot, sum, ring, c, add, w, d stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_nlbox(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const int32_t *set, int64_t set_len, const uint32_t *lut, int64_t lut_len, uint32_t *tot, int64_t tot_len, uint32_t *sum, int64_t sum_len, uint32_t *ring, int64_t ring_len, uint32_t *c, int64_t c_len, uint32_t *add, int64_t add_len, uint32_t *w, int64_t w_len, uint32_t *d, int64_t d_len);
#ifdef __cplusplus
}
#endif
#endif
