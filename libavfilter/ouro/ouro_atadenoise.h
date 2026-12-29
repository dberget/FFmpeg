#ifndef AVFILTER_OURO_OURO_ATADENOISE_H
#define AVFILTER_OURO_OURO_ATADENOISE_H
// atadenoise.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   s: bytes, n long, only read
//   f0: bytes, as long as the program looks into it, which nobody asks, only read
//   f1: bytes, as long as the program looks into it, which nobody asks, only read
//   f2: bytes, as long as the program looks into it, which nobody asks, only read
//   f3: bytes, as long as the program looks into it, which nobody asks, only read
//   f5: bytes, as long as the program looks into it, which nobody asks, only read
//   f6: bytes, as long as the program looks into it, which nobody asks, only read
//   f7: bytes, as long as the program looks into it, which nobody asks, only read
//   f8: bytes, as long as the program looks into it, which nobody asks, only read
//   thr: i32, 2 long, only read
//   out: bytes, n long, 0 before it begins
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
// It needs (>= n 16); nothing asks for that here.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of s, f0, f1, f2, f3, f5, f6, f7, f8 stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   out: all 0 before each call. Clearing is the caller's work, and on a short call it can take longer than the call itself. A room that is written
//   before it is read may be called `dirty` in the program: then nobody clears it.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if out begins on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_atadenoise(const uint8_t *s, int64_t s_len, const uint8_t *f0, int64_t f0_len, const uint8_t *f1, int64_t f1_len, const uint8_t *f2, int64_t f2_len, const uint8_t *f3, int64_t f3_len, const uint8_t *f5, int64_t f5_len, const uint8_t *f6, int64_t f6_len, const uint8_t *f7, int64_t f7_len, const uint8_t *f8, int64_t f8_len, const int32_t *thr, int64_t thr_len, uint8_t *out, int64_t out_len);
#ifdef __cplusplus
}
#endif
#endif
