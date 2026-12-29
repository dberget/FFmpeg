#ifndef AVFILTER_OURO_OURO_YADIF_H
#define AVFILTER_OURO_OURO_YADIF_H
// yadif.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   cm: bytes, n long, only read
//   cp: bytes, as long as the program looks into it, which nobody asks, only read
//   pm: bytes, as long as the program looks into it, which nobody asks, only read
//   pp: bytes, as long as the program looks into it, which nobody asks, only read
//   nm: bytes, as long as the program looks into it, which nobody asks, only read
//   np: bytes, as long as the program looks into it, which nobody asks, only read
//   p2: bytes, as long as the program looks into it, which nobody asks, only read
//   n2: bytes, as long as the program looks into it, which nobody asks, only read
//   p2m: bytes, as long as the program looks into it, which nobody asks, only read
//   n2m: bytes, as long as the program looks into it, which nobody asks, only read
//   p2p: bytes, as long as the program looks into it, which nobody asks, only read
//   n2p: bytes, as long as the program looks into it, which nobody asks, only read
//   dst: bytes, n long, 0 before it begins
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of cm, cp, pm, pp, nm, np, p2, n2, p2m, n2m, p2p, n2p stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   dst: all 0 before each call. Clearing is the caller's work, and on a short call it can take longer than the call itself. A room that is written
//   before it is read may be called `dirty` in the program: then nobody clears it.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if dst begins on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_yadif(const uint8_t *cm, int64_t cm_len, const uint8_t *cp, int64_t cp_len, const uint8_t *pm, int64_t pm_len, const uint8_t *pp, int64_t pp_len, const uint8_t *nm, int64_t nm_len, const uint8_t *np, int64_t np_len, const uint8_t *p2, int64_t p2_len, const uint8_t *n2, int64_t n2_len, const uint8_t *p2m, int64_t p2m_len, const uint8_t *n2m, int64_t n2m_len, const uint8_t *p2p, int64_t p2p_len, const uint8_t *n2p, int64_t n2p_len, uint8_t *dst, int64_t dst_len);
#ifdef __cplusplus
}
#endif
#endif
