#ifndef AVFILTER_OURO_OURO_PUCELL_H
#define AVFILTER_OURO_OURO_PUCELL_H
// ouro_pucell.o, Ouro's own machine code for arm64. Written by `ouro build` --to object. It calls nothing.
//   from: bytes, n long, only read
//   node: i32, 1024 long, only read
//   box: whole, 6 long, only read
//   out: bytes, n long
//   many: whole, 1 long, 0 before it begins
//   near: whole, n long
//
// No two arrays may overlap. Looks into arrays are not checked, so one outside of an array may do anything.
// Whole numbers have 64 bits and wrap; the lowest byte comes first in memory.
//
// What it counts on and never asks:
//   NAME_len is how many elements NAME has: exactly as many as said above, for all of them.
//   Behind the end of near stand 128 bytes that may be read, and all of them are 0, also if it is empty. It never writes there.
//   many: all 0 before each call. Clearing is the caller's work, and on a short call it can take longer than the call itself. A room that is written
//   before it is read may be called `dirty` in the program: then nobody clears it.
//   Each address divides by the size of an element. Where an array is empty, its first place may be read all the same, so no address is NULL.
//   Quickest if out, near begin on 16 bytes: elsewhere a program that mostly copies takes up to 1.8 times as long, one that reckons much hardly longer.
// It keeps nothing from one call to the next, so several threads may call it at once, each with its own arrays to write to.
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
void ouro_pucell(const uint8_t *from, int64_t from_len, const int32_t *node, int64_t node_len, const int64_t *box, int64_t box_len, uint8_t *out, int64_t out_len, int64_t *many, int64_t many_len, int64_t *near, int64_t near_len);
#ifdef __cplusplus
}
#endif
#endif
