#ifndef AVFILTER_OURO_PUREKERNDEINT_H
#define AVFILTER_OURO_PUREKERNDEINT_H
// purekerndeint.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   srcp: bytes, n long, only read
//   srcpp: bytes, as long as the program looks into it, which nobody asks, only read
//   srcpn: bytes, as long as the program looks into it, which nobody asks, only read
//   srcppp: bytes, as long as the program looks into it, which nobody asks, only read
//   srcpnn: bytes, as long as the program looks into it, which nobody asks, only read
//   prvp: bytes, as long as the program looks into it, which nobody asks, only read
//   prvpp: bytes, as long as the program looks into it, which nobody asks, only read
//   prvpn: bytes, as long as the program looks into it, which nobody asks, only read
//   prvppp: bytes, as long as the program looks into it, which nobody asks, only read
//   prvpnn: bytes, as long as the program looks into it, which nobody asks, only read
//   cfg: i32, 3 long, only read
//   dst: bytes, n long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of srcp, srcpp, srcpn, srcppp, srcpnn, prvp, prvpp, prvpn, prvppp, prvpnn stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if dst begins on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void purekerndeint(const uint8_t *srcp, int64_t srcp_len, const uint8_t *srcpp, int64_t srcpp_len, const uint8_t *srcpn, int64_t srcpn_len, const uint8_t *srcppp, int64_t srcppp_len, const uint8_t *srcpnn, int64_t srcpnn_len, const uint8_t *prvp, int64_t prvp_len, const uint8_t *prvpp, int64_t prvpp_len, const uint8_t *prvpn, int64_t prvpn_len, const uint8_t *prvppp, int64_t prvppp_len, const uint8_t *prvpnn, int64_t prvpnn_len, const int32_t *cfg, int64_t cfg_len, uint8_t *dst, int64_t dst_len);
#ifdef __cplusplus
}
#endif
#endif
