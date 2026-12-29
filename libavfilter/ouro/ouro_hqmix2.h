#ifndef AVFILTER_OURO_OURO_HQMIX2_H
#define AVFILTER_OURO_OURO_HQMIX2_H
// ouro_hqmix2.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   c: u32, n long, only read
//   r: u32, as long as the program looks into it, which nobody asks, only read
//   v: u32, as long as the program looks into it, which nobody asks, only read
//   h: u32, as long as the program looks into it, which nobody asks, only read
//   i: u16, as long as the program looks into it, which nobody asks, only read
//   t: u32, 4096 long, only read
//   a: u32, n long
//   b: u32, n long
//   k: u32, 32 long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of c, r, v, h, k stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if a, b begin on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_hqmix2(const uint32_t *c, int64_t c_len, const uint32_t *r, int64_t r_len, const uint32_t *v, int64_t v_len, const uint32_t *h, int64_t h_len, const uint16_t *i, int64_t i_len, const uint32_t *t, int64_t t_len, uint32_t *a, int64_t a_len, uint32_t *b, int64_t b_len, uint32_t *k, int64_t k_len);
#ifdef __cplusplus
}
#endif
#endif
