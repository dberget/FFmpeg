#ifndef AVFILTER_OURO_OURO_CKSOFT16_H
#define AVFILTER_OURO_OURO_CKSOFT16_H
// ouro_cksoft16.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   size: u16, n long, only read
//   a: real, as long as the program looks into it, which nobody asks, only read
//   b: real, as long as the program looks into it, which nobody asks, only read
//   c: real, as long as the program looks into it, which nobody asks, only read
//   k: real, 3 long, only read
//   o: u16, n long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
// Decimals are plain f64, as in Ouro. Which bits a value has that is no number (NaN) is not promised.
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
void ouro_cksoft16(const uint16_t *size, int64_t size_len, const double *a, int64_t a_len, const double *b, int64_t b_len, const double *c, int64_t c_len, const double *k, int64_t k_len, uint16_t *o, int64_t o_len);
#ifdef __cplusplus
}
#endif
#endif
