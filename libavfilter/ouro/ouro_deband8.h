#ifndef AVFILTER_OURO_OURO_DEBAND8_H
#define AVFILTER_OURO_OURO_DEBAND8_H
// ouro_deband8.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   src: bytes, n long, only read
//   dx: i32, as long as the program looks into it, which nobody asks, only read
//   dy: i32, as long as the program looks into it, which nobody asks, only read
//   set: i32, 7 long, only read
//   out: bytes, 1024 long
//   c0: i32, 1024 long
//   c1: i32, 1024 long
//   r0: i32, 1024 long
//   r1: i32, 1024 long
//   t: u16, 1024 long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
// ouro-memory-v1 {"overlap":false,"arrays":[{"name":"src","element_bytes":1,"zero_tail_bytes":128,"clear_before_call":false},{"name":"dx","element_bytes":4,"zero_tail_bytes":128,"clear_before_call":false},{"name":"dy","element_bytes":4,"zero_tail_bytes":128,"clear_before_call":false},{"name":"set","element_bytes":4,"zero_tail_bytes":0,"clear_before_call":false},{"name":"out","element_bytes":1,"zero_tail_bytes":0,"clear_before_call":false},{"name":"c0","element_bytes":4,"zero_tail_bytes":0,"clear_before_call":false},{"name":"c1","element_bytes":4,"zero_tail_bytes":0,"clear_before_call":false},{"name":"r0","element_bytes":4,"zero_tail_bytes":0,"clear_before_call":false},{"name":"r1","element_bytes":4,"zero_tail_bytes":0,"clear_before_call":false},{"name":"t","element_bytes":2,"zero_tail_bytes":128,"clear_before_call":false}]}
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of src, dx, dy, t stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_deband8(const uint8_t *src, int64_t src_len, const int32_t *dx, int64_t dx_len, const int32_t *dy, int64_t dy_len, const int32_t *set, int64_t set_len, uint8_t *out, int64_t out_len, int32_t *c0, int64_t c0_len, int32_t *c1, int64_t c1_len, int32_t *r0, int64_t r0_len, int32_t *r1, int64_t r1_len, uint16_t *t, int64_t t_len);
#ifdef __cplusplus
}
#endif
#endif
