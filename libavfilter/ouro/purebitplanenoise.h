#ifndef AVFILTER_OURO_PUREBITPLANENOISE_H
#define AVFILTER_OURO_PUREBITPLANENOISE_H
// purebitplanenoise.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   mid: bytes, n long, only read
//   left: bytes, as long as the program looks into it, which nobody asks, only read
//   right: bytes, as long as the program looks into it, which nobody asks, only read
//   side: bytes, as long as the program looks into it, which nobody asks, only read
//   cfg: i32, 1 long, only read
//   total: whole, 1 long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of mid, left, right, side stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void purebitplanenoise(const uint8_t *mid, int64_t mid_len, const uint8_t *left, int64_t left_len, const uint8_t *right, int64_t right_len, const uint8_t *side, int64_t side_len, const int32_t *cfg, int64_t cfg_len, int64_t *total, int64_t total_len);
#ifdef __cplusplus
}
#endif
#endif
