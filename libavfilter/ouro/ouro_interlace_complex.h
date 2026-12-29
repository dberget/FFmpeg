#ifndef AVFILTER_OURO_OURO_INTERLACE_COMPLEX_H
#define AVFILTER_OURO_OURO_INTERLACE_COMPLEX_H
// interlace_complex.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   s: bytes, n long, only read
//   a: bytes, as long as the program looks into it, which nobody asks, only read
//   b: bytes, as long as the program looks into it, which nobody asks, only read
//   a2: bytes, as long as the program looks into it, which nobody asks, only read
//   b2: bytes, as long as the program looks into it, which nobody asks, only read
//   out: bytes, n long, 0 before it begins
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of s, a, b, a2, b2 stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   out: all 0 before each call. Clearing is the caller's work, and on a short call it can take longer than the call itself. A room that is written
//   before it is read may be called `dirty` in the program: then nobody clears it.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if out begins on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_interlace_complex(const uint8_t *s, int64_t s_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *a2, int64_t a2_len, const uint8_t *b2, int64_t b2_len, uint8_t *out, int64_t out_len);
#ifdef __cplusplus
}
#endif
#endif
