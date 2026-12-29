#ifndef AVFILTER_OURO_OURO_CKDIST16_H
#define AVFILTER_OURO_OURO_CKDIST16_H
// ouro_ckdist16.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   u: u16, n long, only read
//   v: u16, as long as the program looks into it, which nobody asks, only read
//   k: real, 3 long, only read
//   o: real, n long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
// Decimals are plain f64, as in Ouro. Which bits a value has that is no number (NaN) is not promised.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of u, v stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if o begins on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_ckdist16(const uint16_t *u, int64_t u_len, const uint16_t *v, int64_t v_len, const double *k, int64_t k_len, double *o, int64_t o_len);
#ifdef __cplusplus
}
#endif
#endif
