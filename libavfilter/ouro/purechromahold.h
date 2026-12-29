#ifndef AVFILTER_OURO_PURECHROMAHOLD_H
#define AVFILTER_OURO_PURECHROMAHOLD_H
// purechromahold.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   u: bytes, n long, only read
//   v: bytes, as long as the program looks into it, which nobody asks, only read
//   cfg: whole, 3 long, only read
//   du: bytes, n long
//   dv: bytes, n long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of u, v stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if du, dv begin on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void purechromahold(const uint8_t *u, int64_t u_len, const uint8_t *v, int64_t v_len, const int64_t *cfg, int64_t cfg_len, uint8_t *du, int64_t du_len, uint8_t *dv, int64_t dv_len);
#ifdef __cplusplus
}
#endif
#endif
