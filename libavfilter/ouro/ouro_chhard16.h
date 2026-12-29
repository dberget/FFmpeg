#ifndef AVFILTER_OURO_OURO_CHHARD16_H
#define AVFILTER_OURO_OURO_CHHARD16_H
// ouro_chhard16.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   u: u16, n long
//   v: u16, as long as the program looks into it, which nobody asks, 0 before it begins
//   k: real, 5 long, only read
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
// Decimals are plain f64, as in Ouro. Which bits a value has that is no number (NaN) is not promised.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of u, v stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_chhard16(uint16_t *u, int64_t u_len, uint16_t *v, int64_t v_len, const double *k, int64_t k_len);
#ifdef __cplusplus
}
#endif
#endif
