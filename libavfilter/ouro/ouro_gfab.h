#ifndef AVFILTER_OURO_OURO_GFAB_H
#define AVFILTER_OURO_OURO_GFAB_H
// ouro_gfab.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   m: u32, n long, only read
//   ii: u32, as long as the program looks into it, which nobody asks, only read
//   p: u32, as long as the program looks into it, which nobody asks, only read
//   ip: u32, as long as the program looks into it, which nobody asks, only read
//   lim: u32, 1 long, only read
//   a: u32, n long
//   b: u32, n long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of m, ii, p, ip stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if a, b begin on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_gfab(const uint32_t *m, int64_t m_len, const uint32_t *ii, int64_t ii_len, const uint32_t *p, int64_t p_len, const uint32_t *ip, int64_t ip_len, const uint32_t *lim, int64_t lim_len, uint32_t *a, int64_t a_len, uint32_t *b, int64_t b_len);
#ifdef __cplusplus
}
#endif
#endif
