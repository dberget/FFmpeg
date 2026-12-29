#ifndef AVFILTER_OURO_OURO_PUWAVE_H
#define AVFILTER_OURO_OURO_PUWAVE_H
// ouro_puwave.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   s: u32, n long, only read
//   more: whole, as long as the program looks into it, which nobody asks, 0 before it begins
//   tab: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//   o: bytes, as long as the program looks into it, which nobody asks, 0 before it begins
//   e: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//   cell: u32, 262144 long, only read
//   few: bytes, as long as the program looks into it, which nobody asks, only read
//   node: i32, 1024 long, only read
//   pal: u32, 256 long, only read
//   lin: u16, 256 long, only read
//   root: u16, 65537 long, only read
//   known: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_puwave(const uint32_t *s, int64_t s_len, int64_t *more, int64_t more_len, uint32_t *tab, int64_t tab_len, uint8_t *o, int64_t o_len, uint32_t *e, int64_t e_len, const uint32_t *cell, int64_t cell_len, const uint8_t *few, int64_t few_len, const int32_t *node, int64_t node_len, const uint32_t *pal, int64_t pal_len, const uint16_t *lin, int64_t lin_len, const uint16_t *root, int64_t root_len, uint32_t *known, int64_t known_len);
#ifdef __cplusplus
}
#endif
#endif
