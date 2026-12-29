#ifndef AVFILTER_OURO_OURO_HQDN4_H
#define AVFILTER_OURO_OURO_HQDN4_H
// ouro_hqdn4.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   r0: bytes, n long, only read
//   r1: bytes, as long as the program looks into it, which nobody asks, only read
//   r2: bytes, as long as the program looks into it, which nobody asks, only read
//   r3: bytes, as long as the program looks into it, which nobody asks, only read
//   f0: u16, as long as the program looks into it, which nobody asks, only read
//   f1: u16, as long as the program looks into it, which nobody asks, only read
//   f2: u16, as long as the program looks into it, which nobody asks, only read
//   f3: u16, as long as the program looks into it, which nobody asks, only read
//   la: u16, as long as the program looks into it, which nobody asks, only read
//   c: i16, 8192 long, only read
//   t: i16, 8192 long, only read
//   st: u16, 4 long, only read
//   o0: bytes, n long
//   o1: bytes, n long
//   o2: bytes, n long
//   o3: bytes, n long
//   g0: u16, n long
//   g1: u16, n long
//   g2: u16, n long
//   g3: u16, n long
//   lb: u16, n long
//   en: u16, 4 long, 0 before it begins
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   en: all 0 before each call. Clearing is the caller's work, and on a short call it can take longer than the call itself. A room that is written
//   before it is read may be called `dirty` in the program: then nobody clears it.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if o0, o1, o2, o3, g0, g1, g2, g3, lb begin on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_hqdn4(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint16_t *f0, int64_t f0_len, const uint16_t *f1, int64_t f1_len, const uint16_t *f2, int64_t f2_len, const uint16_t *f3, int64_t f3_len, const uint16_t *la, int64_t la_len, const int16_t *c, int64_t c_len, const int16_t *t, int64_t t_len, const uint16_t *st, int64_t st_len, uint8_t *o0, int64_t o0_len, uint8_t *o1, int64_t o1_len, uint8_t *o2, int64_t o2_len, uint8_t *o3, int64_t o3_len, uint16_t *g0, int64_t g0_len, uint16_t *g1, int64_t g1_len, uint16_t *g2, int64_t g2_len, uint16_t *g3, int64_t g3_len, uint16_t *lb, int64_t lb_len, uint16_t *en, int64_t en_len);
#ifdef __cplusplus
}
#endif
#endif
