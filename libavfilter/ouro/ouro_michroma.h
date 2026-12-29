#ifndef AVFILTER_OURO_OURO_MICHROMA_H
#define AVFILTER_OURO_OURO_MICHROMA_H
// ouro_michroma.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   v: u32, n long
//   o: bytes, as long as the program looks into it, which nobody asks, only read
//   s: bytes, as long as the program looks into it, which nobody asks, only read
//   t: bytes, as long as the program looks into it, which nobody asks, only read
//   set: i32, 8 long, only read
//   k: bytes, 32 long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of v, o, s, t, k stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_michroma(uint32_t *v, int64_t v_len, const uint8_t *o, int64_t o_len, const uint8_t *s, int64_t s_len, const uint8_t *t, int64_t t_len, const int32_t *set, int64_t set_len, uint8_t *k, int64_t k_len);
#ifdef __cplusplus
}
#endif
#endif
