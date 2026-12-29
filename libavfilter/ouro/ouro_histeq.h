#ifndef AVFILTER_OURO_OURO_HISTEQ_H
#define AVFILTER_OURO_OURO_HISTEQ_H
// ouro_histeq.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   r: bytes, n long, only read
//   g: bytes, as long as the program looks into it, which nobody asks, only read
//   b: bytes, as long as the program looks into it, which nobody asks, only read
//   l: bytes, as long as the program looks into it, which nobody asks, only read
//   lut: u16, 256 long, only read
//   x: bytes, n long
//   y: bytes, n long
//   z: bytes, n long
//   k: u16, n long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of r, g, b, l, k stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if x, y, z, k begin on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_histeq(const uint8_t *r, int64_t r_len, const uint8_t *g, int64_t g_len, const uint8_t *b, int64_t b_len, const uint8_t *l, int64_t l_len, const uint16_t *lut, int64_t lut_len, uint8_t *x, int64_t x_len, uint8_t *y, int64_t y_len, uint8_t *z, int64_t z_len, uint16_t *k, int64_t k_len);
#ifdef __cplusplus
}
#endif
#endif
