#ifndef AVFILTER_OURO_OURO_KEYSOFT_H
#define AVFILTER_OURO_OURO_KEYSOFT_H
// ouro_keysoft.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   d: u32, n long, only read
//   t: bytes, as long as the program looks into it, which nobody asks, only read
//   e: i32, 2 long, only read
//   o: bytes, n long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if o begins on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_keysoft(const uint32_t *d, int64_t d_len, const uint8_t *t, int64_t t_len, const int32_t *e, int64_t e_len, uint8_t *o, int64_t o_len);
#ifdef __cplusplus
}
#endif
#endif
