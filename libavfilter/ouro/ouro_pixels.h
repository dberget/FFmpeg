/* Pixels of 3 or 4 bytes as rows of their channels and back, and rows through a table: for filters that have loops for rows. */
#ifndef AVFILTER_OURO_OURO_PIXELS_H
#define AVFILTER_OURO_OURO_PIXELS_H

#include <stdint.h>
#include "ouro_join3.h"
#include "ouro_join4.h"
#include "ouro_split3.h"
#include "ouro_split4.h"
#if ARCH_AARCH64
#include "ouro_lut256.h"
#endif

#define OURO_PIXELS 1024 /* so many at once */

typedef struct OuroRows { uint8_t row[4][OURO_PIXELS + 64]; } OuroRows;

static inline void ouro_split(OuroRows *t, const uint8_t *src, int step, int n)
{
    if (step == 3)
        ouro_split3(src, 3 * n, t->row[0], n, t->row[1], n, t->row[2], n);
    else
        ouro_split4(src, 4 * n, t->row[0], n, t->row[1], n, t->row[2], n, t->row[3], n);
}

static inline void ouro_join(uint8_t *dst, const OuroRows *t, int step, int n)
{
    if (step == 3)
        ouro_join3(t->row[0], n, t->row[1], n, t->row[2], n, dst, 3 * n);
    else
        ouro_join4(t->row[0], n, t->row[1], n, t->row[2], n, t->row[3], n, dst, 4 * n);
}

/* dst may be src */
static inline void ouro_table_row(uint8_t *dst, const uint8_t *src, const uint8_t *table, int n)
{
#if ARCH_AARCH64
    uint8_t to[OURO_PIXELS];
    for (int x = 0; x < n; x += OURO_PIXELS) {
        const int m = FFMIN(OURO_PIXELS, n - x);
        ouro_lut256(src + x, m, table, 256, to, m);
        memcpy(dst + x, to, m);
    }
#else
    for (int x = 0; x < n; x++)
        dst[x] = table[src[x]];
#endif
}

/* pixels of `step` bytes; a channel whose table is NULL is copied. dst may be src */
static inline void ouro_table_pixels(uint8_t *dst, const uint8_t *src, const uint8_t *const table[4], int step, int n)
{
#if ARCH_AARCH64
    OuroRows t;
    for (int x = 0; x < n; x += OURO_PIXELS) {
        const int m = FFMIN(OURO_PIXELS, n - x);
        ouro_split(&t, src + x * step, step, m);
        for (int c = 0; c < step; c++)
            if (table[c])
                ouro_table_row(t.row[c], t.row[c], table[c], m);
        ouro_join(dst + x * step, &t, step, m);
    }
#else
    for (int c = 0; c < step; c++)
        if (table[c])
            for (int x = c; x < n * step; x += step)
                dst[x] = table[c][src[x]];
        else if (dst != src)
            for (int x = c; x < n * step; x += step)
                dst[x] = src[x];
#endif
}

#endif /* AVFILTER_OURO_OURO_PIXELS_H */
