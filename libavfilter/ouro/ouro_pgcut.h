#ifndef AVFILTER_OURO_OURO_PGCUT_H
#define AVFILTER_OURO_OURO_PGCUT_H
// ouro_pgcut.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   key: whole, n long
//   count: whole, as long as the program looks into it, which nobody asks, 0 before it begins
//   most: whole, 1 long, only read
//   tk: whole, as long as the program looks into it, which nobody asks, 0 before it begins
//   tc: whole, as long as the program looks into it, which nobody asks, 0 before it begins
//   box: whole, 769 long
//   bins: whole, 1024 long
//   from: whole, 256 long
//   long_2 (`long` in Ouro): whole, 256 long
//   score: whole, 256 long
//   axis: whole, 256 long
//   sums: whole, 2048 long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of tk, tc, long_2 stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_pgcut(int64_t *key, int64_t key_len, int64_t *count, int64_t count_len, const int64_t *most, int64_t most_len, int64_t *tk, int64_t tk_len, int64_t *tc, int64_t tc_len, int64_t *box, int64_t box_len, int64_t *bins, int64_t bins_len, int64_t *from, int64_t from_len, int64_t *long_2, int64_t long_2_len, int64_t *score, int64_t score_len, int64_t *axis, int64_t axis_len, int64_t *sums, int64_t sums_len);
#ifdef __cplusplus
}
#endif
#endif
