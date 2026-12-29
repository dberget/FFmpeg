#ifndef AVFILTER_OURO_OURO_UNSHARP_H
#define AVFILTER_OURO_OURO_UNSHARP_H
// ouro_unsharp.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   r0: bytes, n long, only read
//   r1: bytes, as long as the program looks into it, which nobody asks, only read
//   r2: bytes, as long as the program looks into it, which nobody asks, only read
//   r3: bytes, as long as the program looks into it, which nobody asks, only read
//   r4: bytes, as long as the program looks into it, which nobody asks, only read
//   set: i32, 8 long, only read
//   out: bytes, n long
//   v: u16, n+4 long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
// It needs (>= n 1); nothing asks for that here.
// ouro-memory-v1 {"overlap":false,"arrays":[{"name":"r0","element_bytes":1,"zero_tail_bytes":128,"clear_before_call":false},{"name":"r1","element_bytes":1,"zero_tail_bytes":128,"clear_before_call":false},{"name":"r2","element_bytes":1,"zero_tail_bytes":128,"clear_before_call":false},{"name":"r3","element_bytes":1,"zero_tail_bytes":128,"clear_before_call":false},{"name":"r4","element_bytes":1,"zero_tail_bytes":128,"clear_before_call":false},{"name":"set","element_bytes":4,"zero_tail_bytes":0,"clear_before_call":false},{"name":"out","element_bytes":1,"zero_tail_bytes":0,"clear_before_call":false},{"name":"v","element_bytes":2,"zero_tail_bytes":128,"clear_before_call":false}]}
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of r0, r1, r2, r3, r4, v stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if out, v begin on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_unsharp(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, const int32_t *set, int64_t set_len, uint8_t *out, int64_t out_len, uint16_t *v, int64_t v_len);
#ifdef __cplusplus
}
#endif
#endif
