#ifndef AVFILTER_OURO_OURO_XBYUV_H
#define AVFILTER_OURO_OURO_XBYUV_H
// ouro_xbyuv.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   p: u32, n long, only read
//   pu: u32, as long as the program looks into it, which nobody asks, only read
//   ou: bytes, as long as the program looks into it, which nobody asks, only read
//   set: i32, 1 long, only read
//   o: bytes, as long as the program looks into it, which nobody asks, 0 before it begins
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of p, pu, ou stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_xbyuv(const uint32_t *p, int64_t p_len, const uint32_t *pu, int64_t pu_len, const uint8_t *ou, int64_t ou_len, const int32_t *set, int64_t set_len, uint8_t *o, int64_t o_len);
#ifdef __cplusplus
}
#endif
#endif
