#ifndef AVFILTER_OURO_OURO_XBRULE3_H
#define AVFILTER_OURO_OURO_XBRULE3_H
// ouro_xbrule3.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   t: i16, n long, only read
//   f: u16, as long as the program looks into it, which nobody asks, only read
//   h: u16, as long as the program looks into it, which nobody asks, only read
//   fb: u16, as long as the program looks into it, which nobody asks, only read
//   hd: u16, as long as the program looks into it, which nobody asks, only read
//   ei: u16, as long as the program looks into it, which nobody asks, only read
//   fi: u16, as long as the program looks into it, which nobody asks, only read
//   hi: u16, as long as the program looks into it, which nobody asks, only read
//   eg: u16, as long as the program looks into it, which nobody asks, only read
//   ec: u16, as long as the program looks into it, which nobody asks, only read
//   dg: u16, as long as the program looks into it, which nobody asks, only read
//   bc: u16, as long as the program looks into it, which nobody asks, only read
//   ke: u16, as long as the program looks into it, which nobody asks, only read
//   ki: u16, as long as the program looks into it, which nobody asks, only read
//   fc: u16, as long as the program looks into it, which nobody asks, only read
//   hg: u16, as long as the program looks into it, which nobody asks, only read
//   ff: u16, as long as the program looks into it, which nobody asks, only read
//   hh: u16, as long as the program looks into it, which nobody asks, only read
//   o: u16, n long
//   k: u16, 32 long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of t, f, h, fb, hd, ei, fi, hi, eg, ec, dg, bc, ke, ki, fc, hg, ff, hh, k stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if o begins on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_xbrule3(const int16_t *t, int64_t t_len, const uint16_t *f, int64_t f_len, const uint16_t *h, int64_t h_len, const uint16_t *fb, int64_t fb_len, const uint16_t *hd, int64_t hd_len, const uint16_t *ei, int64_t ei_len, const uint16_t *fi, int64_t fi_len, const uint16_t *hi, int64_t hi_len, const uint16_t *eg, int64_t eg_len, const uint16_t *ec, int64_t ec_len, const uint16_t *dg, int64_t dg_len, const uint16_t *bc, int64_t bc_len, const uint16_t *ke, int64_t ke_len, const uint16_t *ki, int64_t ki_len, const uint16_t *fc, int64_t fc_len, const uint16_t *hg, int64_t hg_len, const uint16_t *ff, int64_t ff_len, const uint16_t *hh, int64_t hh_len, uint16_t *o, int64_t o_len, uint16_t *k, int64_t k_len);
#ifdef __cplusplus
}
#endif
#endif
