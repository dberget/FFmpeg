
#include "libavfilter/ouro/ouro.h"
#ifdef OURO_LOOPS
#include <arm_neon.h>
#endif
/*
 * This file is part of FFmpeg.
 *
 * FFmpeg is free software; you can redistribute it and/or
 * modify it under the terms of the GNU Lesser General Public
 * License as published by the Free Software Foundation; either
 * version 2.1 of the License, or (at your option) any later version.
 *
 * FFmpeg is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
 * Lesser General Public License for more details.
 *
 * You should have received a copy of the GNU Lesser General Public
 * License along with FFmpeg; if not, write to the Free Software
 * Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA
 */

#include "libavutil/opt.h"
#include "libavutil/pixdesc.h"

#include "filters.h"
#include "video.h"

typedef struct EPXContext {
    const AVClass *class;

    int n;

    int (*epx_slice)(AVFilterContext *ctx, void *arg, int jobnr, int nb_jobs);
} EPXContext;

typedef struct ThreadData {
    AVFrame *in, *out;
} ThreadData;

#define OFFSET(x) offsetof(EPXContext, x)
#define FLAGS AV_OPT_FLAG_FILTERING_PARAM|AV_OPT_FLAG_VIDEO_PARAM
static const AVOption epx_options[] = {
    { "n", "set scale factor", OFFSET(n), AV_OPT_TYPE_INT, {.i64 = 3}, 2, 3, .flags = FLAGS },
    { NULL }
};

AVFILTER_DEFINE_CLASS(epx);

static int epx2_slice(AVFilterContext *ctx, void *arg, int jobnr, int nb_jobs)
{
    ThreadData *td = arg;
    const AVFrame *in = td->in;
    AVFrame *out = td->out;
    const int slice_start = ff_slice_pos(in->height, jobnr, nb_jobs);
    const int slice_end   = ff_slice_pos(in->height, jobnr + 1, nb_jobs);

    for (int p = 0; p < 1; p++) {
        const int width = in->width;
        const int height = in->height;
        const int src_linesize = in->linesize[p] / 4;
        const int dst_linesize = out->linesize[p] / 4;
        const uint32_t *src = (const uint32_t *)in->data[p];
        uint32_t *dst = (uint32_t *)out->data[p];
        const uint32_t *src_line[3];

        src_line[0] = src + src_linesize * FFMAX(slice_start - 1, 0);
        src_line[1] = src + src_linesize * slice_start;
        src_line[2] = src + src_linesize * FFMIN(slice_start + 1, height-1);

        for (int y = slice_start; y < slice_end; y++) {
            uint32_t *dst_line[2];

            dst_line[0] = dst + dst_linesize*2*y;
            dst_line[1] = dst + dst_linesize*(2*y+1);

            for (int x = 0; x < width; x++) {
                uint32_t E0, E1, E2, E3;
                uint32_t B, D, E, F, H;

                B = src_line[0][x];
                D = src_line[1][FFMAX(x-1, 0)];
                E = src_line[1][x];
                F = src_line[1][FFMIN(x+1, width - 1)];
                H = src_line[2][x];

                if (B != H && D != F) {
                    E0 = D == B ? D : E;
                    E1 = B == F ? F : E;
                    E2 = D == H ? D : E;
                    E3 = H == F ? F : E;
                } else {
                    E0 = E;
                    E1 = E;
                    E2 = E;
                    E3 = E;
                }

                dst_line[0][x*2]   = E0;
                dst_line[0][x*2+1] = E1;
                dst_line[1][x*2]   = E2;
                dst_line[1][x*2+1] = E3;
            }

            src_line[0] = src_line[1];
            src_line[1] = src_line[2];
            src_line[2] = src_line[1];

            if (y < height - 2)
                src_line[2] += src_linesize;
        }
    }

    return 0;
}

static int epx3_slice(AVFilterContext *ctx, void *arg, int jobnr, int nb_jobs)
{
    ThreadData *td = arg;
    const AVFrame *in = td->in;
    AVFrame *out = td->out;
    const int slice_start = ff_slice_pos(in->height, jobnr, nb_jobs);
    const int slice_end   = ff_slice_pos(in->height, jobnr + 1, nb_jobs);

    for (int p = 0; p < 1; p++) {
        const int width = in->width;
        const int height = in->height;
        const int src_linesize = in->linesize[p] / 4;
        const int dst_linesize = out->linesize[p] / 4;
        const uint32_t *src = (const uint32_t *)in->data[p];
        uint32_t *dst = (uint32_t *)out->data[p];
        const uint32_t *src_line[3];

        src_line[0] = src + src_linesize * FFMAX(slice_start - 1, 0);
        src_line[1] = src + src_linesize * slice_start;
        src_line[2] = src + src_linesize * FFMIN(slice_start + 1, height-1);

        for (int y = slice_start; y < slice_end; y++) {
            uint32_t *dst_line[3];

            dst_line[0] = dst + dst_linesize*3*y;
            dst_line[1] = dst + dst_linesize*(3*y+1);
            dst_line[2] = dst + dst_linesize*(3*y+2);

            for (int x = 0; x < width; x++) {
#ifdef OURO_LOOPS
        if ((1) && x>=1 && x<=(width)-5) {
            typedef int32_t ouI __attribute__((unused,ext_vector_type(4)));
typedef uint8_t ouB __attribute__((unused,ext_vector_type(4)));
typedef int8_t ouS __attribute__((unused,ext_vector_type(4)));
typedef uint16_t ouH __attribute__((unused,ext_vector_type(4)));
typedef uint32_t ouU __attribute__((unused,ext_vector_type(4)));
typedef float ouF __attribute__((unused,ext_vector_type(4)));
_Static_assert((0 * 3)==0,"store phase");
_Static_assert(((0 * 3) + 1)==1,"store phase");
_Static_assert(((0 * 3) + 2)==2,"store phase");
_Static_assert((0 * 3)==0,"store phase");
_Static_assert(((0 * 3) + 1)==1,"store phase");
_Static_assert(((0 * 3) + 2)==2,"store phase");
_Static_assert((0 * 3)==0,"store phase");
_Static_assert(((0 * 3) + 1)==1,"store phase");
_Static_assert(((0 * 3) + 2)==2,"store phase");
ouU our1; __builtin_memcpy(&our1, &src_line[0][x+(0 - 1)],sizeof(our1));
const ouI ou0 = __builtin_convertvector(our1,ouI);
ouU our2; __builtin_memcpy(&our2, &src_line[0][x+0],sizeof(our2));
const ouI ou1 = __builtin_convertvector(our2,ouI);
ouU our3; __builtin_memcpy(&our3, &src_line[0][x+(0 + 1)],sizeof(our3));
const ouI ou2 = __builtin_convertvector(our3,ouI);
ouU our4; __builtin_memcpy(&our4, &src_line[1][x+(0 - 1)],sizeof(our4));
const ouI ou3 = __builtin_convertvector(our4,ouI);
ouU our5; __builtin_memcpy(&our5, &src_line[1][x+0],sizeof(our5));
const ouI ou4 = __builtin_convertvector(our5,ouI);
ouU our6; __builtin_memcpy(&our6, &src_line[1][x+(0 + 1)],sizeof(our6));
const ouI ou5 = __builtin_convertvector(our6,ouI);
ouU our7; __builtin_memcpy(&our7, &src_line[2][x+(0 - 1)],sizeof(our7));
const ouI ou6 = __builtin_convertvector(our7,ouI);
ouU our8; __builtin_memcpy(&our8, &src_line[2][x+0],sizeof(our8));
const ouI ou7 = __builtin_convertvector(our8,ouI);
ouU our9; __builtin_memcpy(&our9, &src_line[2][x+(0 + 1)],sizeof(our9));
const ouI ou8 = __builtin_convertvector(our9,ouI);
const ouI ou9 = -(ou1 != ou7);
const ouI ou10 = -(ou3 != ou5);
const ouI ou11 = (ou9 != 0);
const ouI ou12 = (ou10 != 0);
const ouI ou13 = -(ou11 & ou12);
const ouI ou14 = ou13 != 0;
const ouI ou15 = -(ou3 == ou1);
const ouI ou16 = ou15 != 0;
const ouI ou17 = ((ou16 & ou3) | (~ou16 & ou4));
const ouI ou18 = -(ou4 != ou2);
const ouI ou19 = (ou15 != 0);
const ouI ou20 = (ou18 != 0);
const ouI ou21 = -(ou19 & ou20);
const ouI ou22 = -(ou1 == ou5);
const ouI ou23 = -(ou4 != ou0);
const ouI ou24 = (ou22 != 0);
const ouI ou25 = (ou23 != 0);
const ouI ou26 = -(ou24 & ou25);
const ouI ou27 = (ou21 != 0);
const ouI ou28 = (ou26 != 0);
const ouI ou29 = -(ou27 | ou28);
const ouI ou30 = ou29 != 0;
const ouI ou31 = ((ou30 & ou1) | (~ou30 & ou4));
const ouI ou32 = ou22 != 0;
const ouI ou33 = ((ou32 & ou5) | (~ou32 & ou4));
const ouI ou34 = -(ou4 != ou6);
const ouI ou35 = (ou34 != 0);
const ouI ou36 = -(ou19 & ou35);
const ouI ou37 = -(ou3 == ou7);
const ouI ou38 = (ou37 != 0);
const ouI ou39 = -(ou38 & ou25);
const ouI ou40 = (ou36 != 0);
const ouI ou41 = (ou39 != 0);
const ouI ou42 = -(ou40 | ou41);
const ouI ou43 = ou42 != 0;
const ouI ou44 = ((ou43 & ou3) | (~ou43 & ou4));
const ouI ou45 = -(ou4 != ou8);
const ouI ou46 = (ou45 != 0);
const ouI ou47 = -(ou24 & ou46);
const ouI ou48 = -(ou7 == ou5);
const ouI ou49 = (ou48 != 0);
const ouI ou50 = -(ou49 & ou20);
const ouI ou51 = (ou47 != 0);
const ouI ou52 = (ou50 != 0);
const ouI ou53 = -(ou51 | ou52);
const ouI ou54 = ou53 != 0;
const ouI ou55 = ((ou54 & ou5) | (~ou54 & ou4));
const ouI ou56 = ou37 != 0;
const ouI ou57 = ((ou56 & ou3) | (~ou56 & ou4));
const ouI ou58 = -(ou38 & ou46);
const ouI ou59 = -(ou49 & ou35);
const ouI ou60 = (ou58 != 0);
const ouI ou61 = (ou59 != 0);
const ouI ou62 = -(ou60 | ou61);
const ouI ou63 = ou62 != 0;
const ouI ou64 = ((ou63 & ou7) | (~ou63 & ou4));
const ouI ou65 = ou48 != 0;
const ouI ou66 = ((ou65 & ou5) | (~ou65 & ou4));
const ouI ou67 = ((ou14 & ou17) | (~ou14 & ou4));
const ouI ou68 = ((ou14 & ou31) | (~ou14 & ou4));
const ouI ou69 = ((ou14 & ou33) | (~ou14 & ou4));
const ouI ou70 = ((ou14 & ou44) | (~ou14 & ou4));
const ouI ou71 = ((ou14 & ou55) | (~ou14 & ou4));
const ouI ou72 = ((ou14 & ou57) | (~ou14 & ou4));
const ouI ou73 = ((ou14 & ou64) | (~ou14 & ou4));
const ouI ou74 = ((ou14 & ou66) | (~ou14 & ou4));
const ouU ou75 = __builtin_convertvector(ou67,ouU);
const ouU ou76 = __builtin_convertvector(ou68,ouU);
const ouU ou77 = __builtin_convertvector(ou69,ouU);
const ouU ou78 = __builtin_convertvector(ou70,ouU);
const ouU ou79 = __builtin_convertvector(ou4,ouU);
const ouU ou80 = __builtin_convertvector(ou71,ouU);
const ouU ou81 = __builtin_convertvector(ou72,ouU);
const ouU ou82 = __builtin_convertvector(ou73,ouU);
const ouU ou83 = __builtin_convertvector(ou74,ouU);
vst3q_u32(&dst_line[0][x*3], ((uint32x4x3_t){{ou75,ou76,ou77}}));
vst3q_u32(&dst_line[1][x*3], ((uint32x4x3_t){{ou78,ou79,ou80}}));
vst3q_u32(&dst_line[2][x*3], ((uint32x4x3_t){{ou81,ou82,ou83}}));
            x+=3;
            continue;
        }

#endif
                uint32_t E0, E1, E2, E3, E4, E5, E6, E7, E8;
                uint32_t A, B, C, D, E, F, G, H, I;

                A = src_line[0][FFMAX(x-1, 0)];
                B = src_line[0][x];
                C = src_line[0][FFMIN(x+1, width - 1)];
                D = src_line[1][FFMAX(x-1, 0)];
                E = src_line[1][x];
                F = src_line[1][FFMIN(x+1, width - 1)];
                G = src_line[2][FFMAX(x-1, 0)];
                H = src_line[2][x];
                I = src_line[2][FFMIN(x+1, width - 1)];

                if (B != H && D != F) {
                    E0 = D == B ? D : E;
                    E1 = (D == B && E != C) || (B == F && E != A) ? B : E;
                    E2 = B == F ? F : E;
                    E3 = (D == B && E != G) || (D == H && E != A) ? D : E;
                    E4 = E;
                    E5 = (B == F && E != I) || (H == F && E != C) ? F : E;
                    E6 = D == H ? D : E;
                    E7 = (D == H && E != I) || (H == F && E != G) ? H : E;
                    E8 = H == F ? F : E;
                } else {
                    E0 = E;
                    E1 = E;
                    E2 = E;
                    E3 = E;
                    E4 = E;
                    E5 = E;
                    E6 = E;
                    E7 = E;
                    E8 = E;
                }

                dst_line[0][x*3]   = E0;
                dst_line[0][x*3+1] = E1;
                dst_line[0][x*3+2] = E2;
                dst_line[1][x*3]   = E3;
                dst_line[1][x*3+1] = E4;
                dst_line[1][x*3+2] = E5;
                dst_line[2][x*3]   = E6;
                dst_line[2][x*3+1] = E7;
                dst_line[2][x*3+2] = E8;
            }

            src_line[0] = src_line[1];
            src_line[1] = src_line[2];
            src_line[2] = src_line[1];

            if (y < height - 2)
                src_line[2] += src_linesize;
        }
    }

    return 0;
}

static int config_output(AVFilterLink *outlink)
{
    AVFilterContext *ctx = outlink->src;
    EPXContext *s = ctx->priv;
    AVFilterLink *inlink = ctx->inputs[0];
    const AVPixFmtDescriptor *desc;

    desc = av_pix_fmt_desc_get(outlink->format);
    if (!desc)
        return AVERROR_BUG;

    outlink->w = inlink->w * s->n;
    outlink->h = inlink->h * s->n;

    switch (s->n) {
    case 2:
        s->epx_slice = epx2_slice;
        break;
    case 3:
        s->epx_slice = epx3_slice;
        break;
    }

    return 0;
}

static const enum AVPixelFormat pix_fmts[] = {
    AV_PIX_FMT_RGBA, AV_PIX_FMT_BGRA, AV_PIX_FMT_ARGB, AV_PIX_FMT_ABGR,
    AV_PIX_FMT_NONE,
};

static int filter_frame(AVFilterLink *inlink, AVFrame *in)
{
    AVFilterContext *ctx = inlink->dst;
    AVFilterLink *outlink = ctx->outputs[0];
    EPXContext *s = ctx->priv;
    ThreadData td;

    AVFrame *out = ff_get_video_buffer(outlink, outlink->w, outlink->h);
    if (!out) {
        av_frame_free(&in);
        return AVERROR(ENOMEM);
    }

    av_frame_copy_props(out, in);

    td.in = in, td.out = out;
    ff_filter_execute(ctx, s->epx_slice, &td, NULL,
                      FFMIN(inlink->h, ff_filter_get_nb_threads(ctx)));

    av_frame_free(&in);
    return ff_filter_frame(outlink, out);
}

static const AVFilterPad inputs[] = {
    {
        .name         = "default",
        .type         = AVMEDIA_TYPE_VIDEO,
        .filter_frame = filter_frame,
    },
};

static const AVFilterPad outputs[] = {
    {
        .name         = "default",
        .type         = AVMEDIA_TYPE_VIDEO,
        .config_props = config_output,
    },
};

const FFFilter ff_vf_epx = {
    .p.name        = "epx",
    .p.description = NULL_IF_CONFIG_SMALL("Scale the input using EPX algorithm."),
    .p.priv_class  = &epx_class,
    .p.flags       = AVFILTER_FLAG_SLICE_THREADS,
    FILTER_INPUTS(inputs),
    FILTER_OUTPUTS(outputs),
    FILTER_PIXFMTS_ARRAY(pix_fmts),
    .priv_size     = sizeof(EPXContext),
};
