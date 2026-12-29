#ifndef AVFILTER_OURO_OURO_PGHIST_H
#define AVFILTER_OURO_OURO_PGHIST_H
// ouro_pghist.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   p: u32, n long, only read
//   t: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//   list: u32, as long as the program looks into it, which nobody asks, 0 before it begins
//   k: whole, as long as the program looks into it, which nobody asks, 0 before it begins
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
void ouro_pghist(const uint32_t *p, int64_t p_len, uint32_t *t, int64_t t_len, uint32_t *list, int64_t list_len, int64_t *k, int64_t k_len);
#ifdef __cplusplus
}
#endif
#endif
