#ifndef AVFILTER_OURO_OURO_SCADD_H
#define AVFILTER_OURO_OURO_SCADD_H
// ouro_scadd.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   c: bytes, n long, only read
//   w: bytes, as long as the program looks into it, which nobody asks, only read
//   q: u32, 1 long, only read
//   way: i32, 1 long, only read
//   sum: i16, as long as the program looks into it, which nobody asks, 0 before it begins
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of c, w, sum stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_scadd(const uint8_t *c, int64_t c_len, const uint8_t *w, int64_t w_len, const uint32_t *q, int64_t q_len, const int32_t *way, int64_t way_len, int16_t *sum, int64_t sum_len);
#ifdef __cplusplus
}
#endif
#endif
