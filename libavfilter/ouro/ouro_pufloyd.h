#ifndef AVFILTER_OURO_OURO_PUFLOYD_H
#define AVFILTER_OURO_OURO_PUFLOYD_H
// ouro_pufloyd.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   s: bytes, n long, only read
//   c: bytes, as long as the program looks into it, which nobody asks, only read
//   q: bytes, as long as the program looks into it, which nobody asks, only read
//   o: bytes, n long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of s, c, q stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if o begins on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_pufloyd(const uint8_t *s, int64_t s_len, const uint8_t *c, int64_t c_len, const uint8_t *q, int64_t q_len, uint8_t *o, int64_t o_len);
#ifdef __cplusplus
}
#endif
#endif
