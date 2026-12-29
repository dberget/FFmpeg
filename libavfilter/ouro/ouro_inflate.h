#ifndef AVFILTER_OURO_OURO_INFLATE_H
#define AVFILTER_OURO_OURO_INFLATE_H
// inflate.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   p: bytes, n long, only read
//   a: bytes, as long as the program looks into it, which nobody asks, only read
//   b: bytes, as long as the program looks into it, which nobody asks, only read
//   c: bytes, as long as the program looks into it, which nobody asks, only read
//   d: bytes, as long as the program looks into it, which nobody asks, only read
//   e: bytes, as long as the program looks into it, which nobody asks, only read
//   f: bytes, as long as the program looks into it, which nobody asks, only read
//   g: bytes, as long as the program looks into it, which nobody asks, only read
//   h: bytes, as long as the program looks into it, which nobody asks, only read
//   thr: i32, 1 long, only read
//   out: bytes, n long, 0 before it begins
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of p, a, b, c, d, e, f, g, h stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   out: all 0 before each call. Clearing is the caller's work, and on a short call it can take longer than the call itself. A room that is written
//   before it is read may be called `dirty` in the program: then nobody clears it.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if out begins on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_inflate(const uint8_t *p, int64_t p_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const uint8_t *d, int64_t d_len, const uint8_t *e, int64_t e_len, const uint8_t *f, int64_t f_len, const uint8_t *g, int64_t g_len, const uint8_t *h, int64_t h_len, const int32_t *thr, int64_t thr_len, uint8_t *out, int64_t out_len);
#ifdef __cplusplus
}
#endif
#endif
