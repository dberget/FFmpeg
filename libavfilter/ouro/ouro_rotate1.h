#ifndef AVFILTER_OURO_OURO_ROTATE1_H
#define AVFILTER_OURO_OURO_ROTATE1_H
// ouro_rotate1.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   src: bytes, n long, only read
//   set: i32, 8 long, only read
//   out: bytes, 1024 long
//   p0: i32, 1024 long
//   p1: i32, 1024 long
//   gx: i32, 1024 long
//   a: u16, 1024 long
//   b: u16, 1024 long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
// ouro-memory-v1 {"overlap":false,"arrays":[{"name":"src","element_bytes":1,"zero_tail_bytes":128,"clear_before_call":false},{"name":"set","element_bytes":4,"zero_tail_bytes":0,"clear_before_call":false},{"name":"out","element_bytes":1,"zero_tail_bytes":0,"clear_before_call":false},{"name":"p0","element_bytes":4,"zero_tail_bytes":0,"clear_before_call":false},{"name":"p1","element_bytes":4,"zero_tail_bytes":0,"clear_before_call":false},{"name":"gx","element_bytes":4,"zero_tail_bytes":128,"clear_before_call":false},{"name":"a","element_bytes":2,"zero_tail_bytes":128,"clear_before_call":false},{"name":"b","element_bytes":2,"zero_tail_bytes":128,"clear_before_call":false}]}
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of src, gx, a, b stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_rotate1(const uint8_t *src, int64_t src_len, const int32_t *set, int64_t set_len, uint8_t *out, int64_t out_len, int32_t *p0, int64_t p0_len, int32_t *p1, int64_t p1_len, int32_t *gx, int64_t gx_len, uint16_t *a, int64_t a_len, uint16_t *b, int64_t b_len);
#ifdef __cplusplus
}
#endif
#endif
