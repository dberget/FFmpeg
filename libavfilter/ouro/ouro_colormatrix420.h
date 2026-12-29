#ifndef AVFILTER_OURO_OURO_COLORMATRIX420_H
#define AVFILTER_OURO_OURO_COLORMATRIX420_H
// ouro_colormatrix420.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   u: bytes, n long, only read
//   v: bytes, as long as the program looks into it, which nobody asks, only read
//   y: bytes, as long as the program looks into it, which nobody asks, only read
//   z: bytes, as long as the program looks into it, which nobody asks, only read
//   c: i32, 6 long, only read
//   yo: bytes, 2n long
//   zo: bytes, 2n long
//   uo: bytes, n long
//   vo: bytes, n long
//   add: i16, n long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
// ouro-memory-v1 {"overlap":false,"arrays":[{"name":"u","element_bytes":1,"zero_tail_bytes":128,"clear_before_call":false},{"name":"v","element_bytes":1,"zero_tail_bytes":128,"clear_before_call":false},{"name":"y","element_bytes":1,"zero_tail_bytes":128,"clear_before_call":false},{"name":"z","element_bytes":1,"zero_tail_bytes":128,"clear_before_call":false},{"name":"c","element_bytes":4,"zero_tail_bytes":0,"clear_before_call":false},{"name":"yo","element_bytes":1,"zero_tail_bytes":0,"clear_before_call":false},{"name":"zo","element_bytes":1,"zero_tail_bytes":0,"clear_before_call":false},{"name":"uo","element_bytes":1,"zero_tail_bytes":0,"clear_before_call":false},{"name":"vo","element_bytes":1,"zero_tail_bytes":0,"clear_before_call":false},{"name":"add","element_bytes":2,"zero_tail_bytes":128,"clear_before_call":false}]}
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of u, v, y, z, add stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if yo, zo, uo, vo, add begin on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_colormatrix420(const uint8_t *u, int64_t u_len, const uint8_t *v, int64_t v_len, const uint8_t *y, int64_t y_len, const uint8_t *z, int64_t z_len, const int32_t *c, int64_t c_len, uint8_t *yo, int64_t yo_len, uint8_t *zo, int64_t zo_len, uint8_t *uo, int64_t uo_len, uint8_t *vo, int64_t vo_len, int16_t *add, int64_t add_len);
#ifdef __cplusplus
}
#endif
#endif
