#ifndef AVFILTER_OURO_OURO_MESAD_H
#define AVFILTER_OURO_OURO_MESAD_H
// ouro_mesad.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   a: bytes, n long, only read
//   b: bytes, as long as the program looks into it, which nobody asks, only read
//   set: i32, 3 long, only read
//   o: i32, 1 long, 0 before it begins
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of a, b stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   o: all 0 before each call. Clearing is the caller's work, and on a short call it can take longer than the call itself. A room that is written
//   before it is read may be called `dirty` in the program: then nobody clears it.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_mesad(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const int32_t *set, int64_t set_len, int32_t *o, int64_t o_len);
#ifdef __cplusplus
}
#endif
#endif
