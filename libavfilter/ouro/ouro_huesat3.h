#ifndef AVFILTER_OURO_OURO_HUESAT3_H
#define AVFILTER_OURO_OURO_HUESAT3_H
// ouro_huesat3.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   p: bytes, n long, only read
//   m: i32, 9 long, only read
//   out: bytes, n long
//   q: bytes, 2n+64 long
//   r: bytes, 2n+64 long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
// ouro-memory-v1 {"overlap":false,"arrays":[{"name":"p","element_bytes":1,"zero_tail_bytes":128,"clear_before_call":false},{"name":"m","element_bytes":4,"zero_tail_bytes":0,"clear_before_call":false},{"name":"out","element_bytes":1,"zero_tail_bytes":0,"clear_before_call":false},{"name":"q","element_bytes":1,"zero_tail_bytes":128,"clear_before_call":false},{"name":"r","element_bytes":1,"zero_tail_bytes":128,"clear_before_call":false}]}
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of p, q, r stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if out, q, r begin on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_huesat3(const uint8_t *p, int64_t p_len, const int32_t *m, int64_t m_len, uint8_t *out, int64_t out_len, uint8_t *q, int64_t q_len, uint8_t *r, int64_t r_len);
#ifdef __cplusplus
}
#endif
#endif
