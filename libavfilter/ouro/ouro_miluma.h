#ifndef AVFILTER_OURO_OURO_MILUMA_H
#define AVFILTER_OURO_OURO_MILUMA_H
// ouro_miluma.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   v: u32, n long
//   w: u16, as long as the program looks into it, which nobody asks, 0 before it begins
//   c: bytes, as long as the program looks into it, which nobody asks, 0 before it begins
//   b: bytes, as long as the program looks into it, which nobody asks, only read
//   s: bytes, as long as the program looks into it, which nobody asks, only read
//   t: bytes, as long as the program looks into it, which nobody asks, only read
//   o: bytes, as long as the program looks into it, which nobody asks, 0 before it begins
//   set: i32, 7 long, only read
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of v, w, c, b, s, t, o stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_miluma(uint32_t *v, int64_t v_len, uint16_t *w, int64_t w_len, uint8_t *c, int64_t c_len, const uint8_t *b, int64_t b_len, const uint8_t *s, int64_t s_len, const uint8_t *t, int64_t t_len, uint8_t *o, int64_t o_len, const int32_t *set, int64_t set_len);
#ifdef __cplusplus
}
#endif
#endif
