#ifndef AVFILTER_OURO_OURO_FMSUMS_H
#define AVFILTER_OURO_OURO_FMSUMS_H
// ouro_fmsums.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   s: bytes, n long, only read
//   su: bytes, as long as the program looks into it, which nobody asks, only read
//   sd: bytes, as long as the program looks into it, which nobody asks, only read
//   pu: bytes, as long as the program looks into it, which nobody asks, only read
//   pd: bytes, as long as the program looks into it, which nobody asks, only read
//   nu: bytes, as long as the program looks into it, which nobody asks, only read
//   nd: bytes, as long as the program looks into it, which nobody asks, only read
//   a: bytes, as long as the program looks into it, which nobody asks, only read
//   b: bytes, as long as the program looks into it, which nobody asks, only read
//   o: whole, as long as the program looks into it, which nobody asks, 0 before it begins
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of s, su, sd, pu, pd, nu, nd, a, b stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_fmsums(const uint8_t *s, int64_t s_len, const uint8_t *su, int64_t su_len, const uint8_t *sd, int64_t sd_len, const uint8_t *pu, int64_t pu_len, const uint8_t *pd, int64_t pd_len, const uint8_t *nu, int64_t nu_len, const uint8_t *nd, int64_t nd_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, int64_t *o, int64_t o_len);
#ifdef __cplusplus
}
#endif
#endif
