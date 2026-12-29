#ifndef AVFILTER_OURO_PURELUMAKEY_H
#define AVFILTER_OURO_PURELUMAKEY_H
// purelumakey.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   luma: bytes, n long, only read
//   alpha: bytes, as long as the program looks into it, which nobody asks, only read
//   cfg: i32, 2 long, only read
//   dst: bytes, n long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of luma, alpha stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if dst begins on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void purelumakey(const uint8_t *luma, int64_t luma_len, const uint8_t *alpha, int64_t alpha_len, const int32_t *cfg, int64_t cfg_len, uint8_t *dst, int64_t dst_len);
#ifdef __cplusplus
}
#endif
#endif
