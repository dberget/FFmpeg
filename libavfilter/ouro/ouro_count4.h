#ifndef AVFILTER_OURO_OURO_COUNT4_H
#define AVFILTER_OURO_OURO_COUNT4_H
// ouro_count4.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   a: bytes, n long, only read
//   h: u32, 256 long
//   t: u32, 1024 long, 0 before it begins
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of a, t stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   t: all 0 before each call. Clearing is the caller's work, and on a short call it can take longer than the call itself. A room that is written
//   before it is read may be called `dirty` in the program: then nobody clears it.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_count4(const uint8_t *a, int64_t a_len, uint32_t *h, int64_t h_len, uint32_t *t, int64_t t_len);
#ifdef __cplusplus
}
#endif
#endif
