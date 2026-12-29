#ifndef AVFILTER_OURO_OURO_CAS16_H
#define AVFILTER_OURO_OURO_CAS16_H
// ouro_cas16.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   u: u16, n long, only read
//   v: u16, as long as the program looks into it, which nobody asks, only read
//   w: u16, as long as the program looks into it, which nobody asks, only read
//   set: u32, 1 long, only read
//   lim: i32, 2 long, only read
//   out: u16, n long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of u, v, w stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if out begins on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_cas16(const uint16_t *u, int64_t u_len, const uint16_t *v, int64_t v_len, const uint16_t *w, int64_t w_len, const uint32_t *set, int64_t set_len, const int32_t *lim, int64_t lim_len, uint16_t *out, int64_t out_len);
#ifdef __cplusplus
}
#endif
#endif
