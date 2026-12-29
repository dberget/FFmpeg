#ifndef AVFILTER_OURO_OURO_BILUP_H
#define AVFILTER_OURO_OURO_BILUP_H
// ouro_bilup.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   a: u32, n long, only read
//   s: u32, as long as the program looks into it, which nobody asks, only read
//   m: u32, as long as the program looks into it, which nobody asks, only read
//   q: u32, 2 long, only read
//   y: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//   k: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//   o: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//   p: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of a, s, m, y, k, o, p stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_bilup(const uint32_t *a, int64_t a_len, const uint32_t *s, int64_t s_len, const uint32_t *m, int64_t m_len, const uint32_t *q, int64_t q_len, uint32_t *y, int64_t y_len, uint32_t *k, int64_t k_len, uint32_t *o, int64_t o_len, uint32_t *p, int64_t p_len);
#ifdef __cplusplus
}
#endif
#endif
