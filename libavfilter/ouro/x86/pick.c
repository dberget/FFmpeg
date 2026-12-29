/* Written by a program. Which of the two codes of a loop the chip can run. */
#define OURO_X86 1
#include "libavfilter/ouro/ouro.h"

#if defined(OURO_LOOPS) && ARCH_X86_64
#include "libavutil/cpu.h"
#include "libavfilter/ouro/ourank3.h"
#include "libavfilter/ouro/ourank5.h"
#include "libavfilter/ouro/ourank7.h"
#include "libavfilter/ouro/ouro_deflate.h"
#include "libavfilter/ouro/ouro_dilation.h"
#include "libavfilter/ouro/ouro_double_threshold.h"
#include "libavfilter/ouro/ouro_erosion.h"
#include "libavfilter/ouro/ouro_inflate.h"
#include "libavfilter/ouro/ouro_non_maximum.h"
#include "libavfilter/ouro/ouro_normalize.h"
#include "libavfilter/ouro/purebitplanenoise.h"
#include "libavfilter/ouro/purechromashift.h"
#include "libavfilter/ouro/purelumakey.h"
#include "libavfilter/ouro/purergbashift.h"
#include "libavfilter/ouro/ouro_unsharp.h"
#include "libavfilter/ouro/ouro_vmaf_down.h"
#include "libavfilter/ouro/ouro_vmaf_along.h"
#include "libavfilter/ouro/ouro_colormatrix420.h"
#include "libavfilter/ouro/ouro_huesat4.h"
#include "libavfilter/ouro/ouro_huesat3.h"
#include "libavfilter/ouro/ouro_rotate1.h"
#include "libavfilter/ouro/ouro_perspective.h"
#include "libavfilter/ouro/ouro_deband8.h"
#include "libavfilter/ouro/ouro_median3.h"
#include "libavfilter/ouro/ouro_median5.h"
#include "libavfilter/ouro/ouro_median7.h"
#include "libavfilter/ouro/ouro_colorbalance.h"
#include "libavfilter/ouro/ouro_split3.h"
#include "libavfilter/ouro/ouro_join3.h"
#include "libavfilter/ouro/ouro_split4.h"
#include "libavfilter/ouro/ouro_join4.h"
#include "libavfilter/ouro/ouro_hqdn4.h"
#include "libavfilter/ouro/ouro_blend10.h"
#include "libavfilter/ouro/ouro_count4.h"
#include "libavfilter/ouro/ouro_luma.h"
#include "libavfilter/ouro/ouro_histeq.h"
#include "libavfilter/ouro/ouro_cas.h"
#include "libavfilter/ouro/ouro_cas16.h"
#include "libavfilter/ouro/ouro_vibrance.h"
#include "libavfilter/ouro/ouro_lutcube.h"
#include "libavfilter/ouro/ouro_nlbox3.h"
#include "libavfilter/ouro/ouro_nlbox.h"
#include "libavfilter/ouro/ouro_nlmean.h"
#include "libavfilter/ouro/ouro_dct16rows.h"
#include "libavfilter/ouro/ouro_dct16.h"
#include "libavfilter/ouro/ouro_dct8rows.h"
#include "libavfilter/ouro/ouro_dct8.h"
#include "libavfilter/ouro/ouro_gfbox.h"
#include "libavfilter/ouro/ouro_gfin8.h"
#include "libavfilter/ouro/ouro_gfin16.h"
#include "libavfilter/ouro/ouro_gfmul.h"
#include "libavfilter/ouro/ouro_gfab.h"
#include "libavfilter/ouro/ouro_gfout8.h"
#include "libavfilter/ouro/ouro_gfout16.h"
#include "libavfilter/ouro/ouro_vgsum9.h"
#include "libavfilter/ouro/ouro_vgsum7.h"
#include "libavfilter/ouro/ouro_vgsplit.h"
#include "libavfilter/ouro/ouro_vgzip.h"
#include "libavfilter/ouro/ouro_vgsoft.h"
#include "libavfilter/ouro/ouro_vghard.h"
#include "libavfilter/ouro/ouro_vgqian.h"
#include "libavfilter/ouro/ouro_vgin8.h"
#include "libavfilter/ouro/ouro_vgin16.h"
#include "libavfilter/ouro/ouro_vgout8.h"
#include "libavfilter/ouro/ouro_vgout16.h"
#include "libavfilter/ouro/ouro_mono.h"
#include "libavfilter/ouro/ouro_miluma.h"
#include "libavfilter/ouro/ouro_michroma.h"
#include "libavfilter/ouro/ouro_miend.h"
#include "libavfilter/ouro/ouro_mipick.h"
#include "libavfilter/ouro/ouro_mesad.h"
#include "libavfilter/ouro/ouro_xbyuv.h"
#include "libavfilter/ouro/ouro_xbdiff.h"
#include "libavfilter/ouro/ouro_xbcell.h"
#include "libavfilter/ouro/ouro_xbrule.h"
#include "libavfilter/ouro/ouro_xbmix2.h"
#include "libavfilter/ouro/ouro_xbmix3.h"
#include "libavfilter/ouro/ouro_xbmix4.h"
#include "libavfilter/ouro/ouro_xbrule3.h"
#include "libavfilter/ouro/ouro_hqflag.h"
#include "libavfilter/ouro/ouro_hqindex.h"
#include "libavfilter/ouro/ouro_hqmix1.h"
#include "libavfilter/ouro/ouro_hqmix2.h"
#include "libavfilter/ouro/ouro_bilnear8.h"
#include "libavfilter/ouro/ouro_bilnear16.h"
#include "libavfilter/ouro/ouro_bilreal8.h"
#include "libavfilter/ouro/ouro_bilreal16.h"
#include "libavfilter/ouro/ouro_bilturn.h"
#include "libavfilter/ouro/ouro_bilback.h"
#include "libavfilter/ouro/ouro_bilrow.h"
#include "libavfilter/ouro/ouro_bildown.h"
#include "libavfilter/ouro/ouro_bilup.h"
#include "libavfilter/ouro/ouro_xfstep.h"
#include "libavfilter/ouro/ouro_xfmix8.h"
#include "libavfilter/ouro/ouro_xfmix16.h"
#include "libavfilter/ouro/ouro_xfdist8.h"
#include "libavfilter/ouro/ouro_xfdist16.h"
#include "libavfilter/ouro/ouro_xfpick8.h"
#include "libavfilter/ouro/ouro_xfpick16.h"
#include "libavfilter/ouro/ouro_xffade8.h"
#include "libavfilter/ouro/ouro_xffade16.h"
#include "libavfilter/ouro/ouro_xfover8.h"
#include "libavfilter/ouro/ouro_xfover16.h"
#include "libavfilter/ouro/ouro_xfgrey8.h"
#include "libavfilter/ouro/ouro_xfgrey16.h"
#include "libavfilter/ouro/ouro_tmhable.h"
#include "libavfilter/ouro/ouro_tmmobius.h"
#include "libavfilter/ouro/ouro_tmclip.h"
#include "libavfilter/ouro/ouro_tmodd.h"
#include "libavfilter/ouro/ouro_coltemp8.h"
#include "libavfilter/ouro/ouro_coltemp16.h"
#include "libavfilter/ouro/ouro_scscale.h"
#include "libavfilter/ouro/ouro_scadd.h"
#include "libavfilter/ouro/ouro_scend.h"
#include "libavfilter/ouro/ouro_fmcomb.h"
#include "libavfilter/ouro/ouro_fmcols.h"
#include "libavfilter/ouro/ouro_fmabs.h"
#include "libavfilter/ouro/ouro_fmnear.h"
#include "libavfilter/ouro/ouro_fmmap.h"
#include "libavfilter/ouro/ouro_fmsums.h"
#include "libavfilter/ouro/ouro_edblur.h"
#include "libavfilter/ouro/ouro_edsobel.h"
#include "libavfilter/ouro/ouro_ckdist8.h"
#include "libavfilter/ouro/ouro_ckhard8.h"
#include "libavfilter/ouro/ouro_cksoft8.h"
#include "libavfilter/ouro/ouro_ckdist16.h"
#include "libavfilter/ouro/ouro_ckhard16.h"
#include "libavfilter/ouro/ouro_cksoft16.h"
#include "libavfilter/ouro/ouro_chhard8.h"
#include "libavfilter/ouro/ouro_chhard16.h"
#include "libavfilter/ouro/ouro_hvkey8.h"
#include "libavfilter/ouro/ouro_hvhard8.h"
#include "libavfilter/ouro/ouro_hvhold8.h"
#include "libavfilter/ouro/ouro_bltab.h"
#include "libavfilter/ouro/ouro_pghist.h"
#include "libavfilter/ouro/ouro_pgcut.h"
#include "libavfilter/ouro/ouro_pudith.h"
#include "libavfilter/ouro/ouro_pulook.h"
#include "libavfilter/ouro/ouro_pudown.h"
#include "libavfilter/ouro/ouro_pubayer.h"
#include "libavfilter/ouro/ouro_pufloyd.h"
#include "libavfilter/ouro/ouro_pglab.h"
#include "libavfilter/ouro/ouro_pucell.h"
#include "libavfilter/ouro/ouro_puwave.h"
#include "libavfilter/ouro/ouro_ovrow.h"
#include "libavfilter/ouro/ouro_fdrow.h"
#include "libavfilter/ouro/ouro_fdrow16.h"
#include "libavfilter/ouro/ouro_fdpack.h"
#include "libavfilter/ouro/ouro_keysum.h"
#include "libavfilter/ouro/ouro_keycut.h"
#include "libavfilter/ouro/ouro_keysoft.h"
#include "libavfilter/ouro/ouro_keyhold.h"
#include "libavfilter/ouro/ouro_dsrow.h"
#include "libavfilter/ouro/ouro_affind.h"
#include "libavfilter/ouro/ouro_afpick.h"

void ourank3_avx2(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, uint8_t *dst, int64_t dst_len);
void ourank3_any(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, uint8_t *dst, int64_t dst_len);
void ourank3(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, uint8_t *dst, int64_t dst_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ourank3_avx2(r0, r0_len, r1, r1_len, r2, r2_len, dst, dst_len);
    else
        ourank3_any(r0, r0_len, r1, r1_len, r2, r2_len, dst, dst_len);
}

void ourank5_avx2(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, uint8_t *dst, int64_t dst_len);
void ourank5_any(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, uint8_t *dst, int64_t dst_len);
void ourank5(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, uint8_t *dst, int64_t dst_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ourank5_avx2(r0, r0_len, r1, r1_len, r2, r2_len, r3, r3_len, r4, r4_len, dst, dst_len);
    else
        ourank5_any(r0, r0_len, r1, r1_len, r2, r2_len, r3, r3_len, r4, r4_len, dst, dst_len);
}

void ourank7_avx2(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, const uint8_t *r5, int64_t r5_len, const uint8_t *r6, int64_t r6_len, uint8_t *dst, int64_t dst_len);
void ourank7_any(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, const uint8_t *r5, int64_t r5_len, const uint8_t *r6, int64_t r6_len, uint8_t *dst, int64_t dst_len);
void ourank7(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, const uint8_t *r5, int64_t r5_len, const uint8_t *r6, int64_t r6_len, uint8_t *dst, int64_t dst_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ourank7_avx2(r0, r0_len, r1, r1_len, r2, r2_len, r3, r3_len, r4, r4_len, r5, r5_len, r6, r6_len, dst, dst_len);
    else
        ourank7_any(r0, r0_len, r1, r1_len, r2, r2_len, r3, r3_len, r4, r4_len, r5, r5_len, r6, r6_len, dst, dst_len);
}

void ouro_deflate_avx2(const uint8_t *p, int64_t p_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const uint8_t *d, int64_t d_len, const uint8_t *e, int64_t e_len, const uint8_t *f, int64_t f_len, const uint8_t *g, int64_t g_len, const uint8_t *h, int64_t h_len, const int32_t *thr, int64_t thr_len, uint8_t *out, int64_t out_len);
void ouro_deflate_any(const uint8_t *p, int64_t p_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const uint8_t *d, int64_t d_len, const uint8_t *e, int64_t e_len, const uint8_t *f, int64_t f_len, const uint8_t *g, int64_t g_len, const uint8_t *h, int64_t h_len, const int32_t *thr, int64_t thr_len, uint8_t *out, int64_t out_len);
void ouro_deflate(const uint8_t *p, int64_t p_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const uint8_t *d, int64_t d_len, const uint8_t *e, int64_t e_len, const uint8_t *f, int64_t f_len, const uint8_t *g, int64_t g_len, const uint8_t *h, int64_t h_len, const int32_t *thr, int64_t thr_len, uint8_t *out, int64_t out_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_deflate_avx2(p, p_len, a, a_len, b, b_len, c, c_len, d, d_len, e, e_len, f, f_len, g, g_len, h, h_len, thr, thr_len, out, out_len);
    else
        ouro_deflate_any(p, p_len, a, a_len, b, b_len, c, c_len, d, d_len, e, e_len, f, f_len, g, g_len, h, h_len, thr, thr_len, out, out_len);
}

void ouro_dilation_avx2(const uint8_t *p, int64_t p_len, const uint8_t *c0, int64_t c0_len, const uint8_t *c1, int64_t c1_len, const uint8_t *c2, int64_t c2_len, const uint8_t *c3, int64_t c3_len, const uint8_t *c4, int64_t c4_len, const uint8_t *c5, int64_t c5_len, const uint8_t *c6, int64_t c6_len, const uint8_t *c7, int64_t c7_len, const int32_t *thr, int64_t thr_len, uint8_t *dst, int64_t dst_len);
void ouro_dilation_any(const uint8_t *p, int64_t p_len, const uint8_t *c0, int64_t c0_len, const uint8_t *c1, int64_t c1_len, const uint8_t *c2, int64_t c2_len, const uint8_t *c3, int64_t c3_len, const uint8_t *c4, int64_t c4_len, const uint8_t *c5, int64_t c5_len, const uint8_t *c6, int64_t c6_len, const uint8_t *c7, int64_t c7_len, const int32_t *thr, int64_t thr_len, uint8_t *dst, int64_t dst_len);
void ouro_dilation(const uint8_t *p, int64_t p_len, const uint8_t *c0, int64_t c0_len, const uint8_t *c1, int64_t c1_len, const uint8_t *c2, int64_t c2_len, const uint8_t *c3, int64_t c3_len, const uint8_t *c4, int64_t c4_len, const uint8_t *c5, int64_t c5_len, const uint8_t *c6, int64_t c6_len, const uint8_t *c7, int64_t c7_len, const int32_t *thr, int64_t thr_len, uint8_t *dst, int64_t dst_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_dilation_avx2(p, p_len, c0, c0_len, c1, c1_len, c2, c2_len, c3, c3_len, c4, c4_len, c5, c5_len, c6, c6_len, c7, c7_len, thr, thr_len, dst, dst_len);
    else
        ouro_dilation_any(p, p_len, c0, c0_len, c1, c1_len, c2, c2_len, c3, c3_len, c4, c4_len, c5, c5_len, c6, c6_len, c7, c7_len, thr, thr_len, dst, dst_len);
}

void ouro_double_threshold_avx2(const uint8_t *s, int64_t s_len, const uint8_t *u, int64_t u_len, const uint8_t *d, int64_t d_len, const uint8_t *lh, int64_t lh_len, uint8_t *out, int64_t out_len);
void ouro_double_threshold_any(const uint8_t *s, int64_t s_len, const uint8_t *u, int64_t u_len, const uint8_t *d, int64_t d_len, const uint8_t *lh, int64_t lh_len, uint8_t *out, int64_t out_len);
void ouro_double_threshold(const uint8_t *s, int64_t s_len, const uint8_t *u, int64_t u_len, const uint8_t *d, int64_t d_len, const uint8_t *lh, int64_t lh_len, uint8_t *out, int64_t out_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_double_threshold_avx2(s, s_len, u, u_len, d, d_len, lh, lh_len, out, out_len);
    else
        ouro_double_threshold_any(s, s_len, u, u_len, d, d_len, lh, lh_len, out, out_len);
}

void ouro_erosion_avx2(const uint8_t *p, int64_t p_len, const uint8_t *c0, int64_t c0_len, const uint8_t *c1, int64_t c1_len, const uint8_t *c2, int64_t c2_len, const uint8_t *c3, int64_t c3_len, const uint8_t *c4, int64_t c4_len, const uint8_t *c5, int64_t c5_len, const uint8_t *c6, int64_t c6_len, const uint8_t *c7, int64_t c7_len, const int32_t *thr, int64_t thr_len, uint8_t *dst, int64_t dst_len);
void ouro_erosion_any(const uint8_t *p, int64_t p_len, const uint8_t *c0, int64_t c0_len, const uint8_t *c1, int64_t c1_len, const uint8_t *c2, int64_t c2_len, const uint8_t *c3, int64_t c3_len, const uint8_t *c4, int64_t c4_len, const uint8_t *c5, int64_t c5_len, const uint8_t *c6, int64_t c6_len, const uint8_t *c7, int64_t c7_len, const int32_t *thr, int64_t thr_len, uint8_t *dst, int64_t dst_len);
void ouro_erosion(const uint8_t *p, int64_t p_len, const uint8_t *c0, int64_t c0_len, const uint8_t *c1, int64_t c1_len, const uint8_t *c2, int64_t c2_len, const uint8_t *c3, int64_t c3_len, const uint8_t *c4, int64_t c4_len, const uint8_t *c5, int64_t c5_len, const uint8_t *c6, int64_t c6_len, const uint8_t *c7, int64_t c7_len, const int32_t *thr, int64_t thr_len, uint8_t *dst, int64_t dst_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_erosion_avx2(p, p_len, c0, c0_len, c1, c1_len, c2, c2_len, c3, c3_len, c4, c4_len, c5, c5_len, c6, c6_len, c7, c7_len, thr, thr_len, dst, dst_len);
    else
        ouro_erosion_any(p, p_len, c0, c0_len, c1, c1_len, c2, c2_len, c3, c3_len, c4, c4_len, c5, c5_len, c6, c6_len, c7, c7_len, thr, thr_len, dst, dst_len);
}

void ouro_inflate_avx2(const uint8_t *p, int64_t p_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const uint8_t *d, int64_t d_len, const uint8_t *e, int64_t e_len, const uint8_t *f, int64_t f_len, const uint8_t *g, int64_t g_len, const uint8_t *h, int64_t h_len, const int32_t *thr, int64_t thr_len, uint8_t *out, int64_t out_len);
void ouro_inflate_any(const uint8_t *p, int64_t p_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const uint8_t *d, int64_t d_len, const uint8_t *e, int64_t e_len, const uint8_t *f, int64_t f_len, const uint8_t *g, int64_t g_len, const uint8_t *h, int64_t h_len, const int32_t *thr, int64_t thr_len, uint8_t *out, int64_t out_len);
void ouro_inflate(const uint8_t *p, int64_t p_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const uint8_t *d, int64_t d_len, const uint8_t *e, int64_t e_len, const uint8_t *f, int64_t f_len, const uint8_t *g, int64_t g_len, const uint8_t *h, int64_t h_len, const int32_t *thr, int64_t thr_len, uint8_t *out, int64_t out_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_inflate_avx2(p, p_len, a, a_len, b, b_len, c, c_len, d, d_len, e, e_len, f, f_len, g, g_len, h, h_len, thr, thr_len, out, out_len);
    else
        ouro_inflate_any(p, p_len, a, a_len, b, b_len, c, c_len, d, d_len, e, e_len, f, f_len, g, g_len, h, h_len, thr, thr_len, out, out_len);
}

void ouro_non_maximum_avx2(const uint8_t *dir, int64_t dir_len, const uint16_t *s, int64_t s_len, const uint16_t *u, int64_t u_len, const uint16_t *d, int64_t d_len, uint8_t *out, int64_t out_len);
void ouro_non_maximum_any(const uint8_t *dir, int64_t dir_len, const uint16_t *s, int64_t s_len, const uint16_t *u, int64_t u_len, const uint16_t *d, int64_t d_len, uint8_t *out, int64_t out_len);
void ouro_non_maximum(const uint8_t *dir, int64_t dir_len, const uint16_t *s, int64_t s_len, const uint16_t *u, int64_t u_len, const uint16_t *d, int64_t d_len, uint8_t *out, int64_t out_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_non_maximum_avx2(dir, dir_len, s, s_len, u, u_len, d, d_len, out, out_len);
    else
        ouro_non_maximum_any(dir, dir_len, s, s_len, u, u_len, d, d_len, out, out_len);
}

void ouro_normalize_avx2(const uint8_t *s, int64_t s_len, uint8_t *lo, int64_t lo_len, uint8_t *hi, int64_t hi_len);
void ouro_normalize_any(const uint8_t *s, int64_t s_len, uint8_t *lo, int64_t lo_len, uint8_t *hi, int64_t hi_len);
void ouro_normalize(const uint8_t *s, int64_t s_len, uint8_t *lo, int64_t lo_len, uint8_t *hi, int64_t hi_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_normalize_avx2(s, s_len, lo, lo_len, hi, hi_len);
    else
        ouro_normalize_any(s, s_len, lo, lo_len, hi, hi_len);
}

void purebitplanenoise_avx2(const uint8_t *mid, int64_t mid_len, const uint8_t *left, int64_t left_len, const uint8_t *right, int64_t right_len, const uint8_t *side, int64_t side_len, const int32_t *cfg, int64_t cfg_len, int64_t *total, int64_t total_len);
void purebitplanenoise_any(const uint8_t *mid, int64_t mid_len, const uint8_t *left, int64_t left_len, const uint8_t *right, int64_t right_len, const uint8_t *side, int64_t side_len, const int32_t *cfg, int64_t cfg_len, int64_t *total, int64_t total_len);
void purebitplanenoise(const uint8_t *mid, int64_t mid_len, const uint8_t *left, int64_t left_len, const uint8_t *right, int64_t right_len, const uint8_t *side, int64_t side_len, const int32_t *cfg, int64_t cfg_len, int64_t *total, int64_t total_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        purebitplanenoise_avx2(mid, mid_len, left, left_len, right, right_len, side, side_len, cfg, cfg_len, total, total_len);
    else
        purebitplanenoise_any(mid, mid_len, left, left_len, right, right_len, side, side_len, cfg, cfg_len, total, total_len);
}

void purechromashift_avx2(const uint8_t *src, int64_t src_len, const int32_t *cfg, int64_t cfg_len, uint8_t *dst, int64_t dst_len);
void purechromashift_any(const uint8_t *src, int64_t src_len, const int32_t *cfg, int64_t cfg_len, uint8_t *dst, int64_t dst_len);
void purechromashift(const uint8_t *src, int64_t src_len, const int32_t *cfg, int64_t cfg_len, uint8_t *dst, int64_t dst_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        purechromashift_avx2(src, src_len, cfg, cfg_len, dst, dst_len);
    else
        purechromashift_any(src, src_len, cfg, cfg_len, dst, dst_len);
}

void purelumakey_avx2(const uint8_t *luma, int64_t luma_len, const uint8_t *alpha, int64_t alpha_len, const int32_t *cfg, int64_t cfg_len, uint8_t *dst, int64_t dst_len);
void purelumakey_any(const uint8_t *luma, int64_t luma_len, const uint8_t *alpha, int64_t alpha_len, const int32_t *cfg, int64_t cfg_len, uint8_t *dst, int64_t dst_len);
void purelumakey(const uint8_t *luma, int64_t luma_len, const uint8_t *alpha, int64_t alpha_len, const int32_t *cfg, int64_t cfg_len, uint8_t *dst, int64_t dst_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        purelumakey_avx2(luma, luma_len, alpha, alpha_len, cfg, cfg_len, dst, dst_len);
    else
        purelumakey_any(luma, luma_len, alpha, alpha_len, cfg, cfg_len, dst, dst_len);
}

void purergbashift_avx2(const uint8_t *src, int64_t src_len, const int32_t *cfg, int64_t cfg_len, uint8_t *dst, int64_t dst_len);
void purergbashift_any(const uint8_t *src, int64_t src_len, const int32_t *cfg, int64_t cfg_len, uint8_t *dst, int64_t dst_len);
void purergbashift(const uint8_t *src, int64_t src_len, const int32_t *cfg, int64_t cfg_len, uint8_t *dst, int64_t dst_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        purergbashift_avx2(src, src_len, cfg, cfg_len, dst, dst_len);
    else
        purergbashift_any(src, src_len, cfg, cfg_len, dst, dst_len);
}

void ouro_unsharp_avx2(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, const int32_t *set, int64_t set_len, uint8_t *out, int64_t out_len, uint16_t *v, int64_t v_len);
void ouro_unsharp_any(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, const int32_t *set, int64_t set_len, uint8_t *out, int64_t out_len, uint16_t *v, int64_t v_len);
void ouro_unsharp(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, const int32_t *set, int64_t set_len, uint8_t *out, int64_t out_len, uint16_t *v, int64_t v_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_unsharp_avx2(r0, r0_len, r1, r1_len, r2, r2_len, r3, r3_len, r4, r4_len, set, set_len, out, out_len, v, v_len);
    else
        ouro_unsharp_any(r0, r0_len, r1, r1_len, r2, r2_len, r3, r3_len, r4, r4_len, set, set_len, out, out_len, v, v_len);
}

void ouro_vmaf_down_avx2(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, uint16_t *out, int64_t out_len);
void ouro_vmaf_down_any(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, uint16_t *out, int64_t out_len);
void ouro_vmaf_down(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, uint16_t *out, int64_t out_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_vmaf_down_avx2(r0, r0_len, r1, r1_len, r2, r2_len, r3, r3_len, r4, r4_len, out, out_len);
    else
        ouro_vmaf_down_any(r0, r0_len, r1, r1_len, r2, r2_len, r3, r3_len, r4, r4_len, out, out_len);
}

void ouro_vmaf_along_avx2(const uint16_t *s, int64_t s_len, uint16_t *out, int64_t out_len);
void ouro_vmaf_along_any(const uint16_t *s, int64_t s_len, uint16_t *out, int64_t out_len);
void ouro_vmaf_along(const uint16_t *s, int64_t s_len, uint16_t *out, int64_t out_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_vmaf_along_avx2(s, s_len, out, out_len);
    else
        ouro_vmaf_along_any(s, s_len, out, out_len);
}

void ouro_colormatrix420_avx2(const uint8_t *u, int64_t u_len, const uint8_t *v, int64_t v_len, const uint8_t *y, int64_t y_len, const uint8_t *z, int64_t z_len, const int32_t *c, int64_t c_len, uint8_t *yo, int64_t yo_len, uint8_t *zo, int64_t zo_len, uint8_t *uo, int64_t uo_len, uint8_t *vo, int64_t vo_len, int16_t *add, int64_t add_len);
void ouro_colormatrix420_any(const uint8_t *u, int64_t u_len, const uint8_t *v, int64_t v_len, const uint8_t *y, int64_t y_len, const uint8_t *z, int64_t z_len, const int32_t *c, int64_t c_len, uint8_t *yo, int64_t yo_len, uint8_t *zo, int64_t zo_len, uint8_t *uo, int64_t uo_len, uint8_t *vo, int64_t vo_len, int16_t *add, int64_t add_len);
void ouro_colormatrix420(const uint8_t *u, int64_t u_len, const uint8_t *v, int64_t v_len, const uint8_t *y, int64_t y_len, const uint8_t *z, int64_t z_len, const int32_t *c, int64_t c_len, uint8_t *yo, int64_t yo_len, uint8_t *zo, int64_t zo_len, uint8_t *uo, int64_t uo_len, uint8_t *vo, int64_t vo_len, int16_t *add, int64_t add_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_colormatrix420_avx2(u, u_len, v, v_len, y, y_len, z, z_len, c, c_len, yo, yo_len, zo, zo_len, uo, uo_len, vo, vo_len, add, add_len);
    else
        ouro_colormatrix420_any(u, u_len, v, v_len, y, y_len, z, z_len, c, c_len, yo, yo_len, zo, zo_len, uo, uo_len, vo, vo_len, add, add_len);
}

void ouro_huesat4_avx2(const uint8_t *p, int64_t p_len, const int32_t *m, int64_t m_len, uint8_t *out, int64_t out_len);
void ouro_huesat4_any(const uint8_t *p, int64_t p_len, const int32_t *m, int64_t m_len, uint8_t *out, int64_t out_len);
void ouro_huesat4(const uint8_t *p, int64_t p_len, const int32_t *m, int64_t m_len, uint8_t *out, int64_t out_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_huesat4_avx2(p, p_len, m, m_len, out, out_len);
    else
        ouro_huesat4_any(p, p_len, m, m_len, out, out_len);
}

void ouro_huesat3_avx2(const uint8_t *p, int64_t p_len, const int32_t *m, int64_t m_len, uint8_t *out, int64_t out_len, uint8_t *q, int64_t q_len, uint8_t *r, int64_t r_len);
void ouro_huesat3_any(const uint8_t *p, int64_t p_len, const int32_t *m, int64_t m_len, uint8_t *out, int64_t out_len, uint8_t *q, int64_t q_len, uint8_t *r, int64_t r_len);
void ouro_huesat3(const uint8_t *p, int64_t p_len, const int32_t *m, int64_t m_len, uint8_t *out, int64_t out_len, uint8_t *q, int64_t q_len, uint8_t *r, int64_t r_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_huesat3_avx2(p, p_len, m, m_len, out, out_len, q, q_len, r, r_len);
    else
        ouro_huesat3_any(p, p_len, m, m_len, out, out_len, q, q_len, r, r_len);
}

void ouro_rotate1_avx2(const uint8_t *src, int64_t src_len, const int32_t *set, int64_t set_len, uint8_t *out, int64_t out_len, int32_t *p0, int64_t p0_len, int32_t *p1, int64_t p1_len, int32_t *gx, int64_t gx_len, uint16_t *a, int64_t a_len, uint16_t *b, int64_t b_len);
void ouro_rotate1_any(const uint8_t *src, int64_t src_len, const int32_t *set, int64_t set_len, uint8_t *out, int64_t out_len, int32_t *p0, int64_t p0_len, int32_t *p1, int64_t p1_len, int32_t *gx, int64_t gx_len, uint16_t *a, int64_t a_len, uint16_t *b, int64_t b_len);
void ouro_rotate1(const uint8_t *src, int64_t src_len, const int32_t *set, int64_t set_len, uint8_t *out, int64_t out_len, int32_t *p0, int64_t p0_len, int32_t *p1, int64_t p1_len, int32_t *gx, int64_t gx_len, uint16_t *a, int64_t a_len, uint16_t *b, int64_t b_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_rotate1_avx2(src, src_len, set, set_len, out, out_len, p0, p0_len, p1, p1_len, gx, gx_len, a, a_len, b, b_len);
    else
        ouro_rotate1_any(src, src_len, set, set_len, out, out_len, p0, p0_len, p1, p1_len, gx, gx_len, a, a_len, b, b_len);
}

void ouro_perspective_avx2(const uint8_t *src, int64_t src_len, const int32_t *pv, int64_t pv_len, const int32_t *set, int64_t set_len, uint8_t *out, int64_t out_len, int32_t *p0, int64_t p0_len, int32_t *gx, int64_t gx_len, int32_t *gy, int64_t gy_len, uint16_t *a, int64_t a_len, uint16_t *b, int64_t b_len, int32_t *uu, int64_t uu_len, int32_t *vv, int64_t vv_len);
void ouro_perspective_any(const uint8_t *src, int64_t src_len, const int32_t *pv, int64_t pv_len, const int32_t *set, int64_t set_len, uint8_t *out, int64_t out_len, int32_t *p0, int64_t p0_len, int32_t *gx, int64_t gx_len, int32_t *gy, int64_t gy_len, uint16_t *a, int64_t a_len, uint16_t *b, int64_t b_len, int32_t *uu, int64_t uu_len, int32_t *vv, int64_t vv_len);
void ouro_perspective(const uint8_t *src, int64_t src_len, const int32_t *pv, int64_t pv_len, const int32_t *set, int64_t set_len, uint8_t *out, int64_t out_len, int32_t *p0, int64_t p0_len, int32_t *gx, int64_t gx_len, int32_t *gy, int64_t gy_len, uint16_t *a, int64_t a_len, uint16_t *b, int64_t b_len, int32_t *uu, int64_t uu_len, int32_t *vv, int64_t vv_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_perspective_avx2(src, src_len, pv, pv_len, set, set_len, out, out_len, p0, p0_len, gx, gx_len, gy, gy_len, a, a_len, b, b_len, uu, uu_len, vv, vv_len);
    else
        ouro_perspective_any(src, src_len, pv, pv_len, set, set_len, out, out_len, p0, p0_len, gx, gx_len, gy, gy_len, a, a_len, b, b_len, uu, uu_len, vv, vv_len);
}

void ouro_deband8_avx2(const uint8_t *src, int64_t src_len, const int32_t *dx, int64_t dx_len, const int32_t *dy, int64_t dy_len, const int32_t *set, int64_t set_len, uint8_t *out, int64_t out_len, int32_t *c0, int64_t c0_len, int32_t *c1, int64_t c1_len, int32_t *r0, int64_t r0_len, int32_t *r1, int64_t r1_len, uint16_t *t, int64_t t_len);
void ouro_deband8_any(const uint8_t *src, int64_t src_len, const int32_t *dx, int64_t dx_len, const int32_t *dy, int64_t dy_len, const int32_t *set, int64_t set_len, uint8_t *out, int64_t out_len, int32_t *c0, int64_t c0_len, int32_t *c1, int64_t c1_len, int32_t *r0, int64_t r0_len, int32_t *r1, int64_t r1_len, uint16_t *t, int64_t t_len);
void ouro_deband8(const uint8_t *src, int64_t src_len, const int32_t *dx, int64_t dx_len, const int32_t *dy, int64_t dy_len, const int32_t *set, int64_t set_len, uint8_t *out, int64_t out_len, int32_t *c0, int64_t c0_len, int32_t *c1, int64_t c1_len, int32_t *r0, int64_t r0_len, int32_t *r1, int64_t r1_len, uint16_t *t, int64_t t_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_deband8_avx2(src, src_len, dx, dx_len, dy, dy_len, set, set_len, out, out_len, c0, c0_len, c1, c1_len, r0, r0_len, r1, r1_len, t, t_len);
    else
        ouro_deband8_any(src, src_len, dx, dx_len, dy, dy_len, set, set_len, out, out_len, c0, c0_len, c1, c1_len, r0, r0_len, r1, r1_len, t, t_len);
}

void ouro_median3_avx2(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, uint8_t *out, int64_t out_len, uint8_t *s0, int64_t s0_len, uint8_t *s1, int64_t s1_len, uint8_t *s2, int64_t s2_len);
void ouro_median3_any(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, uint8_t *out, int64_t out_len, uint8_t *s0, int64_t s0_len, uint8_t *s1, int64_t s1_len, uint8_t *s2, int64_t s2_len);
void ouro_median3(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, uint8_t *out, int64_t out_len, uint8_t *s0, int64_t s0_len, uint8_t *s1, int64_t s1_len, uint8_t *s2, int64_t s2_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_median3_avx2(r0, r0_len, r1, r1_len, r2, r2_len, out, out_len, s0, s0_len, s1, s1_len, s2, s2_len);
    else
        ouro_median3_any(r0, r0_len, r1, r1_len, r2, r2_len, out, out_len, s0, s0_len, s1, s1_len, s2, s2_len);
}

void ouro_median5_avx2(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, uint8_t *out, int64_t out_len, uint8_t *s0, int64_t s0_len, uint8_t *s1, int64_t s1_len, uint8_t *s2, int64_t s2_len, uint8_t *s3, int64_t s3_len, uint8_t *s4, int64_t s4_len);
void ouro_median5_any(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, uint8_t *out, int64_t out_len, uint8_t *s0, int64_t s0_len, uint8_t *s1, int64_t s1_len, uint8_t *s2, int64_t s2_len, uint8_t *s3, int64_t s3_len, uint8_t *s4, int64_t s4_len);
void ouro_median5(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, uint8_t *out, int64_t out_len, uint8_t *s0, int64_t s0_len, uint8_t *s1, int64_t s1_len, uint8_t *s2, int64_t s2_len, uint8_t *s3, int64_t s3_len, uint8_t *s4, int64_t s4_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_median5_avx2(r0, r0_len, r1, r1_len, r2, r2_len, r3, r3_len, r4, r4_len, out, out_len, s0, s0_len, s1, s1_len, s2, s2_len, s3, s3_len, s4, s4_len);
    else
        ouro_median5_any(r0, r0_len, r1, r1_len, r2, r2_len, r3, r3_len, r4, r4_len, out, out_len, s0, s0_len, s1, s1_len, s2, s2_len, s3, s3_len, s4, s4_len);
}

void ouro_median7_avx2(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, const uint8_t *r5, int64_t r5_len, const uint8_t *r6, int64_t r6_len, uint8_t *out, int64_t out_len, uint8_t *s0, int64_t s0_len, uint8_t *s1, int64_t s1_len, uint8_t *s2, int64_t s2_len, uint8_t *s3, int64_t s3_len, uint8_t *s4, int64_t s4_len, uint8_t *s5, int64_t s5_len, uint8_t *s6, int64_t s6_len);
void ouro_median7_any(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, const uint8_t *r5, int64_t r5_len, const uint8_t *r6, int64_t r6_len, uint8_t *out, int64_t out_len, uint8_t *s0, int64_t s0_len, uint8_t *s1, int64_t s1_len, uint8_t *s2, int64_t s2_len, uint8_t *s3, int64_t s3_len, uint8_t *s4, int64_t s4_len, uint8_t *s5, int64_t s5_len, uint8_t *s6, int64_t s6_len);
void ouro_median7(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint8_t *r4, int64_t r4_len, const uint8_t *r5, int64_t r5_len, const uint8_t *r6, int64_t r6_len, uint8_t *out, int64_t out_len, uint8_t *s0, int64_t s0_len, uint8_t *s1, int64_t s1_len, uint8_t *s2, int64_t s2_len, uint8_t *s3, int64_t s3_len, uint8_t *s4, int64_t s4_len, uint8_t *s5, int64_t s5_len, uint8_t *s6, int64_t s6_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_median7_avx2(r0, r0_len, r1, r1_len, r2, r2_len, r3, r3_len, r4, r4_len, r5, r5_len, r6, r6_len, out, out_len, s0, s0_len, s1, s1_len, s2, s2_len, s3, s3_len, s4, s4_len, s5, s5_len, s6, s6_len);
    else
        ouro_median7_any(r0, r0_len, r1, r1_len, r2, r2_len, r3, r3_len, r4, r4_len, r5, r5_len, r6, r6_len, out, out_len, s0, s0_len, s1, s1_len, s2, s2_len, s3, s3_len, s4, s4_len, s5, s5_len, s6, s6_len);
}

void ouro_colorbalance_avx2(const uint8_t *p, int64_t p_len, const uint8_t *q, int64_t q_len, const uint8_t *r, int64_t r_len, const uint32_t *set, int64_t set_len, uint8_t *x, int64_t x_len, uint8_t *y, int64_t y_len, uint8_t *z, int64_t z_len);
void ouro_colorbalance_any(const uint8_t *p, int64_t p_len, const uint8_t *q, int64_t q_len, const uint8_t *r, int64_t r_len, const uint32_t *set, int64_t set_len, uint8_t *x, int64_t x_len, uint8_t *y, int64_t y_len, uint8_t *z, int64_t z_len);
void ouro_colorbalance(const uint8_t *p, int64_t p_len, const uint8_t *q, int64_t q_len, const uint8_t *r, int64_t r_len, const uint32_t *set, int64_t set_len, uint8_t *x, int64_t x_len, uint8_t *y, int64_t y_len, uint8_t *z, int64_t z_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_colorbalance_avx2(p, p_len, q, q_len, r, r_len, set, set_len, x, x_len, y, y_len, z, z_len);
    else
        ouro_colorbalance_any(p, p_len, q, q_len, r, r_len, set, set_len, x, x_len, y, y_len, z, z_len);
}

void ouro_split3_avx2(const uint8_t *p, int64_t p_len, uint8_t *a, int64_t a_len, uint8_t *b, int64_t b_len, uint8_t *c, int64_t c_len);
void ouro_split3_any(const uint8_t *p, int64_t p_len, uint8_t *a, int64_t a_len, uint8_t *b, int64_t b_len, uint8_t *c, int64_t c_len);
void ouro_split3(const uint8_t *p, int64_t p_len, uint8_t *a, int64_t a_len, uint8_t *b, int64_t b_len, uint8_t *c, int64_t c_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_split3_avx2(p, p_len, a, a_len, b, b_len, c, c_len);
    else
        ouro_split3_any(p, p_len, a, a_len, b, b_len, c, c_len);
}

void ouro_join3_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, uint8_t *out, int64_t out_len);
void ouro_join3_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, uint8_t *out, int64_t out_len);
void ouro_join3(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, uint8_t *out, int64_t out_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_join3_avx2(a, a_len, b, b_len, c, c_len, out, out_len);
    else
        ouro_join3_any(a, a_len, b, b_len, c, c_len, out, out_len);
}

void ouro_split4_avx2(const uint8_t *p, int64_t p_len, uint8_t *a, int64_t a_len, uint8_t *b, int64_t b_len, uint8_t *c, int64_t c_len, uint8_t *d, int64_t d_len);
void ouro_split4_any(const uint8_t *p, int64_t p_len, uint8_t *a, int64_t a_len, uint8_t *b, int64_t b_len, uint8_t *c, int64_t c_len, uint8_t *d, int64_t d_len);
void ouro_split4(const uint8_t *p, int64_t p_len, uint8_t *a, int64_t a_len, uint8_t *b, int64_t b_len, uint8_t *c, int64_t c_len, uint8_t *d, int64_t d_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_split4_avx2(p, p_len, a, a_len, b, b_len, c, c_len, d, d_len);
    else
        ouro_split4_any(p, p_len, a, a_len, b, b_len, c, c_len, d, d_len);
}

void ouro_join4_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const uint8_t *d, int64_t d_len, uint8_t *out, int64_t out_len);
void ouro_join4_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const uint8_t *d, int64_t d_len, uint8_t *out, int64_t out_len);
void ouro_join4(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const uint8_t *d, int64_t d_len, uint8_t *out, int64_t out_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_join4_avx2(a, a_len, b, b_len, c, c_len, d, d_len, out, out_len);
    else
        ouro_join4_any(a, a_len, b, b_len, c, c_len, d, d_len, out, out_len);
}

void ouro_hqdn4_avx2(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint16_t *f0, int64_t f0_len, const uint16_t *f1, int64_t f1_len, const uint16_t *f2, int64_t f2_len, const uint16_t *f3, int64_t f3_len, const uint16_t *la, int64_t la_len, const int16_t *c, int64_t c_len, const int16_t *t, int64_t t_len, const uint16_t *st, int64_t st_len, uint8_t *o0, int64_t o0_len, uint8_t *o1, int64_t o1_len, uint8_t *o2, int64_t o2_len, uint8_t *o3, int64_t o3_len, uint16_t *g0, int64_t g0_len, uint16_t *g1, int64_t g1_len, uint16_t *g2, int64_t g2_len, uint16_t *g3, int64_t g3_len, uint16_t *lb, int64_t lb_len, uint16_t *en, int64_t en_len);
void ouro_hqdn4_any(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint16_t *f0, int64_t f0_len, const uint16_t *f1, int64_t f1_len, const uint16_t *f2, int64_t f2_len, const uint16_t *f3, int64_t f3_len, const uint16_t *la, int64_t la_len, const int16_t *c, int64_t c_len, const int16_t *t, int64_t t_len, const uint16_t *st, int64_t st_len, uint8_t *o0, int64_t o0_len, uint8_t *o1, int64_t o1_len, uint8_t *o2, int64_t o2_len, uint8_t *o3, int64_t o3_len, uint16_t *g0, int64_t g0_len, uint16_t *g1, int64_t g1_len, uint16_t *g2, int64_t g2_len, uint16_t *g3, int64_t g3_len, uint16_t *lb, int64_t lb_len, uint16_t *en, int64_t en_len);
void ouro_hqdn4(const uint8_t *r0, int64_t r0_len, const uint8_t *r1, int64_t r1_len, const uint8_t *r2, int64_t r2_len, const uint8_t *r3, int64_t r3_len, const uint16_t *f0, int64_t f0_len, const uint16_t *f1, int64_t f1_len, const uint16_t *f2, int64_t f2_len, const uint16_t *f3, int64_t f3_len, const uint16_t *la, int64_t la_len, const int16_t *c, int64_t c_len, const int16_t *t, int64_t t_len, const uint16_t *st, int64_t st_len, uint8_t *o0, int64_t o0_len, uint8_t *o1, int64_t o1_len, uint8_t *o2, int64_t o2_len, uint8_t *o3, int64_t o3_len, uint16_t *g0, int64_t g0_len, uint16_t *g1, int64_t g1_len, uint16_t *g2, int64_t g2_len, uint16_t *g3, int64_t g3_len, uint16_t *lb, int64_t lb_len, uint16_t *en, int64_t en_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_hqdn4_avx2(r0, r0_len, r1, r1_len, r2, r2_len, r3, r3_len, f0, f0_len, f1, f1_len, f2, f2_len, f3, f3_len, la, la_len, c, c_len, t, t_len, st, st_len, o0, o0_len, o1, o1_len, o2, o2_len, o3, o3_len, g0, g0_len, g1, g1_len, g2, g2_len, g3, g3_len, lb, lb_len, en, en_len);
    else
        ouro_hqdn4_any(r0, r0_len, r1, r1_len, r2, r2_len, r3, r3_len, f0, f0_len, f1, f1_len, f2, f2_len, f3, f3_len, la, la_len, c, c_len, t, t_len, st, st_len, o0, o0_len, o1, o1_len, o2, o2_len, o3, o3_len, g0, g0_len, g1, g1_len, g2, g2_len, g3, g3_len, lb, lb_len, en, en_len);
}

void ouro_blend10_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const int32_t *set, int64_t set_len, uint8_t *out, int64_t out_len);
void ouro_blend10_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const int32_t *set, int64_t set_len, uint8_t *out, int64_t out_len);
void ouro_blend10(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const int32_t *set, int64_t set_len, uint8_t *out, int64_t out_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_blend10_avx2(a, a_len, b, b_len, set, set_len, out, out_len);
    else
        ouro_blend10_any(a, a_len, b, b_len, set, set_len, out, out_len);
}

void ouro_count4_avx2(const uint8_t *a, int64_t a_len, uint32_t *h, int64_t h_len, uint32_t *t, int64_t t_len);
void ouro_count4_any(const uint8_t *a, int64_t a_len, uint32_t *h, int64_t h_len, uint32_t *t, int64_t t_len);
void ouro_count4(const uint8_t *a, int64_t a_len, uint32_t *h, int64_t h_len, uint32_t *t, int64_t t_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_count4_avx2(a, a_len, h, h_len, t, t_len);
    else
        ouro_count4_any(a, a_len, h, h_len, t, t_len);
}

void ouro_luma_avx2(const uint8_t *r, int64_t r_len, const uint8_t *g, int64_t g_len, const uint8_t *b, int64_t b_len, uint8_t *l, int64_t l_len);
void ouro_luma_any(const uint8_t *r, int64_t r_len, const uint8_t *g, int64_t g_len, const uint8_t *b, int64_t b_len, uint8_t *l, int64_t l_len);
void ouro_luma(const uint8_t *r, int64_t r_len, const uint8_t *g, int64_t g_len, const uint8_t *b, int64_t b_len, uint8_t *l, int64_t l_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_luma_avx2(r, r_len, g, g_len, b, b_len, l, l_len);
    else
        ouro_luma_any(r, r_len, g, g_len, b, b_len, l, l_len);
}

void ouro_histeq_avx2(const uint8_t *r, int64_t r_len, const uint8_t *g, int64_t g_len, const uint8_t *b, int64_t b_len, const uint8_t *l, int64_t l_len, const uint16_t *lut, int64_t lut_len, uint8_t *x, int64_t x_len, uint8_t *y, int64_t y_len, uint8_t *z, int64_t z_len, uint16_t *k, int64_t k_len);
void ouro_histeq_any(const uint8_t *r, int64_t r_len, const uint8_t *g, int64_t g_len, const uint8_t *b, int64_t b_len, const uint8_t *l, int64_t l_len, const uint16_t *lut, int64_t lut_len, uint8_t *x, int64_t x_len, uint8_t *y, int64_t y_len, uint8_t *z, int64_t z_len, uint16_t *k, int64_t k_len);
void ouro_histeq(const uint8_t *r, int64_t r_len, const uint8_t *g, int64_t g_len, const uint8_t *b, int64_t b_len, const uint8_t *l, int64_t l_len, const uint16_t *lut, int64_t lut_len, uint8_t *x, int64_t x_len, uint8_t *y, int64_t y_len, uint8_t *z, int64_t z_len, uint16_t *k, int64_t k_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_histeq_avx2(r, r_len, g, g_len, b, b_len, l, l_len, lut, lut_len, x, x_len, y, y_len, z, z_len, k, k_len);
    else
        ouro_histeq_any(r, r_len, g, g_len, b, b_len, l, l_len, lut, lut_len, x, x_len, y, y_len, z, z_len, k, k_len);
}

void ouro_cas_avx2(const uint8_t *u, int64_t u_len, const uint8_t *v, int64_t v_len, const uint8_t *w, int64_t w_len, const uint32_t *set, int64_t set_len, uint8_t *out, int64_t out_len);
void ouro_cas_any(const uint8_t *u, int64_t u_len, const uint8_t *v, int64_t v_len, const uint8_t *w, int64_t w_len, const uint32_t *set, int64_t set_len, uint8_t *out, int64_t out_len);
void ouro_cas(const uint8_t *u, int64_t u_len, const uint8_t *v, int64_t v_len, const uint8_t *w, int64_t w_len, const uint32_t *set, int64_t set_len, uint8_t *out, int64_t out_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_cas_avx2(u, u_len, v, v_len, w, w_len, set, set_len, out, out_len);
    else
        ouro_cas_any(u, u_len, v, v_len, w, w_len, set, set_len, out, out_len);
}

void ouro_cas16_avx2(const uint16_t *u, int64_t u_len, const uint16_t *v, int64_t v_len, const uint16_t *w, int64_t w_len, const uint32_t *set, int64_t set_len, const int32_t *lim, int64_t lim_len, uint16_t *out, int64_t out_len);
void ouro_cas16_any(const uint16_t *u, int64_t u_len, const uint16_t *v, int64_t v_len, const uint16_t *w, int64_t w_len, const uint32_t *set, int64_t set_len, const int32_t *lim, int64_t lim_len, uint16_t *out, int64_t out_len);
void ouro_cas16(const uint16_t *u, int64_t u_len, const uint16_t *v, int64_t v_len, const uint16_t *w, int64_t w_len, const uint32_t *set, int64_t set_len, const int32_t *lim, int64_t lim_len, uint16_t *out, int64_t out_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_cas16_avx2(u, u_len, v, v_len, w, w_len, set, set_len, lim, lim_len, out, out_len);
    else
        ouro_cas16_any(u, u_len, v, v_len, w, w_len, set, set_len, lim, lim_len, out, out_len);
}

void ouro_vibrance_avx2(const uint8_t *p, int64_t p_len, const uint8_t *q, int64_t q_len, const uint8_t *r, int64_t r_len, const uint32_t *set, int64_t set_len, uint8_t *x, int64_t x_len, uint8_t *y, int64_t y_len, uint8_t *z, int64_t z_len);
void ouro_vibrance_any(const uint8_t *p, int64_t p_len, const uint8_t *q, int64_t q_len, const uint8_t *r, int64_t r_len, const uint32_t *set, int64_t set_len, uint8_t *x, int64_t x_len, uint8_t *y, int64_t y_len, uint8_t *z, int64_t z_len);
void ouro_vibrance(const uint8_t *p, int64_t p_len, const uint8_t *q, int64_t q_len, const uint8_t *r, int64_t r_len, const uint32_t *set, int64_t set_len, uint8_t *x, int64_t x_len, uint8_t *y, int64_t y_len, uint8_t *z, int64_t z_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_vibrance_avx2(p, p_len, q, q_len, r, r_len, set, set_len, x, x_len, y, y_len, z, z_len);
    else
        ouro_vibrance_any(p, p_len, q, q_len, r, r_len, set, set_len, x, x_len, y, y_len, z, z_len);
}

void ouro_lutcube_avx2(const uint8_t *r, int64_t r_len, const uint8_t *g, int64_t g_len, const uint8_t *b, int64_t b_len, const int64_t *key, int64_t key_len, const uint32_t *base, int64_t base_len, const uint32_t *lut, int64_t lut_len, uint32_t *f, int64_t f_len, uint8_t *o, int64_t o_len);
void ouro_lutcube_any(const uint8_t *r, int64_t r_len, const uint8_t *g, int64_t g_len, const uint8_t *b, int64_t b_len, const int64_t *key, int64_t key_len, const uint32_t *base, int64_t base_len, const uint32_t *lut, int64_t lut_len, uint32_t *f, int64_t f_len, uint8_t *o, int64_t o_len);
void ouro_lutcube(const uint8_t *r, int64_t r_len, const uint8_t *g, int64_t g_len, const uint8_t *b, int64_t b_len, const int64_t *key, int64_t key_len, const uint32_t *base, int64_t base_len, const uint32_t *lut, int64_t lut_len, uint32_t *f, int64_t f_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_lutcube_avx2(r, r_len, g, g_len, b, b_len, key, key_len, base, base_len, lut, lut_len, f, f_len, o, o_len);
    else
        ouro_lutcube_any(r, r_len, g, g_len, b, b_len, key, key_len, base, base_len, lut, lut_len, f, f_len, o, o_len);
}

void ouro_nlbox3_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const int32_t *set, int64_t set_len, const uint32_t *lut, int64_t lut_len, uint32_t *tot, int64_t tot_len, uint32_t *sum, int64_t sum_len, uint16_t *ring, int64_t ring_len, uint16_t *c, int64_t c_len, uint16_t *t, int64_t t_len, uint32_t *w, int64_t w_len, uint16_t *d, int64_t d_len);
void ouro_nlbox3_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const int32_t *set, int64_t set_len, const uint32_t *lut, int64_t lut_len, uint32_t *tot, int64_t tot_len, uint32_t *sum, int64_t sum_len, uint16_t *ring, int64_t ring_len, uint16_t *c, int64_t c_len, uint16_t *t, int64_t t_len, uint32_t *w, int64_t w_len, uint16_t *d, int64_t d_len);
void ouro_nlbox3(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const int32_t *set, int64_t set_len, const uint32_t *lut, int64_t lut_len, uint32_t *tot, int64_t tot_len, uint32_t *sum, int64_t sum_len, uint16_t *ring, int64_t ring_len, uint16_t *c, int64_t c_len, uint16_t *t, int64_t t_len, uint32_t *w, int64_t w_len, uint16_t *d, int64_t d_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_nlbox3_avx2(a, a_len, b, b_len, set, set_len, lut, lut_len, tot, tot_len, sum, sum_len, ring, ring_len, c, c_len, t, t_len, w, w_len, d, d_len);
    else
        ouro_nlbox3_any(a, a_len, b, b_len, set, set_len, lut, lut_len, tot, tot_len, sum, sum_len, ring, ring_len, c, c_len, t, t_len, w, w_len, d, d_len);
}

void ouro_nlbox_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const int32_t *set, int64_t set_len, const uint32_t *lut, int64_t lut_len, uint32_t *tot, int64_t tot_len, uint32_t *sum, int64_t sum_len, uint32_t *ring, int64_t ring_len, uint32_t *c, int64_t c_len, uint32_t *add, int64_t add_len, uint32_t *w, int64_t w_len, uint32_t *d, int64_t d_len);
void ouro_nlbox_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const int32_t *set, int64_t set_len, const uint32_t *lut, int64_t lut_len, uint32_t *tot, int64_t tot_len, uint32_t *sum, int64_t sum_len, uint32_t *ring, int64_t ring_len, uint32_t *c, int64_t c_len, uint32_t *add, int64_t add_len, uint32_t *w, int64_t w_len, uint32_t *d, int64_t d_len);
void ouro_nlbox(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const int32_t *set, int64_t set_len, const uint32_t *lut, int64_t lut_len, uint32_t *tot, int64_t tot_len, uint32_t *sum, int64_t sum_len, uint32_t *ring, int64_t ring_len, uint32_t *c, int64_t c_len, uint32_t *add, int64_t add_len, uint32_t *w, int64_t w_len, uint32_t *d, int64_t d_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_nlbox_avx2(a, a_len, b, b_len, set, set_len, lut, lut_len, tot, tot_len, sum, sum_len, ring, ring_len, c, c_len, add, add_len, w, w_len, d, d_len);
    else
        ouro_nlbox_any(a, a_len, b, b_len, set, set_len, lut, lut_len, tot, tot_len, sum, sum_len, ring, ring_len, c, c_len, add, add_len, w, w_len, d, d_len);
}

void ouro_nlmean_avx2(const uint32_t *tot, int64_t tot_len, const uint32_t *sum, int64_t sum_len, const uint8_t *s, int64_t s_len, uint8_t *o, int64_t o_len);
void ouro_nlmean_any(const uint32_t *tot, int64_t tot_len, const uint32_t *sum, int64_t sum_len, const uint8_t *s, int64_t s_len, uint8_t *o, int64_t o_len);
void ouro_nlmean(const uint32_t *tot, int64_t tot_len, const uint32_t *sum, int64_t sum_len, const uint8_t *s, int64_t s_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_nlmean_avx2(tot, tot_len, sum, sum_len, s, s_len, o, o_len);
    else
        ouro_nlmean_any(tot, tot_len, sum, sum_len, s, s_len, o, o_len);
}

void ouro_dct16rows_avx2(const uint32_t *s, int64_t s_len, const int32_t *m, int64_t m_len, uint32_t *h, int64_t h_len);
void ouro_dct16rows_any(const uint32_t *s, int64_t s_len, const int32_t *m, int64_t m_len, uint32_t *h, int64_t h_len);
void ouro_dct16rows(const uint32_t *s, int64_t s_len, const int32_t *m, int64_t m_len, uint32_t *h, int64_t h_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_dct16rows_avx2(s, s_len, m, m_len, h, h_len);
    else
        ouro_dct16rows_any(s, s_len, m, m_len, h, h_len);
}

void ouro_dct16_avx2(const uint32_t *h, int64_t h_len, const int32_t *set, int64_t set_len, uint32_t *o, int64_t o_len, uint32_t *d, int64_t d_len, uint32_t *e, int64_t e_len);
void ouro_dct16_any(const uint32_t *h, int64_t h_len, const int32_t *set, int64_t set_len, uint32_t *o, int64_t o_len, uint32_t *d, int64_t d_len, uint32_t *e, int64_t e_len);
void ouro_dct16(const uint32_t *h, int64_t h_len, const int32_t *set, int64_t set_len, uint32_t *o, int64_t o_len, uint32_t *d, int64_t d_len, uint32_t *e, int64_t e_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_dct16_avx2(h, h_len, set, set_len, o, o_len, d, d_len, e, e_len);
    else
        ouro_dct16_any(h, h_len, set, set_len, o, o_len, d, d_len, e, e_len);
}

void ouro_dct8rows_avx2(const uint32_t *s, int64_t s_len, const int32_t *m, int64_t m_len, uint32_t *h, int64_t h_len);
void ouro_dct8rows_any(const uint32_t *s, int64_t s_len, const int32_t *m, int64_t m_len, uint32_t *h, int64_t h_len);
void ouro_dct8rows(const uint32_t *s, int64_t s_len, const int32_t *m, int64_t m_len, uint32_t *h, int64_t h_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_dct8rows_avx2(s, s_len, m, m_len, h, h_len);
    else
        ouro_dct8rows_any(s, s_len, m, m_len, h, h_len);
}

void ouro_dct8_avx2(const uint32_t *h, int64_t h_len, const int32_t *set, int64_t set_len, uint32_t *o, int64_t o_len, uint32_t *d, int64_t d_len, uint32_t *e, int64_t e_len);
void ouro_dct8_any(const uint32_t *h, int64_t h_len, const int32_t *set, int64_t set_len, uint32_t *o, int64_t o_len, uint32_t *d, int64_t d_len, uint32_t *e, int64_t e_len);
void ouro_dct8(const uint32_t *h, int64_t h_len, const int32_t *set, int64_t set_len, uint32_t *o, int64_t o_len, uint32_t *d, int64_t d_len, uint32_t *e, int64_t e_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_dct8_avx2(h, h_len, set, set_len, o, o_len, d, d_len, e, e_len);
    else
        ouro_dct8_any(h, h_len, set, set_len, o, o_len, d, d_len, e, e_len);
}

void ouro_gfbox_avx2(const uint32_t *s, int64_t s_len, const int32_t *rows, int64_t rows_len, const int32_t *m, int64_t m_len, uint32_t *o, int64_t o_len);
void ouro_gfbox_any(const uint32_t *s, int64_t s_len, const int32_t *rows, int64_t rows_len, const int32_t *m, int64_t m_len, uint32_t *o, int64_t o_len);
void ouro_gfbox(const uint32_t *s, int64_t s_len, const int32_t *rows, int64_t rows_len, const int32_t *m, int64_t m_len, uint32_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_gfbox_avx2(s, s_len, rows, rows_len, m, m_len, o, o_len);
    else
        ouro_gfbox_any(s, s_len, rows, rows_len, m, m_len, o, o_len);
}

void ouro_gfin8_avx2(const uint8_t *s, int64_t s_len, const uint32_t *top, int64_t top_len, uint32_t *i, int64_t i_len, uint32_t *q, int64_t q_len);
void ouro_gfin8_any(const uint8_t *s, int64_t s_len, const uint32_t *top, int64_t top_len, uint32_t *i, int64_t i_len, uint32_t *q, int64_t q_len);
void ouro_gfin8(const uint8_t *s, int64_t s_len, const uint32_t *top, int64_t top_len, uint32_t *i, int64_t i_len, uint32_t *q, int64_t q_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_gfin8_avx2(s, s_len, top, top_len, i, i_len, q, q_len);
    else
        ouro_gfin8_any(s, s_len, top, top_len, i, i_len, q, q_len);
}

void ouro_gfin16_avx2(const uint16_t *s, int64_t s_len, const uint32_t *top, int64_t top_len, uint32_t *i, int64_t i_len, uint32_t *q, int64_t q_len);
void ouro_gfin16_any(const uint16_t *s, int64_t s_len, const uint32_t *top, int64_t top_len, uint32_t *i, int64_t i_len, uint32_t *q, int64_t q_len);
void ouro_gfin16(const uint16_t *s, int64_t s_len, const uint32_t *top, int64_t top_len, uint32_t *i, int64_t i_len, uint32_t *q, int64_t q_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_gfin16_avx2(s, s_len, top, top_len, i, i_len, q, q_len);
    else
        ouro_gfin16_any(s, s_len, top, top_len, i, i_len, q, q_len);
}

void ouro_gfmul_avx2(const uint32_t *v, int64_t v_len, const uint32_t *p, int64_t p_len, uint32_t *o, int64_t o_len);
void ouro_gfmul_any(const uint32_t *v, int64_t v_len, const uint32_t *p, int64_t p_len, uint32_t *o, int64_t o_len);
void ouro_gfmul(const uint32_t *v, int64_t v_len, const uint32_t *p, int64_t p_len, uint32_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_gfmul_avx2(v, v_len, p, p_len, o, o_len);
    else
        ouro_gfmul_any(v, v_len, p, p_len, o, o_len);
}

void ouro_gfab_avx2(const uint32_t *m, int64_t m_len, const uint32_t *ii, int64_t ii_len, const uint32_t *p, int64_t p_len, const uint32_t *ip, int64_t ip_len, const uint32_t *lim, int64_t lim_len, uint32_t *a, int64_t a_len, uint32_t *b, int64_t b_len);
void ouro_gfab_any(const uint32_t *m, int64_t m_len, const uint32_t *ii, int64_t ii_len, const uint32_t *p, int64_t p_len, const uint32_t *ip, int64_t ip_len, const uint32_t *lim, int64_t lim_len, uint32_t *a, int64_t a_len, uint32_t *b, int64_t b_len);
void ouro_gfab(const uint32_t *m, int64_t m_len, const uint32_t *ii, int64_t ii_len, const uint32_t *p, int64_t p_len, const uint32_t *ip, int64_t ip_len, const uint32_t *lim, int64_t lim_len, uint32_t *a, int64_t a_len, uint32_t *b, int64_t b_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_gfab_avx2(m, m_len, ii, ii_len, p, p_len, ip, ip_len, lim, lim_len, a, a_len, b, b_len);
    else
        ouro_gfab_any(m, m_len, ii, ii_len, p, p_len, ip, ip_len, lim, lim_len, a, a_len, b, b_len);
}

void ouro_gfout8_avx2(const uint32_t *a, int64_t a_len, const uint32_t *b, int64_t b_len, const uint8_t *s, int64_t s_len, const uint32_t *top, int64_t top_len, uint8_t *o, int64_t o_len);
void ouro_gfout8_any(const uint32_t *a, int64_t a_len, const uint32_t *b, int64_t b_len, const uint8_t *s, int64_t s_len, const uint32_t *top, int64_t top_len, uint8_t *o, int64_t o_len);
void ouro_gfout8(const uint32_t *a, int64_t a_len, const uint32_t *b, int64_t b_len, const uint8_t *s, int64_t s_len, const uint32_t *top, int64_t top_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_gfout8_avx2(a, a_len, b, b_len, s, s_len, top, top_len, o, o_len);
    else
        ouro_gfout8_any(a, a_len, b, b_len, s, s_len, top, top_len, o, o_len);
}

void ouro_gfout16_avx2(const uint32_t *a, int64_t a_len, const uint32_t *b, int64_t b_len, const uint16_t *s, int64_t s_len, const uint32_t *top, int64_t top_len, uint16_t *o, int64_t o_len);
void ouro_gfout16_any(const uint32_t *a, int64_t a_len, const uint32_t *b, int64_t b_len, const uint16_t *s, int64_t s_len, const uint32_t *top, int64_t top_len, uint16_t *o, int64_t o_len);
void ouro_gfout16(const uint32_t *a, int64_t a_len, const uint32_t *b, int64_t b_len, const uint16_t *s, int64_t s_len, const uint32_t *top, int64_t top_len, uint16_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_gfout16_avx2(a, a_len, b, b_len, s, s_len, top, top_len, o, o_len);
    else
        ouro_gfout16_any(a, a_len, b, b_len, s, s_len, top, top_len, o, o_len);
}

void ouro_vgsum9_avx2(uint32_t *o, int64_t o_len, const uint32_t *s, int64_t s_len, const int32_t *rows, int64_t rows_len, const uint32_t *c, int64_t c_len);
void ouro_vgsum9_any(uint32_t *o, int64_t o_len, const uint32_t *s, int64_t s_len, const int32_t *rows, int64_t rows_len, const uint32_t *c, int64_t c_len);
void ouro_vgsum9(uint32_t *o, int64_t o_len, const uint32_t *s, int64_t s_len, const int32_t *rows, int64_t rows_len, const uint32_t *c, int64_t c_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_vgsum9_avx2(o, o_len, s, s_len, rows, rows_len, c, c_len);
    else
        ouro_vgsum9_any(o, o_len, s, s_len, rows, rows_len, c, c_len);
}

void ouro_vgsum7_avx2(uint32_t *o, int64_t o_len, const uint32_t *s, int64_t s_len, const int32_t *rows, int64_t rows_len, const uint32_t *c, int64_t c_len);
void ouro_vgsum7_any(uint32_t *o, int64_t o_len, const uint32_t *s, int64_t s_len, const int32_t *rows, int64_t rows_len, const uint32_t *c, int64_t c_len);
void ouro_vgsum7(uint32_t *o, int64_t o_len, const uint32_t *s, int64_t s_len, const int32_t *rows, int64_t rows_len, const uint32_t *c, int64_t c_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_vgsum7_avx2(o, o_len, s, s_len, rows, rows_len, c, c_len);
    else
        ouro_vgsum7_any(o, o_len, s, s_len, rows, rows_len, c, c_len);
}

void ouro_vgsplit_avx2(uint32_t *e, int64_t e_len, uint32_t *d, int64_t d_len, const uint32_t *s, int64_t s_len);
void ouro_vgsplit_any(uint32_t *e, int64_t e_len, uint32_t *d, int64_t d_len, const uint32_t *s, int64_t s_len);
void ouro_vgsplit(uint32_t *e, int64_t e_len, uint32_t *d, int64_t d_len, const uint32_t *s, int64_t s_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_vgsplit_avx2(e, e_len, d, d_len, s, s_len);
    else
        ouro_vgsplit_any(e, e_len, d, d_len, s, s_len);
}

void ouro_vgzip_avx2(const uint32_t *e, int64_t e_len, const uint32_t *d, int64_t d_len, uint32_t *o, int64_t o_len);
void ouro_vgzip_any(const uint32_t *e, int64_t e_len, const uint32_t *d, int64_t d_len, uint32_t *o, int64_t o_len);
void ouro_vgzip(const uint32_t *e, int64_t e_len, const uint32_t *d, int64_t d_len, uint32_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_vgzip_avx2(e, e_len, d, d_len, o, o_len);
    else
        ouro_vgzip_any(e, e_len, d, d_len, o, o_len);
}

void ouro_vgsoft_avx2(uint32_t *b, int64_t b_len, const uint32_t *set, int64_t set_len);
void ouro_vgsoft_any(uint32_t *b, int64_t b_len, const uint32_t *set, int64_t set_len);
void ouro_vgsoft(uint32_t *b, int64_t b_len, const uint32_t *set, int64_t set_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_vgsoft_avx2(b, b_len, set, set_len);
    else
        ouro_vgsoft_any(b, b_len, set, set_len);
}

void ouro_vghard_avx2(uint32_t *b, int64_t b_len, const uint32_t *set, int64_t set_len);
void ouro_vghard_any(uint32_t *b, int64_t b_len, const uint32_t *set, int64_t set_len);
void ouro_vghard(uint32_t *b, int64_t b_len, const uint32_t *set, int64_t set_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_vghard_avx2(b, b_len, set, set_len);
    else
        ouro_vghard_any(b, b_len, set, set_len);
}

void ouro_vgqian_avx2(uint32_t *b, int64_t b_len, const uint32_t *set, int64_t set_len);
void ouro_vgqian_any(uint32_t *b, int64_t b_len, const uint32_t *set, int64_t set_len);
void ouro_vgqian(uint32_t *b, int64_t b_len, const uint32_t *set, int64_t set_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_vgqian_avx2(b, b_len, set, set_len);
    else
        ouro_vgqian_any(b, b_len, set, set_len);
}

void ouro_vgin8_avx2(const uint8_t *s, int64_t s_len, uint32_t *o, int64_t o_len);
void ouro_vgin8_any(const uint8_t *s, int64_t s_len, uint32_t *o, int64_t o_len);
void ouro_vgin8(const uint8_t *s, int64_t s_len, uint32_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_vgin8_avx2(s, s_len, o, o_len);
    else
        ouro_vgin8_any(s, s_len, o, o_len);
}

void ouro_vgin16_avx2(const uint16_t *s, int64_t s_len, uint32_t *o, int64_t o_len);
void ouro_vgin16_any(const uint16_t *s, int64_t s_len, uint32_t *o, int64_t o_len);
void ouro_vgin16(const uint16_t *s, int64_t s_len, uint32_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_vgin16_avx2(s, s_len, o, o_len);
    else
        ouro_vgin16_any(s, s_len, o, o_len);
}

void ouro_vgout8_avx2(const uint32_t *s, int64_t s_len, uint8_t *o, int64_t o_len);
void ouro_vgout8_any(const uint32_t *s, int64_t s_len, uint8_t *o, int64_t o_len);
void ouro_vgout8(const uint32_t *s, int64_t s_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_vgout8_avx2(s, s_len, o, o_len);
    else
        ouro_vgout8_any(s, s_len, o, o_len);
}

void ouro_vgout16_avx2(const uint32_t *s, int64_t s_len, const uint32_t *top, int64_t top_len, uint16_t *o, int64_t o_len);
void ouro_vgout16_any(const uint32_t *s, int64_t s_len, const uint32_t *top, int64_t top_len, uint16_t *o, int64_t o_len);
void ouro_vgout16(const uint32_t *s, int64_t s_len, const uint32_t *top, int64_t top_len, uint16_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_vgout16_avx2(s, s_len, top, top_len, o, o_len);
    else
        ouro_vgout16_any(s, s_len, top, top_len, o, o_len);
}

void ouro_mono_avx2(uint8_t *y, int64_t y_len, const uint32_t *f, int64_t f_len, const uint32_t *set, int64_t set_len);
void ouro_mono_any(uint8_t *y, int64_t y_len, const uint32_t *f, int64_t f_len, const uint32_t *set, int64_t set_len);
void ouro_mono(uint8_t *y, int64_t y_len, const uint32_t *f, int64_t f_len, const uint32_t *set, int64_t set_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_mono_avx2(y, y_len, f, f_len, set, set_len);
    else
        ouro_mono_any(y, y_len, f, f_len, set, set_len);
}

void ouro_miluma_avx2(uint32_t *v, int64_t v_len, uint16_t *w, int64_t w_len, uint8_t *c, int64_t c_len, const uint8_t *b, int64_t b_len, const uint8_t *s, int64_t s_len, const uint8_t *t, int64_t t_len, uint8_t *o, int64_t o_len, const int32_t *set, int64_t set_len);
void ouro_miluma_any(uint32_t *v, int64_t v_len, uint16_t *w, int64_t w_len, uint8_t *c, int64_t c_len, const uint8_t *b, int64_t b_len, const uint8_t *s, int64_t s_len, const uint8_t *t, int64_t t_len, uint8_t *o, int64_t o_len, const int32_t *set, int64_t set_len);
void ouro_miluma(uint32_t *v, int64_t v_len, uint16_t *w, int64_t w_len, uint8_t *c, int64_t c_len, const uint8_t *b, int64_t b_len, const uint8_t *s, int64_t s_len, const uint8_t *t, int64_t t_len, uint8_t *o, int64_t o_len, const int32_t *set, int64_t set_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_miluma_avx2(v, v_len, w, w_len, c, c_len, b, b_len, s, s_len, t, t_len, o, o_len, set, set_len);
    else
        ouro_miluma_any(v, v_len, w, w_len, c, c_len, b, b_len, s, s_len, t, t_len, o, o_len, set, set_len);
}

void ouro_michroma_avx2(uint32_t *v, int64_t v_len, const uint8_t *o, int64_t o_len, const uint8_t *s, int64_t s_len, const uint8_t *t, int64_t t_len, const int32_t *set, int64_t set_len, uint8_t *k, int64_t k_len);
void ouro_michroma_any(uint32_t *v, int64_t v_len, const uint8_t *o, int64_t o_len, const uint8_t *s, int64_t s_len, const uint8_t *t, int64_t t_len, const int32_t *set, int64_t set_len, uint8_t *k, int64_t k_len);
void ouro_michroma(uint32_t *v, int64_t v_len, const uint8_t *o, int64_t o_len, const uint8_t *s, int64_t s_len, const uint8_t *t, int64_t t_len, const int32_t *set, int64_t set_len, uint8_t *k, int64_t k_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_michroma_avx2(v, v_len, o, o_len, s, s_len, t, t_len, set, set_len, k, k_len);
    else
        ouro_michroma_any(v, v_len, o, o_len, s, s_len, t, t_len, set, set_len, k, k_len);
}

void ouro_miend_avx2(const uint32_t *v, int64_t v_len, const uint16_t *w, int64_t w_len, const uint8_t *s, int64_t s_len, const uint8_t *t, int64_t t_len, const int32_t *set, int64_t set_len, uint8_t *o, int64_t o_len);
void ouro_miend_any(const uint32_t *v, int64_t v_len, const uint16_t *w, int64_t w_len, const uint8_t *s, int64_t s_len, const uint8_t *t, int64_t t_len, const int32_t *set, int64_t set_len, uint8_t *o, int64_t o_len);
void ouro_miend(const uint32_t *v, int64_t v_len, const uint16_t *w, int64_t w_len, const uint8_t *s, int64_t s_len, const uint8_t *t, int64_t t_len, const int32_t *set, int64_t set_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_miend_avx2(v, v_len, w, w_len, s, s_len, t, t_len, set, set_len, o, o_len);
    else
        ouro_miend_any(v, v_len, w, w_len, s, s_len, t, t_len, set, set_len, o, o_len);
}

void ouro_mipick_avx2(uint16_t *o, int64_t o_len, const uint16_t *s, int64_t s_len);
void ouro_mipick_any(uint16_t *o, int64_t o_len, const uint16_t *s, int64_t s_len);
void ouro_mipick(uint16_t *o, int64_t o_len, const uint16_t *s, int64_t s_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_mipick_avx2(o, o_len, s, s_len);
    else
        ouro_mipick_any(o, o_len, s, s_len);
}

void ouro_mesad_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const int32_t *set, int64_t set_len, int32_t *o, int64_t o_len);
void ouro_mesad_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const int32_t *set, int64_t set_len, int32_t *o, int64_t o_len);
void ouro_mesad(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const int32_t *set, int64_t set_len, int32_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_mesad_avx2(a, a_len, b, b_len, set, set_len, o, o_len);
    else
        ouro_mesad_any(a, a_len, b, b_len, set, set_len, o, o_len);
}

void ouro_xbyuv_avx2(const uint32_t *p, int64_t p_len, const uint32_t *pu, int64_t pu_len, const uint8_t *ou, int64_t ou_len, const int32_t *set, int64_t set_len, uint8_t *o, int64_t o_len);
void ouro_xbyuv_any(const uint32_t *p, int64_t p_len, const uint32_t *pu, int64_t pu_len, const uint8_t *ou, int64_t ou_len, const int32_t *set, int64_t set_len, uint8_t *o, int64_t o_len);
void ouro_xbyuv(const uint32_t *p, int64_t p_len, const uint32_t *pu, int64_t pu_len, const uint8_t *ou, int64_t ou_len, const int32_t *set, int64_t set_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xbyuv_avx2(p, p_len, pu, pu_len, ou, ou_len, set, set_len, o, o_len);
    else
        ouro_xbyuv_any(p, p_len, pu, pu_len, ou, ou_len, set, set_len, o, o_len);
}

void ouro_xbdiff_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint32_t *p, int64_t p_len, const uint32_t *q, int64_t q_len, const int32_t *set, int64_t set_len, uint16_t *o, int64_t o_len);
void ouro_xbdiff_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint32_t *p, int64_t p_len, const uint32_t *q, int64_t q_len, const int32_t *set, int64_t set_len, uint16_t *o, int64_t o_len);
void ouro_xbdiff(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint32_t *p, int64_t p_len, const uint32_t *q, int64_t q_len, const int32_t *set, int64_t set_len, uint16_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xbdiff_avx2(a, a_len, b, b_len, p, p_len, q, q_len, set, set_len, o, o_len);
    else
        ouro_xbdiff_any(a, a_len, b, b_len, p, p_len, q, q_len, set, set_len, o, o_len);
}

void ouro_xbcell_avx2(const uint16_t *a, int64_t a_len, const uint16_t *au, int64_t au_len, const uint16_t *ad, int64_t ad_len, const uint16_t *d, int64_t d_len, const uint16_t *du, int64_t du_len, const uint16_t *dd, int64_t dd_len, int16_t *o, int64_t o_len, int16_t *m, int64_t m_len);
void ouro_xbcell_any(const uint16_t *a, int64_t a_len, const uint16_t *au, int64_t au_len, const uint16_t *ad, int64_t ad_len, const uint16_t *d, int64_t d_len, const uint16_t *du, int64_t du_len, const uint16_t *dd, int64_t dd_len, int16_t *o, int64_t o_len, int16_t *m, int64_t m_len);
void ouro_xbcell(const uint16_t *a, int64_t a_len, const uint16_t *au, int64_t au_len, const uint16_t *ad, int64_t ad_len, const uint16_t *d, int64_t d_len, const uint16_t *du, int64_t du_len, const uint16_t *dd, int64_t dd_len, int16_t *o, int64_t o_len, int16_t *m, int64_t m_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xbcell_avx2(a, a_len, au, au_len, ad, ad_len, d, d_len, du, du_len, dd, dd_len, o, o_len, m, m_len);
    else
        ouro_xbcell_any(a, a_len, au, au_len, ad, ad_len, d, d_len, du, du_len, dd, dd_len, o, o_len, m, m_len);
}

void ouro_xbrule_avx2(const int16_t *t, int64_t t_len, const uint16_t *f, int64_t f_len, const uint16_t *h, int64_t h_len, const uint16_t *fb, int64_t fb_len, const uint16_t *hd, int64_t hd_len, const uint16_t *ei, int64_t ei_len, const uint16_t *fi, int64_t fi_len, const uint16_t *hi, int64_t hi_len, const uint16_t *eg, int64_t eg_len, const uint16_t *ec, int64_t ec_len, const uint16_t *dg, int64_t dg_len, const uint16_t *bc, int64_t bc_len, const uint16_t *ke, int64_t ke_len, const uint16_t *ki, int64_t ki_len, uint16_t *o, int64_t o_len, uint16_t *k, int64_t k_len);
void ouro_xbrule_any(const int16_t *t, int64_t t_len, const uint16_t *f, int64_t f_len, const uint16_t *h, int64_t h_len, const uint16_t *fb, int64_t fb_len, const uint16_t *hd, int64_t hd_len, const uint16_t *ei, int64_t ei_len, const uint16_t *fi, int64_t fi_len, const uint16_t *hi, int64_t hi_len, const uint16_t *eg, int64_t eg_len, const uint16_t *ec, int64_t ec_len, const uint16_t *dg, int64_t dg_len, const uint16_t *bc, int64_t bc_len, const uint16_t *ke, int64_t ke_len, const uint16_t *ki, int64_t ki_len, uint16_t *o, int64_t o_len, uint16_t *k, int64_t k_len);
void ouro_xbrule(const int16_t *t, int64_t t_len, const uint16_t *f, int64_t f_len, const uint16_t *h, int64_t h_len, const uint16_t *fb, int64_t fb_len, const uint16_t *hd, int64_t hd_len, const uint16_t *ei, int64_t ei_len, const uint16_t *fi, int64_t fi_len, const uint16_t *hi, int64_t hi_len, const uint16_t *eg, int64_t eg_len, const uint16_t *ec, int64_t ec_len, const uint16_t *dg, int64_t dg_len, const uint16_t *bc, int64_t bc_len, const uint16_t *ke, int64_t ke_len, const uint16_t *ki, int64_t ki_len, uint16_t *o, int64_t o_len, uint16_t *k, int64_t k_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xbrule_avx2(t, t_len, f, f_len, h, h_len, fb, fb_len, hd, hd_len, ei, ei_len, fi, fi_len, hi, hi_len, eg, eg_len, ec, ec_len, dg, dg_len, bc, bc_len, ke, ke_len, ki, ki_len, o, o_len, k, k_len);
    else
        ouro_xbrule_any(t, t_len, f, f_len, h, h_len, fb, fb_len, hd, hd_len, ei, ei_len, fi, fi_len, hi, hi_len, eg, eg_len, ec, ec_len, dg, dg_len, bc, bc_len, ke, ke_len, ki, ki_len, o, o_len, k, k_len);
}

void ouro_xbmix2_avx2(uint32_t *e3, int64_t e3_len, uint32_t *e2, int64_t e2_len, uint32_t *e1, int64_t e1_len, const uint16_t *c, int64_t c_len, const uint32_t *f, int64_t f_len, const uint32_t *h, int64_t h_len);
void ouro_xbmix2_any(uint32_t *e3, int64_t e3_len, uint32_t *e2, int64_t e2_len, uint32_t *e1, int64_t e1_len, const uint16_t *c, int64_t c_len, const uint32_t *f, int64_t f_len, const uint32_t *h, int64_t h_len);
void ouro_xbmix2(uint32_t *e3, int64_t e3_len, uint32_t *e2, int64_t e2_len, uint32_t *e1, int64_t e1_len, const uint16_t *c, int64_t c_len, const uint32_t *f, int64_t f_len, const uint32_t *h, int64_t h_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xbmix2_avx2(e3, e3_len, e2, e2_len, e1, e1_len, c, c_len, f, f_len, h, h_len);
    else
        ouro_xbmix2_any(e3, e3_len, e2, e2_len, e1, e1_len, c, c_len, f, f_len, h, h_len);
}

void ouro_xbmix3_avx2(uint32_t *e8, int64_t e8_len, uint32_t *e7, int64_t e7_len, uint32_t *e6, int64_t e6_len, uint32_t *e5, int64_t e5_len, uint32_t *e2, int64_t e2_len, const uint16_t *c, int64_t c_len, const uint32_t *f, int64_t f_len, const uint32_t *h, int64_t h_len);
void ouro_xbmix3_any(uint32_t *e8, int64_t e8_len, uint32_t *e7, int64_t e7_len, uint32_t *e6, int64_t e6_len, uint32_t *e5, int64_t e5_len, uint32_t *e2, int64_t e2_len, const uint16_t *c, int64_t c_len, const uint32_t *f, int64_t f_len, const uint32_t *h, int64_t h_len);
void ouro_xbmix3(uint32_t *e8, int64_t e8_len, uint32_t *e7, int64_t e7_len, uint32_t *e6, int64_t e6_len, uint32_t *e5, int64_t e5_len, uint32_t *e2, int64_t e2_len, const uint16_t *c, int64_t c_len, const uint32_t *f, int64_t f_len, const uint32_t *h, int64_t h_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xbmix3_avx2(e8, e8_len, e7, e7_len, e6, e6_len, e5, e5_len, e2, e2_len, c, c_len, f, f_len, h, h_len);
    else
        ouro_xbmix3_any(e8, e8_len, e7, e7_len, e6, e6_len, e5, e5_len, e2, e2_len, c, c_len, f, f_len, h, h_len);
}

void ouro_xbmix4_avx2(uint32_t *e15, int64_t e15_len, uint32_t *e14, int64_t e14_len, uint32_t *e11, int64_t e11_len, uint32_t *e13, int64_t e13_len, uint32_t *e12, int64_t e12_len, uint32_t *e10, int64_t e10_len, uint32_t *e7, int64_t e7_len, uint32_t *e3, int64_t e3_len, const uint16_t *c, int64_t c_len, const uint32_t *f, int64_t f_len, const uint32_t *h, int64_t h_len);
void ouro_xbmix4_any(uint32_t *e15, int64_t e15_len, uint32_t *e14, int64_t e14_len, uint32_t *e11, int64_t e11_len, uint32_t *e13, int64_t e13_len, uint32_t *e12, int64_t e12_len, uint32_t *e10, int64_t e10_len, uint32_t *e7, int64_t e7_len, uint32_t *e3, int64_t e3_len, const uint16_t *c, int64_t c_len, const uint32_t *f, int64_t f_len, const uint32_t *h, int64_t h_len);
void ouro_xbmix4(uint32_t *e15, int64_t e15_len, uint32_t *e14, int64_t e14_len, uint32_t *e11, int64_t e11_len, uint32_t *e13, int64_t e13_len, uint32_t *e12, int64_t e12_len, uint32_t *e10, int64_t e10_len, uint32_t *e7, int64_t e7_len, uint32_t *e3, int64_t e3_len, const uint16_t *c, int64_t c_len, const uint32_t *f, int64_t f_len, const uint32_t *h, int64_t h_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xbmix4_avx2(e15, e15_len, e14, e14_len, e11, e11_len, e13, e13_len, e12, e12_len, e10, e10_len, e7, e7_len, e3, e3_len, c, c_len, f, f_len, h, h_len);
    else
        ouro_xbmix4_any(e15, e15_len, e14, e14_len, e11, e11_len, e13, e13_len, e12, e12_len, e10, e10_len, e7, e7_len, e3, e3_len, c, c_len, f, f_len, h, h_len);
}

void ouro_xbrule3_avx2(const int16_t *t, int64_t t_len, const uint16_t *f, int64_t f_len, const uint16_t *h, int64_t h_len, const uint16_t *fb, int64_t fb_len, const uint16_t *hd, int64_t hd_len, const uint16_t *ei, int64_t ei_len, const uint16_t *fi, int64_t fi_len, const uint16_t *hi, int64_t hi_len, const uint16_t *eg, int64_t eg_len, const uint16_t *ec, int64_t ec_len, const uint16_t *dg, int64_t dg_len, const uint16_t *bc, int64_t bc_len, const uint16_t *ke, int64_t ke_len, const uint16_t *ki, int64_t ki_len, const uint16_t *fc, int64_t fc_len, const uint16_t *hg, int64_t hg_len, const uint16_t *ff, int64_t ff_len, const uint16_t *hh, int64_t hh_len, uint16_t *o, int64_t o_len, uint16_t *k, int64_t k_len);
void ouro_xbrule3_any(const int16_t *t, int64_t t_len, const uint16_t *f, int64_t f_len, const uint16_t *h, int64_t h_len, const uint16_t *fb, int64_t fb_len, const uint16_t *hd, int64_t hd_len, const uint16_t *ei, int64_t ei_len, const uint16_t *fi, int64_t fi_len, const uint16_t *hi, int64_t hi_len, const uint16_t *eg, int64_t eg_len, const uint16_t *ec, int64_t ec_len, const uint16_t *dg, int64_t dg_len, const uint16_t *bc, int64_t bc_len, const uint16_t *ke, int64_t ke_len, const uint16_t *ki, int64_t ki_len, const uint16_t *fc, int64_t fc_len, const uint16_t *hg, int64_t hg_len, const uint16_t *ff, int64_t ff_len, const uint16_t *hh, int64_t hh_len, uint16_t *o, int64_t o_len, uint16_t *k, int64_t k_len);
void ouro_xbrule3(const int16_t *t, int64_t t_len, const uint16_t *f, int64_t f_len, const uint16_t *h, int64_t h_len, const uint16_t *fb, int64_t fb_len, const uint16_t *hd, int64_t hd_len, const uint16_t *ei, int64_t ei_len, const uint16_t *fi, int64_t fi_len, const uint16_t *hi, int64_t hi_len, const uint16_t *eg, int64_t eg_len, const uint16_t *ec, int64_t ec_len, const uint16_t *dg, int64_t dg_len, const uint16_t *bc, int64_t bc_len, const uint16_t *ke, int64_t ke_len, const uint16_t *ki, int64_t ki_len, const uint16_t *fc, int64_t fc_len, const uint16_t *hg, int64_t hg_len, const uint16_t *ff, int64_t ff_len, const uint16_t *hh, int64_t hh_len, uint16_t *o, int64_t o_len, uint16_t *k, int64_t k_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xbrule3_avx2(t, t_len, f, f_len, h, h_len, fb, fb_len, hd, hd_len, ei, ei_len, fi, fi_len, hi, hi_len, eg, eg_len, ec, ec_len, dg, dg_len, bc, bc_len, ke, ke_len, ki, ki_len, fc, fc_len, hg, hg_len, ff, ff_len, hh, hh_len, o, o_len, k, k_len);
    else
        ouro_xbrule3_any(t, t_len, f, f_len, h, h_len, fb, fb_len, hd, hd_len, ei, ei_len, fi, fi_len, hi, hi_len, eg, eg_len, ec, ec_len, dg, dg_len, bc, bc_len, ke, ke_len, ki, ki_len, fc, fc_len, hg, hg_len, ff, ff_len, hh, hh_len, o, o_len, k, k_len);
}

void ouro_hqflag_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const int32_t *set, int64_t set_len, uint8_t *o, int64_t o_len);
void ouro_hqflag_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const int32_t *set, int64_t set_len, uint8_t *o, int64_t o_len);
void ouro_hqflag(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const int32_t *set, int64_t set_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_hqflag_avx2(a, a_len, b, b_len, set, set_len, o, o_len);
    else
        ouro_hqflag_any(a, a_len, b, b_len, set, set_len, o, o_len);
}

void ouro_hqindex_avx2(const uint8_t *w0, int64_t w0_len, const uint8_t *w1, int64_t w1_len, const uint8_t *w2, int64_t w2_len, const uint8_t *w3, int64_t w3_len, const uint8_t *w5, int64_t w5_len, const uint8_t *w6, int64_t w6_len, const uint8_t *w7, int64_t w7_len, const uint8_t *w8, int64_t w8_len, const uint8_t *f15, int64_t f15_len, const uint8_t *f73, int64_t f73_len, const uint8_t *f31, int64_t f31_len, const uint8_t *f57, int64_t f57_len, uint16_t *o, int64_t o_len);
void ouro_hqindex_any(const uint8_t *w0, int64_t w0_len, const uint8_t *w1, int64_t w1_len, const uint8_t *w2, int64_t w2_len, const uint8_t *w3, int64_t w3_len, const uint8_t *w5, int64_t w5_len, const uint8_t *w6, int64_t w6_len, const uint8_t *w7, int64_t w7_len, const uint8_t *w8, int64_t w8_len, const uint8_t *f15, int64_t f15_len, const uint8_t *f73, int64_t f73_len, const uint8_t *f31, int64_t f31_len, const uint8_t *f57, int64_t f57_len, uint16_t *o, int64_t o_len);
void ouro_hqindex(const uint8_t *w0, int64_t w0_len, const uint8_t *w1, int64_t w1_len, const uint8_t *w2, int64_t w2_len, const uint8_t *w3, int64_t w3_len, const uint8_t *w5, int64_t w5_len, const uint8_t *w6, int64_t w6_len, const uint8_t *w7, int64_t w7_len, const uint8_t *w8, int64_t w8_len, const uint8_t *f15, int64_t f15_len, const uint8_t *f73, int64_t f73_len, const uint8_t *f31, int64_t f31_len, const uint8_t *f57, int64_t f57_len, uint16_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_hqindex_avx2(w0, w0_len, w1, w1_len, w2, w2_len, w3, w3_len, w5, w5_len, w6, w6_len, w7, w7_len, w8, w8_len, f15, f15_len, f73, f73_len, f31, f31_len, f57, f57_len, o, o_len);
    else
        ouro_hqindex_any(w0, w0_len, w1, w1_len, w2, w2_len, w3, w3_len, w5, w5_len, w6, w6_len, w7, w7_len, w8, w8_len, f15, f15_len, f73, f73_len, f31, f31_len, f57, f57_len, o, o_len);
}

void ouro_hqmix1_avx2(const uint32_t *c, int64_t c_len, const uint32_t *r, int64_t r_len, const uint32_t *v, int64_t v_len, const uint32_t *h, int64_t h_len, const uint16_t *i, int64_t i_len, const uint32_t *t, int64_t t_len, uint32_t *a, int64_t a_len, uint32_t *k, int64_t k_len);
void ouro_hqmix1_any(const uint32_t *c, int64_t c_len, const uint32_t *r, int64_t r_len, const uint32_t *v, int64_t v_len, const uint32_t *h, int64_t h_len, const uint16_t *i, int64_t i_len, const uint32_t *t, int64_t t_len, uint32_t *a, int64_t a_len, uint32_t *k, int64_t k_len);
void ouro_hqmix1(const uint32_t *c, int64_t c_len, const uint32_t *r, int64_t r_len, const uint32_t *v, int64_t v_len, const uint32_t *h, int64_t h_len, const uint16_t *i, int64_t i_len, const uint32_t *t, int64_t t_len, uint32_t *a, int64_t a_len, uint32_t *k, int64_t k_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_hqmix1_avx2(c, c_len, r, r_len, v, v_len, h, h_len, i, i_len, t, t_len, a, a_len, k, k_len);
    else
        ouro_hqmix1_any(c, c_len, r, r_len, v, v_len, h, h_len, i, i_len, t, t_len, a, a_len, k, k_len);
}

void ouro_hqmix2_avx2(const uint32_t *c, int64_t c_len, const uint32_t *r, int64_t r_len, const uint32_t *v, int64_t v_len, const uint32_t *h, int64_t h_len, const uint16_t *i, int64_t i_len, const uint32_t *t, int64_t t_len, uint32_t *a, int64_t a_len, uint32_t *b, int64_t b_len, uint32_t *k, int64_t k_len);
void ouro_hqmix2_any(const uint32_t *c, int64_t c_len, const uint32_t *r, int64_t r_len, const uint32_t *v, int64_t v_len, const uint32_t *h, int64_t h_len, const uint16_t *i, int64_t i_len, const uint32_t *t, int64_t t_len, uint32_t *a, int64_t a_len, uint32_t *b, int64_t b_len, uint32_t *k, int64_t k_len);
void ouro_hqmix2(const uint32_t *c, int64_t c_len, const uint32_t *r, int64_t r_len, const uint32_t *v, int64_t v_len, const uint32_t *h, int64_t h_len, const uint16_t *i, int64_t i_len, const uint32_t *t, int64_t t_len, uint32_t *a, int64_t a_len, uint32_t *b, int64_t b_len, uint32_t *k, int64_t k_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_hqmix2_avx2(c, c_len, r, r_len, v, v_len, h, h_len, i, i_len, t, t_len, a, a_len, b, b_len, k, k_len);
    else
        ouro_hqmix2_any(c, c_len, r, r_len, v, v_len, h, h_len, i, i_len, t, t_len, a, a_len, b, b_len, k, k_len);
}

void ouro_bilnear8_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint32_t *table, int64_t table_len, uint32_t *o, int64_t o_len);
void ouro_bilnear8_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint32_t *table, int64_t table_len, uint32_t *o, int64_t o_len);
void ouro_bilnear8(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint32_t *table, int64_t table_len, uint32_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_bilnear8_avx2(a, a_len, b, b_len, table, table_len, o, o_len);
    else
        ouro_bilnear8_any(a, a_len, b, b_len, table, table_len, o, o_len);
}

void ouro_bilnear16_avx2(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint32_t *table, int64_t table_len, uint32_t *o, int64_t o_len);
void ouro_bilnear16_any(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint32_t *table, int64_t table_len, uint32_t *o, int64_t o_len);
void ouro_bilnear16(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint32_t *table, int64_t table_len, uint32_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_bilnear16_avx2(a, a_len, b, b_len, table, table_len, o, o_len);
    else
        ouro_bilnear16_any(a, a_len, b, b_len, table, table_len, o, o_len);
}

void ouro_bilreal8_avx2(const uint8_t *a, int64_t a_len, uint32_t *o, int64_t o_len);
void ouro_bilreal8_any(const uint8_t *a, int64_t a_len, uint32_t *o, int64_t o_len);
void ouro_bilreal8(const uint8_t *a, int64_t a_len, uint32_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_bilreal8_avx2(a, a_len, o, o_len);
    else
        ouro_bilreal8_any(a, a_len, o, o_len);
}

void ouro_bilreal16_avx2(const uint16_t *a, int64_t a_len, uint32_t *o, int64_t o_len);
void ouro_bilreal16_any(const uint16_t *a, int64_t a_len, uint32_t *o, int64_t o_len);
void ouro_bilreal16(const uint16_t *a, int64_t a_len, uint32_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_bilreal16_avx2(a, a_len, o, o_len);
    else
        ouro_bilreal16_any(a, a_len, o, o_len);
}

void ouro_bilturn_avx2(const uint32_t *p, int64_t p_len, const int32_t *set, int64_t set_len, uint32_t *q, int64_t q_len);
void ouro_bilturn_any(const uint32_t *p, int64_t p_len, const int32_t *set, int64_t set_len, uint32_t *q, int64_t q_len);
void ouro_bilturn(const uint32_t *p, int64_t p_len, const int32_t *set, int64_t set_len, uint32_t *q, int64_t q_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_bilturn_avx2(p, p_len, set, set_len, q, q_len);
    else
        ouro_bilturn_any(p, p_len, set, set_len, q, q_len);
}

void ouro_bilback_avx2(const uint32_t *p, int64_t p_len, const int32_t *set, int64_t set_len, uint32_t *q, int64_t q_len);
void ouro_bilback_any(const uint32_t *p, int64_t p_len, const int32_t *set, int64_t set_len, uint32_t *q, int64_t q_len);
void ouro_bilback(const uint32_t *p, int64_t p_len, const int32_t *set, int64_t set_len, uint32_t *q, int64_t q_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_bilback_avx2(p, p_len, set, set_len, q, q_len);
    else
        ouro_bilback_any(p, p_len, set, set_len, q, q_len);
}

void ouro_bilrow_avx2(const uint32_t *a, int64_t a_len, const uint32_t *s, int64_t s_len, const uint32_t *q, int64_t q_len, uint32_t *o, int64_t o_len, uint32_t *m, int64_t m_len, uint32_t *y, int64_t y_len, uint32_t *k, int64_t k_len);
void ouro_bilrow_any(const uint32_t *a, int64_t a_len, const uint32_t *s, int64_t s_len, const uint32_t *q, int64_t q_len, uint32_t *o, int64_t o_len, uint32_t *m, int64_t m_len, uint32_t *y, int64_t y_len, uint32_t *k, int64_t k_len);
void ouro_bilrow(const uint32_t *a, int64_t a_len, const uint32_t *s, int64_t s_len, const uint32_t *q, int64_t q_len, uint32_t *o, int64_t o_len, uint32_t *m, int64_t m_len, uint32_t *y, int64_t y_len, uint32_t *k, int64_t k_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_bilrow_avx2(a, a_len, s, s_len, q, q_len, o, o_len, m, m_len, y, y_len, k, k_len);
    else
        ouro_bilrow_any(a, a_len, s, s_len, q, q_len, o, o_len, m, m_len, y, y_len, k, k_len);
}

void ouro_bildown_avx2(const uint32_t *a, int64_t a_len, const uint32_t *s, int64_t s_len, const uint32_t *m, int64_t m_len, const uint32_t *y, int64_t y_len, const uint32_t *k, int64_t k_len, const uint32_t *q, int64_t q_len, uint32_t *o, int64_t o_len, uint32_t *p, int64_t p_len);
void ouro_bildown_any(const uint32_t *a, int64_t a_len, const uint32_t *s, int64_t s_len, const uint32_t *m, int64_t m_len, const uint32_t *y, int64_t y_len, const uint32_t *k, int64_t k_len, const uint32_t *q, int64_t q_len, uint32_t *o, int64_t o_len, uint32_t *p, int64_t p_len);
void ouro_bildown(const uint32_t *a, int64_t a_len, const uint32_t *s, int64_t s_len, const uint32_t *m, int64_t m_len, const uint32_t *y, int64_t y_len, const uint32_t *k, int64_t k_len, const uint32_t *q, int64_t q_len, uint32_t *o, int64_t o_len, uint32_t *p, int64_t p_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_bildown_avx2(a, a_len, s, s_len, m, m_len, y, y_len, k, k_len, q, q_len, o, o_len, p, p_len);
    else
        ouro_bildown_any(a, a_len, s, s_len, m, m_len, y, y_len, k, k_len, q, q_len, o, o_len, p, p_len);
}

void ouro_bilup_avx2(const uint32_t *a, int64_t a_len, const uint32_t *s, int64_t s_len, const uint32_t *m, int64_t m_len, const uint32_t *q, int64_t q_len, uint32_t *y, int64_t y_len, uint32_t *k, int64_t k_len, uint32_t *o, int64_t o_len, uint32_t *p, int64_t p_len);
void ouro_bilup_any(const uint32_t *a, int64_t a_len, const uint32_t *s, int64_t s_len, const uint32_t *m, int64_t m_len, const uint32_t *q, int64_t q_len, uint32_t *y, int64_t y_len, uint32_t *k, int64_t k_len, uint32_t *o, int64_t o_len, uint32_t *p, int64_t p_len);
void ouro_bilup(const uint32_t *a, int64_t a_len, const uint32_t *s, int64_t s_len, const uint32_t *m, int64_t m_len, const uint32_t *q, int64_t q_len, uint32_t *y, int64_t y_len, uint32_t *k, int64_t k_len, uint32_t *o, int64_t o_len, uint32_t *p, int64_t p_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_bilup_avx2(a, a_len, s, s_len, m, m_len, q, q_len, y, y_len, k, k_len, o, o_len, p, p_len);
    else
        ouro_bilup_any(a, a_len, s, s_len, m, m_len, q, q_len, y, y_len, k, k_len, o, o_len, p, p_len);
}

void ouro_xfstep_avx2(const uint32_t *v, int64_t v_len, const uint32_t *q, int64_t q_len, uint32_t *o, int64_t o_len);
void ouro_xfstep_any(const uint32_t *v, int64_t v_len, const uint32_t *q, int64_t q_len, uint32_t *o, int64_t o_len);
void ouro_xfstep(const uint32_t *v, int64_t v_len, const uint32_t *q, int64_t q_len, uint32_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xfstep_avx2(v, v_len, q, q_len, o, o_len);
    else
        ouro_xfstep_any(v, v_len, q, q_len, o, o_len);
}

void ouro_xfmix8_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint32_t *m, int64_t m_len, uint8_t *o, int64_t o_len);
void ouro_xfmix8_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint32_t *m, int64_t m_len, uint8_t *o, int64_t o_len);
void ouro_xfmix8(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint32_t *m, int64_t m_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xfmix8_avx2(a, a_len, b, b_len, m, m_len, o, o_len);
    else
        ouro_xfmix8_any(a, a_len, b, b_len, m, m_len, o, o_len);
}

void ouro_xfmix16_avx2(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint32_t *m, int64_t m_len, uint16_t *o, int64_t o_len);
void ouro_xfmix16_any(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint32_t *m, int64_t m_len, uint16_t *o, int64_t o_len);
void ouro_xfmix16(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint32_t *m, int64_t m_len, uint16_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xfmix16_avx2(a, a_len, b, b_len, m, m_len, o, o_len);
    else
        ouro_xfmix16_any(a, a_len, b, b_len, m, m_len, o, o_len);
}

void ouro_xfdist8_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint32_t *o, int64_t o_len);
void ouro_xfdist8_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint32_t *o, int64_t o_len);
void ouro_xfdist8(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint32_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xfdist8_avx2(a, a_len, b, b_len, q, q_len, o, o_len);
    else
        ouro_xfdist8_any(a, a_len, b, b_len, q, q_len, o, o_len);
}

void ouro_xfdist16_avx2(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint32_t *o, int64_t o_len);
void ouro_xfdist16_any(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint32_t *o, int64_t o_len);
void ouro_xfdist16(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint32_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xfdist16_avx2(a, a_len, b, b_len, q, q_len, o, o_len);
    else
        ouro_xfdist16_any(a, a_len, b, b_len, q, q_len, o, o_len);
}

void ouro_xfpick8_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint32_t *v, int64_t v_len, const uint32_t *q, int64_t q_len, uint8_t *o, int64_t o_len);
void ouro_xfpick8_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint32_t *v, int64_t v_len, const uint32_t *q, int64_t q_len, uint8_t *o, int64_t o_len);
void ouro_xfpick8(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint32_t *v, int64_t v_len, const uint32_t *q, int64_t q_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xfpick8_avx2(a, a_len, b, b_len, v, v_len, q, q_len, o, o_len);
    else
        ouro_xfpick8_any(a, a_len, b, b_len, v, v_len, q, q_len, o, o_len);
}

void ouro_xfpick16_avx2(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint32_t *v, int64_t v_len, const uint32_t *q, int64_t q_len, uint16_t *o, int64_t o_len);
void ouro_xfpick16_any(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint32_t *v, int64_t v_len, const uint32_t *q, int64_t q_len, uint16_t *o, int64_t o_len);
void ouro_xfpick16(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint32_t *v, int64_t v_len, const uint32_t *q, int64_t q_len, uint16_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xfpick16_avx2(a, a_len, b, b_len, v, v_len, q, q_len, o, o_len);
    else
        ouro_xfpick16_any(a, a_len, b, b_len, v, v_len, q, q_len, o, o_len);
}

void ouro_xffade8_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint8_t *o, int64_t o_len);
void ouro_xffade8_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint8_t *o, int64_t o_len);
void ouro_xffade8(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xffade8_avx2(a, a_len, b, b_len, q, q_len, o, o_len);
    else
        ouro_xffade8_any(a, a_len, b, b_len, q, q_len, o, o_len);
}

void ouro_xffade16_avx2(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint16_t *o, int64_t o_len);
void ouro_xffade16_any(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint16_t *o, int64_t o_len);
void ouro_xffade16(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint16_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xffade16_avx2(a, a_len, b, b_len, q, q_len, o, o_len);
    else
        ouro_xffade16_any(a, a_len, b, b_len, q, q_len, o, o_len);
}

void ouro_xfover8_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *g, int64_t g_len, const uint8_t *h, int64_t h_len, const uint32_t *q, int64_t q_len, uint8_t *o, int64_t o_len);
void ouro_xfover8_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *g, int64_t g_len, const uint8_t *h, int64_t h_len, const uint32_t *q, int64_t q_len, uint8_t *o, int64_t o_len);
void ouro_xfover8(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *g, int64_t g_len, const uint8_t *h, int64_t h_len, const uint32_t *q, int64_t q_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xfover8_avx2(a, a_len, b, b_len, g, g_len, h, h_len, q, q_len, o, o_len);
    else
        ouro_xfover8_any(a, a_len, b, b_len, g, g_len, h, h_len, q, q_len, o, o_len);
}

void ouro_xfover16_avx2(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint16_t *g, int64_t g_len, const uint16_t *h, int64_t h_len, const uint32_t *q, int64_t q_len, uint16_t *o, int64_t o_len);
void ouro_xfover16_any(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint16_t *g, int64_t g_len, const uint16_t *h, int64_t h_len, const uint32_t *q, int64_t q_len, uint16_t *o, int64_t o_len);
void ouro_xfover16(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint16_t *g, int64_t g_len, const uint16_t *h, int64_t h_len, const uint32_t *q, int64_t q_len, uint16_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xfover16_avx2(a, a_len, b, b_len, g, g_len, h, h_len, q, q_len, o, o_len);
    else
        ouro_xfover16_any(a, a_len, b, b_len, g, g_len, h, h_len, q, q_len, o, o_len);
}

void ouro_xfgrey8_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, uint8_t *o, int64_t o_len);
void ouro_xfgrey8_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, uint8_t *o, int64_t o_len);
void ouro_xfgrey8(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xfgrey8_avx2(a, a_len, b, b_len, c, c_len, o, o_len);
    else
        ouro_xfgrey8_any(a, a_len, b, b_len, c, c_len, o, o_len);
}

void ouro_xfgrey16_avx2(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint16_t *c, int64_t c_len, uint16_t *o, int64_t o_len);
void ouro_xfgrey16_any(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint16_t *c, int64_t c_len, uint16_t *o, int64_t o_len);
void ouro_xfgrey16(const uint16_t *a, int64_t a_len, const uint16_t *b, int64_t b_len, const uint16_t *c, int64_t c_len, uint16_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_xfgrey16_avx2(a, a_len, b, b_len, c, c_len, o, o_len);
    else
        ouro_xfgrey16_any(a, a_len, b, b_len, c, c_len, o, o_len);
}

void ouro_tmhable_avx2(const uint32_t *r, int64_t r_len, const uint32_t *g, int64_t g_len, const uint32_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint32_t *x, int64_t x_len, uint32_t *y, int64_t y_len, uint32_t *z, int64_t z_len);
void ouro_tmhable_any(const uint32_t *r, int64_t r_len, const uint32_t *g, int64_t g_len, const uint32_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint32_t *x, int64_t x_len, uint32_t *y, int64_t y_len, uint32_t *z, int64_t z_len);
void ouro_tmhable(const uint32_t *r, int64_t r_len, const uint32_t *g, int64_t g_len, const uint32_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint32_t *x, int64_t x_len, uint32_t *y, int64_t y_len, uint32_t *z, int64_t z_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_tmhable_avx2(r, r_len, g, g_len, b, b_len, q, q_len, x, x_len, y, y_len, z, z_len);
    else
        ouro_tmhable_any(r, r_len, g, g_len, b, b_len, q, q_len, x, x_len, y, y_len, z, z_len);
}

void ouro_tmmobius_avx2(const uint32_t *r, int64_t r_len, const uint32_t *g, int64_t g_len, const uint32_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint32_t *x, int64_t x_len, uint32_t *y, int64_t y_len, uint32_t *z, int64_t z_len);
void ouro_tmmobius_any(const uint32_t *r, int64_t r_len, const uint32_t *g, int64_t g_len, const uint32_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint32_t *x, int64_t x_len, uint32_t *y, int64_t y_len, uint32_t *z, int64_t z_len);
void ouro_tmmobius(const uint32_t *r, int64_t r_len, const uint32_t *g, int64_t g_len, const uint32_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint32_t *x, int64_t x_len, uint32_t *y, int64_t y_len, uint32_t *z, int64_t z_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_tmmobius_avx2(r, r_len, g, g_len, b, b_len, q, q_len, x, x_len, y, y_len, z, z_len);
    else
        ouro_tmmobius_any(r, r_len, g, g_len, b, b_len, q, q_len, x, x_len, y, y_len, z, z_len);
}

void ouro_tmclip_avx2(const uint32_t *r, int64_t r_len, const uint32_t *g, int64_t g_len, const uint32_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint32_t *x, int64_t x_len, uint32_t *y, int64_t y_len, uint32_t *z, int64_t z_len);
void ouro_tmclip_any(const uint32_t *r, int64_t r_len, const uint32_t *g, int64_t g_len, const uint32_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint32_t *x, int64_t x_len, uint32_t *y, int64_t y_len, uint32_t *z, int64_t z_len);
void ouro_tmclip(const uint32_t *r, int64_t r_len, const uint32_t *g, int64_t g_len, const uint32_t *b, int64_t b_len, const uint32_t *q, int64_t q_len, uint32_t *x, int64_t x_len, uint32_t *y, int64_t y_len, uint32_t *z, int64_t z_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_tmclip_avx2(r, r_len, g, g_len, b, b_len, q, q_len, x, x_len, y, y_len, z, z_len);
    else
        ouro_tmclip_any(r, r_len, g, g_len, b, b_len, q, q_len, x, x_len, y, y_len, z, z_len);
}

void ouro_tmodd_avx2(const uint32_t *v, int64_t v_len, int32_t *out, int64_t out_len);
void ouro_tmodd_any(const uint32_t *v, int64_t v_len, int32_t *out, int64_t out_len);
void ouro_tmodd(const uint32_t *v, int64_t v_len, int32_t *out, int64_t out_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_tmodd_avx2(v, v_len, out, out_len);
    else
        ouro_tmodd_any(v, v_len, out, out_len);
}

void ouro_coltemp8_avx2(uint8_t *r, int64_t r_len, uint8_t *g, int64_t g_len, uint8_t *b, int64_t b_len, const uint32_t *q, int64_t q_len);
void ouro_coltemp8_any(uint8_t *r, int64_t r_len, uint8_t *g, int64_t g_len, uint8_t *b, int64_t b_len, const uint32_t *q, int64_t q_len);
void ouro_coltemp8(uint8_t *r, int64_t r_len, uint8_t *g, int64_t g_len, uint8_t *b, int64_t b_len, const uint32_t *q, int64_t q_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_coltemp8_avx2(r, r_len, g, g_len, b, b_len, q, q_len);
    else
        ouro_coltemp8_any(r, r_len, g, g_len, b, b_len, q, q_len);
}

void ouro_coltemp16_avx2(uint16_t *r, int64_t r_len, uint16_t *g, int64_t g_len, uint16_t *b, int64_t b_len, const uint32_t *q, int64_t q_len);
void ouro_coltemp16_any(uint16_t *r, int64_t r_len, uint16_t *g, int64_t g_len, uint16_t *b, int64_t b_len, const uint32_t *q, int64_t q_len);
void ouro_coltemp16(uint16_t *r, int64_t r_len, uint16_t *g, int64_t g_len, uint16_t *b, int64_t b_len, const uint32_t *q, int64_t q_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_coltemp16_avx2(r, r_len, g, g_len, b, b_len, q, q_len);
    else
        ouro_coltemp16_any(r, r_len, g, g_len, b, b_len, q, q_len);
}

void ouro_scscale_avx2(const uint8_t *r, int64_t r_len, const uint8_t *g, int64_t g_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const int32_t *kind, int64_t kind_len, uint8_t *w, int64_t w_len);
void ouro_scscale_any(const uint8_t *r, int64_t r_len, const uint8_t *g, int64_t g_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const int32_t *kind, int64_t kind_len, uint8_t *w, int64_t w_len);
void ouro_scscale(const uint8_t *r, int64_t r_len, const uint8_t *g, int64_t g_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const int32_t *kind, int64_t kind_len, uint8_t *w, int64_t w_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_scscale_avx2(r, r_len, g, g_len, b, b_len, c, c_len, kind, kind_len, w, w_len);
    else
        ouro_scscale_any(r, r_len, g, g_len, b, b_len, c, c_len, kind, kind_len, w, w_len);
}

void ouro_scadd_avx2(const uint8_t *c, int64_t c_len, const uint8_t *w, int64_t w_len, const uint32_t *q, int64_t q_len, const int32_t *way, int64_t way_len, int16_t *sum, int64_t sum_len);
void ouro_scadd_any(const uint8_t *c, int64_t c_len, const uint8_t *w, int64_t w_len, const uint32_t *q, int64_t q_len, const int32_t *way, int64_t way_len, int16_t *sum, int64_t sum_len);
void ouro_scadd(const uint8_t *c, int64_t c_len, const uint8_t *w, int64_t w_len, const uint32_t *q, int64_t q_len, const int32_t *way, int64_t way_len, int16_t *sum, int64_t sum_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_scadd_avx2(c, c_len, w, w_len, q, q_len, way, way_len, sum, sum_len);
    else
        ouro_scadd_any(c, c_len, w, w_len, q, q_len, way, way_len, sum, sum_len);
}

void ouro_scend_avx2(uint8_t *c, int64_t c_len, const int16_t *sum, int64_t sum_len);
void ouro_scend_any(uint8_t *c, int64_t c_len, const int16_t *sum, int64_t sum_len);
void ouro_scend(uint8_t *c, int64_t c_len, const int16_t *sum, int64_t sum_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_scend_avx2(c, c_len, sum, sum_len);
    else
        ouro_scend_any(c, c_len, sum, sum_len);
}

void ouro_fmcomb_avx2(const uint8_t *c, int64_t c_len, const uint8_t *u, int64_t u_len, const uint8_t *d, int64_t d_len, const uint8_t *uu, int64_t uu_len, const uint8_t *dd, int64_t dd_len, const int32_t *q, int64_t q_len, uint8_t *o, int64_t o_len);
void ouro_fmcomb_any(const uint8_t *c, int64_t c_len, const uint8_t *u, int64_t u_len, const uint8_t *d, int64_t d_len, const uint8_t *uu, int64_t uu_len, const uint8_t *dd, int64_t dd_len, const int32_t *q, int64_t q_len, uint8_t *o, int64_t o_len);
void ouro_fmcomb(const uint8_t *c, int64_t c_len, const uint8_t *u, int64_t u_len, const uint8_t *d, int64_t d_len, const uint8_t *uu, int64_t uu_len, const uint8_t *dd, int64_t dd_len, const int32_t *q, int64_t q_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_fmcomb_avx2(c, c_len, u, u_len, d, d_len, uu, uu_len, dd, dd_len, q, q_len, o, o_len);
    else
        ouro_fmcomb_any(c, c_len, u, u_len, d, d_len, uu, uu_len, dd, dd_len, q, q_len, o, o_len);
}

void ouro_fmcols_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, uint16_t *o, int64_t o_len);
void ouro_fmcols_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, uint16_t *o, int64_t o_len);
void ouro_fmcols(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, uint16_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_fmcols_avx2(a, a_len, b, b_len, c, c_len, o, o_len);
    else
        ouro_fmcols_any(a, a_len, b, b_len, c, c_len, o, o_len);
}

void ouro_fmabs_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, uint8_t *o, int64_t o_len);
void ouro_fmabs_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, uint8_t *o, int64_t o_len);
void ouro_fmabs(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_fmabs_avx2(a, a_len, b, b_len, o, o_len);
    else
        ouro_fmabs_any(a, a_len, b, b_len, o, o_len);
}

void ouro_fmnear_avx2(const uint8_t *k, int64_t k_len, const uint8_t *d, int64_t d_len, uint8_t *o, int64_t o_len);
void ouro_fmnear_any(const uint8_t *k, int64_t k_len, const uint8_t *d, int64_t d_len, uint8_t *o, int64_t o_len);
void ouro_fmnear(const uint8_t *k, int64_t k_len, const uint8_t *d, int64_t d_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_fmnear_avx2(k, k_len, d, d_len, o, o_len);
    else
        ouro_fmnear_any(k, k_len, d, d_len, o, o_len);
}

void ouro_fmmap_avx2(const uint8_t *c, int64_t c_len, const uint8_t *u, int64_t u_len, const uint8_t *d, int64_t d_len, const uint8_t *uu, int64_t uu_len, const uint8_t *dd, int64_t dd_len, uint8_t *o, int64_t o_len);
void ouro_fmmap_any(const uint8_t *c, int64_t c_len, const uint8_t *u, int64_t u_len, const uint8_t *d, int64_t d_len, const uint8_t *uu, int64_t uu_len, const uint8_t *dd, int64_t dd_len, uint8_t *o, int64_t o_len);
void ouro_fmmap(const uint8_t *c, int64_t c_len, const uint8_t *u, int64_t u_len, const uint8_t *d, int64_t d_len, const uint8_t *uu, int64_t uu_len, const uint8_t *dd, int64_t dd_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_fmmap_avx2(c, c_len, u, u_len, d, d_len, uu, uu_len, dd, dd_len, o, o_len);
    else
        ouro_fmmap_any(c, c_len, u, u_len, d, d_len, uu, uu_len, dd, dd_len, o, o_len);
}

void ouro_fmsums_avx2(const uint8_t *s, int64_t s_len, const uint8_t *su, int64_t su_len, const uint8_t *sd, int64_t sd_len, const uint8_t *pu, int64_t pu_len, const uint8_t *pd, int64_t pd_len, const uint8_t *nu, int64_t nu_len, const uint8_t *nd, int64_t nd_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, int64_t *o, int64_t o_len);
void ouro_fmsums_any(const uint8_t *s, int64_t s_len, const uint8_t *su, int64_t su_len, const uint8_t *sd, int64_t sd_len, const uint8_t *pu, int64_t pu_len, const uint8_t *pd, int64_t pd_len, const uint8_t *nu, int64_t nu_len, const uint8_t *nd, int64_t nd_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, int64_t *o, int64_t o_len);
void ouro_fmsums(const uint8_t *s, int64_t s_len, const uint8_t *su, int64_t su_len, const uint8_t *sd, int64_t sd_len, const uint8_t *pu, int64_t pu_len, const uint8_t *pd, int64_t pd_len, const uint8_t *nu, int64_t nu_len, const uint8_t *nd, int64_t nd_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, int64_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_fmsums_avx2(s, s_len, su, su_len, sd, sd_len, pu, pu_len, pd, pd_len, nu, nu_len, nd, nd_len, a, a_len, b, b_len, o, o_len);
    else
        ouro_fmsums_any(s, s_len, su, su_len, sd, sd_len, pu, pu_len, pd, pd_len, nu, nu_len, nd, nd_len, a, a_len, b, b_len, o, o_len);
}

void ouro_edblur_avx2(const uint8_t *k, int64_t k_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const uint8_t *d, int64_t d_len, const uint8_t *e, int64_t e_len, uint8_t *o, int64_t o_len);
void ouro_edblur_any(const uint8_t *k, int64_t k_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const uint8_t *d, int64_t d_len, const uint8_t *e, int64_t e_len, uint8_t *o, int64_t o_len);
void ouro_edblur(const uint8_t *k, int64_t k_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const uint8_t *d, int64_t d_len, const uint8_t *e, int64_t e_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_edblur_avx2(k, k_len, a, a_len, b, b_len, c, c_len, d, d_len, e, e_len, o, o_len);
    else
        ouro_edblur_any(k, k_len, a, a_len, b, b_len, c, c_len, d, d_len, e, e_len, o, o_len);
}

void ouro_edsobel_avx2(const uint8_t *k, int64_t k_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, uint16_t *g, int64_t g_len, uint8_t *way, int64_t way_len);
void ouro_edsobel_any(const uint8_t *k, int64_t k_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, uint16_t *g, int64_t g_len, uint8_t *way, int64_t way_len);
void ouro_edsobel(const uint8_t *k, int64_t k_len, const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, uint16_t *g, int64_t g_len, uint8_t *way, int64_t way_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_edsobel_avx2(k, k_len, a, a_len, b, b_len, c, c_len, g, g_len, way, way_len);
    else
        ouro_edsobel_any(k, k_len, a, a_len, b, b_len, c, c_len, g, g_len, way, way_len);
}


void ouro_ckdist8_avx2(const uint8_t *u, int64_t u_len, const uint8_t *v, int64_t v_len, const double *k, int64_t k_len, double *o, int64_t o_len);
void ouro_ckdist8_any(const uint8_t *u, int64_t u_len, const uint8_t *v, int64_t v_len, const double *k, int64_t k_len, double *o, int64_t o_len);
void ouro_ckdist8(const uint8_t *u, int64_t u_len, const uint8_t *v, int64_t v_len, const double *k, int64_t k_len, double *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_ckdist8_avx2(u, u_len, v, v_len, k, k_len, o, o_len);
    else
        ouro_ckdist8_any(u, u_len, v, v_len, k, k_len, o, o_len);
}

void ouro_ckhard8_avx2(const uint8_t *size, int64_t size_len, const double *a, int64_t a_len, const double *b, int64_t b_len, const double *c, int64_t c_len, const double *k, int64_t k_len, uint8_t *o, int64_t o_len);
void ouro_ckhard8_any(const uint8_t *size, int64_t size_len, const double *a, int64_t a_len, const double *b, int64_t b_len, const double *c, int64_t c_len, const double *k, int64_t k_len, uint8_t *o, int64_t o_len);
void ouro_ckhard8(const uint8_t *size, int64_t size_len, const double *a, int64_t a_len, const double *b, int64_t b_len, const double *c, int64_t c_len, const double *k, int64_t k_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_ckhard8_avx2(size, size_len, a, a_len, b, b_len, c, c_len, k, k_len, o, o_len);
    else
        ouro_ckhard8_any(size, size_len, a, a_len, b, b_len, c, c_len, k, k_len, o, o_len);
}

void ouro_cksoft8_avx2(const uint8_t *size, int64_t size_len, const double *a, int64_t a_len, const double *b, int64_t b_len, const double *c, int64_t c_len, const double *k, int64_t k_len, uint8_t *o, int64_t o_len);
void ouro_cksoft8_any(const uint8_t *size, int64_t size_len, const double *a, int64_t a_len, const double *b, int64_t b_len, const double *c, int64_t c_len, const double *k, int64_t k_len, uint8_t *o, int64_t o_len);
void ouro_cksoft8(const uint8_t *size, int64_t size_len, const double *a, int64_t a_len, const double *b, int64_t b_len, const double *c, int64_t c_len, const double *k, int64_t k_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_cksoft8_avx2(size, size_len, a, a_len, b, b_len, c, c_len, k, k_len, o, o_len);
    else
        ouro_cksoft8_any(size, size_len, a, a_len, b, b_len, c, c_len, k, k_len, o, o_len);
}

void ouro_ckdist16_avx2(const uint16_t *u, int64_t u_len, const uint16_t *v, int64_t v_len, const double *k, int64_t k_len, double *o, int64_t o_len);
void ouro_ckdist16_any(const uint16_t *u, int64_t u_len, const uint16_t *v, int64_t v_len, const double *k, int64_t k_len, double *o, int64_t o_len);
void ouro_ckdist16(const uint16_t *u, int64_t u_len, const uint16_t *v, int64_t v_len, const double *k, int64_t k_len, double *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_ckdist16_avx2(u, u_len, v, v_len, k, k_len, o, o_len);
    else
        ouro_ckdist16_any(u, u_len, v, v_len, k, k_len, o, o_len);
}

void ouro_ckhard16_avx2(const uint16_t *size, int64_t size_len, const double *a, int64_t a_len, const double *b, int64_t b_len, const double *c, int64_t c_len, const double *k, int64_t k_len, uint16_t *o, int64_t o_len);
void ouro_ckhard16_any(const uint16_t *size, int64_t size_len, const double *a, int64_t a_len, const double *b, int64_t b_len, const double *c, int64_t c_len, const double *k, int64_t k_len, uint16_t *o, int64_t o_len);
void ouro_ckhard16(const uint16_t *size, int64_t size_len, const double *a, int64_t a_len, const double *b, int64_t b_len, const double *c, int64_t c_len, const double *k, int64_t k_len, uint16_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_ckhard16_avx2(size, size_len, a, a_len, b, b_len, c, c_len, k, k_len, o, o_len);
    else
        ouro_ckhard16_any(size, size_len, a, a_len, b, b_len, c, c_len, k, k_len, o, o_len);
}

void ouro_cksoft16_avx2(const uint16_t *size, int64_t size_len, const double *a, int64_t a_len, const double *b, int64_t b_len, const double *c, int64_t c_len, const double *k, int64_t k_len, uint16_t *o, int64_t o_len);
void ouro_cksoft16_any(const uint16_t *size, int64_t size_len, const double *a, int64_t a_len, const double *b, int64_t b_len, const double *c, int64_t c_len, const double *k, int64_t k_len, uint16_t *o, int64_t o_len);
void ouro_cksoft16(const uint16_t *size, int64_t size_len, const double *a, int64_t a_len, const double *b, int64_t b_len, const double *c, int64_t c_len, const double *k, int64_t k_len, uint16_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_cksoft16_avx2(size, size_len, a, a_len, b, b_len, c, c_len, k, k_len, o, o_len);
    else
        ouro_cksoft16_any(size, size_len, a, a_len, b, b_len, c, c_len, k, k_len, o, o_len);
}

void ouro_chhard8_avx2(uint8_t *u, int64_t u_len, uint8_t *v, int64_t v_len, const double *k, int64_t k_len);
void ouro_chhard8_any(uint8_t *u, int64_t u_len, uint8_t *v, int64_t v_len, const double *k, int64_t k_len);
void ouro_chhard8(uint8_t *u, int64_t u_len, uint8_t *v, int64_t v_len, const double *k, int64_t k_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_chhard8_avx2(u, u_len, v, v_len, k, k_len);
    else
        ouro_chhard8_any(u, u_len, v, v_len, k, k_len);
}

void ouro_chhard16_avx2(uint16_t *u, int64_t u_len, uint16_t *v, int64_t v_len, const double *k, int64_t k_len);
void ouro_chhard16_any(uint16_t *u, int64_t u_len, uint16_t *v, int64_t v_len, const double *k, int64_t k_len);
void ouro_chhard16(uint16_t *u, int64_t u_len, uint16_t *v, int64_t v_len, const double *k, int64_t k_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_chhard16_avx2(u, u_len, v, v_len, k, k_len);
    else
        ouro_chhard16_any(u, u_len, v, v_len, k, k_len);
}

void ouro_hvkey8_avx2(const uint8_t *y, int64_t y_len, const uint32_t *s, int64_t s_len, const uint32_t *c, int64_t c_len, const uint32_t *k, int64_t k_len, uint8_t *o, int64_t o_len);
void ouro_hvkey8_any(const uint8_t *y, int64_t y_len, const uint32_t *s, int64_t s_len, const uint32_t *c, int64_t c_len, const uint32_t *k, int64_t k_len, uint8_t *o, int64_t o_len);
void ouro_hvkey8(const uint8_t *y, int64_t y_len, const uint32_t *s, int64_t s_len, const uint32_t *c, int64_t c_len, const uint32_t *k, int64_t k_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_hvkey8_avx2(y, y_len, s, s_len, c, c_len, k, k_len, o, o_len);
    else
        ouro_hvkey8_any(y, y_len, s, s_len, c, c_len, k, k_len, o, o_len);
}

void ouro_hvhard8_avx2(const uint8_t *y, int64_t y_len, const uint32_t *s, int64_t s_len, const uint32_t *c, int64_t c_len, const uint32_t *k, int64_t k_len, uint8_t *o, int64_t o_len);
void ouro_hvhard8_any(const uint8_t *y, int64_t y_len, const uint32_t *s, int64_t s_len, const uint32_t *c, int64_t c_len, const uint32_t *k, int64_t k_len, uint8_t *o, int64_t o_len);
void ouro_hvhard8(const uint8_t *y, int64_t y_len, const uint32_t *s, int64_t s_len, const uint32_t *c, int64_t c_len, const uint32_t *k, int64_t k_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_hvhard8_avx2(y, y_len, s, s_len, c, c_len, k, k_len, o, o_len);
    else
        ouro_hvhard8_any(y, y_len, s, s_len, c, c_len, k, k_len, o, o_len);
}

void ouro_hvhold8_avx2(uint8_t *u, int64_t u_len, const uint8_t *t, int64_t t_len, const uint32_t *k, int64_t k_len);
void ouro_hvhold8_any(uint8_t *u, int64_t u_len, const uint8_t *t, int64_t t_len, const uint32_t *k, int64_t k_len);
void ouro_hvhold8(uint8_t *u, int64_t u_len, const uint8_t *t, int64_t t_len, const uint32_t *k, int64_t k_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_hvhold8_avx2(u, u_len, t, t_len, k, k_len);
    else
        ouro_hvhold8_any(u, u_len, t, t_len, k, k_len);
}

void ouro_bltab_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *t, int64_t t_len, uint8_t *o, int64_t o_len);
void ouro_bltab_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *t, int64_t t_len, uint8_t *o, int64_t o_len);
void ouro_bltab(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *t, int64_t t_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_bltab_avx2(a, a_len, b, b_len, t, t_len, o, o_len);
    else
        ouro_bltab_any(a, a_len, b, b_len, t, t_len, o, o_len);
}

void ouro_pghist_avx2(const uint32_t *p, int64_t p_len, uint32_t *t, int64_t t_len, uint32_t *list, int64_t list_len, int64_t *k, int64_t k_len);
void ouro_pghist_any(const uint32_t *p, int64_t p_len, uint32_t *t, int64_t t_len, uint32_t *list, int64_t list_len, int64_t *k, int64_t k_len);
void ouro_pghist(const uint32_t *p, int64_t p_len, uint32_t *t, int64_t t_len, uint32_t *list, int64_t list_len, int64_t *k, int64_t k_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_pghist_avx2(p, p_len, t, t_len, list, list_len, k, k_len);
    else
        ouro_pghist_any(p, p_len, t, t_len, list, list_len, k, k_len);
}

void ouro_pgcut_avx2(int64_t *key, int64_t key_len, int64_t *count, int64_t count_len, const int64_t *most, int64_t most_len, int64_t *tk, int64_t tk_len, int64_t *tc, int64_t tc_len, int64_t *box, int64_t box_len, int64_t *bins, int64_t bins_len, int64_t *from, int64_t from_len, int64_t *long_2, int64_t long_2_len, int64_t *score, int64_t score_len, int64_t *axis, int64_t axis_len, int64_t *sums, int64_t sums_len);
void ouro_pgcut_any(int64_t *key, int64_t key_len, int64_t *count, int64_t count_len, const int64_t *most, int64_t most_len, int64_t *tk, int64_t tk_len, int64_t *tc, int64_t tc_len, int64_t *box, int64_t box_len, int64_t *bins, int64_t bins_len, int64_t *from, int64_t from_len, int64_t *long_2, int64_t long_2_len, int64_t *score, int64_t score_len, int64_t *axis, int64_t axis_len, int64_t *sums, int64_t sums_len);
void ouro_pgcut(int64_t *key, int64_t key_len, int64_t *count, int64_t count_len, const int64_t *most, int64_t most_len, int64_t *tk, int64_t tk_len, int64_t *tc, int64_t tc_len, int64_t *box, int64_t box_len, int64_t *bins, int64_t bins_len, int64_t *from, int64_t from_len, int64_t *long_2, int64_t long_2_len, int64_t *score, int64_t score_len, int64_t *axis, int64_t axis_len, int64_t *sums, int64_t sums_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_pgcut_avx2(key, key_len, count, count_len, most, most_len, tk, tk_len, tc, tc_len, box, box_len, bins, bins_len, from, from_len, long_2, long_2_len, score, score_len, axis, axis_len, sums, sums_len);
    else
        ouro_pgcut_any(key, key_len, count, count_len, most, most_len, tk, tk_len, tc, tc_len, box, box_len, bins, bins_len, from, from_len, long_2, long_2_len, score, score_len, axis, axis_len, sums, sums_len);
}

void ouro_pudith_avx2(const uint32_t *s, int64_t s_len, uint32_t *tab, int64_t tab_len, int64_t *at, int64_t at_len, uint8_t *o, int64_t o_len, uint32_t *e, int64_t e_len, const uint32_t *cell, int64_t cell_len, const uint8_t *few, int64_t few_len, const int32_t *node, int64_t node_len, const uint32_t *pal, int64_t pal_len, const uint16_t *lin, int64_t lin_len, const uint16_t *root, int64_t root_len, uint32_t *known, int64_t known_len);
void ouro_pudith_any(const uint32_t *s, int64_t s_len, uint32_t *tab, int64_t tab_len, int64_t *at, int64_t at_len, uint8_t *o, int64_t o_len, uint32_t *e, int64_t e_len, const uint32_t *cell, int64_t cell_len, const uint8_t *few, int64_t few_len, const int32_t *node, int64_t node_len, const uint32_t *pal, int64_t pal_len, const uint16_t *lin, int64_t lin_len, const uint16_t *root, int64_t root_len, uint32_t *known, int64_t known_len);
void ouro_pudith(const uint32_t *s, int64_t s_len, uint32_t *tab, int64_t tab_len, int64_t *at, int64_t at_len, uint8_t *o, int64_t o_len, uint32_t *e, int64_t e_len, const uint32_t *cell, int64_t cell_len, const uint8_t *few, int64_t few_len, const int32_t *node, int64_t node_len, const uint32_t *pal, int64_t pal_len, const uint16_t *lin, int64_t lin_len, const uint16_t *root, int64_t root_len, uint32_t *known, int64_t known_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_pudith_avx2(s, s_len, tab, tab_len, at, at_len, o, o_len, e, e_len, cell, cell_len, few, few_len, node, node_len, pal, pal_len, lin, lin_len, root, root_len, known, known_len);
    else
        ouro_pudith_any(s, s_len, tab, tab_len, at, at_len, o, o_len, e, e_len, cell, cell_len, few, few_len, node, node_len, pal, pal_len, lin, lin_len, root, root_len, known, known_len);
}

void ouro_pulook_avx2(const uint32_t *s, int64_t s_len, uint32_t *tab, int64_t tab_len, int64_t *at, int64_t at_len, uint8_t *o, int64_t o_len, const uint32_t *cell, int64_t cell_len, const uint8_t *few, int64_t few_len, const int32_t *node, int64_t node_len, const uint32_t *pal, int64_t pal_len, const uint16_t *lin, int64_t lin_len, const uint16_t *root, int64_t root_len, uint32_t *known, int64_t known_len);
void ouro_pulook_any(const uint32_t *s, int64_t s_len, uint32_t *tab, int64_t tab_len, int64_t *at, int64_t at_len, uint8_t *o, int64_t o_len, const uint32_t *cell, int64_t cell_len, const uint8_t *few, int64_t few_len, const int32_t *node, int64_t node_len, const uint32_t *pal, int64_t pal_len, const uint16_t *lin, int64_t lin_len, const uint16_t *root, int64_t root_len, uint32_t *known, int64_t known_len);
void ouro_pulook(const uint32_t *s, int64_t s_len, uint32_t *tab, int64_t tab_len, int64_t *at, int64_t at_len, uint8_t *o, int64_t o_len, const uint32_t *cell, int64_t cell_len, const uint8_t *few, int64_t few_len, const int32_t *node, int64_t node_len, const uint32_t *pal, int64_t pal_len, const uint16_t *lin, int64_t lin_len, const uint16_t *root, int64_t root_len, uint32_t *known, int64_t known_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_pulook_avx2(s, s_len, tab, tab_len, at, at_len, o, o_len, cell, cell_len, few, few_len, node, node_len, pal, pal_len, lin, lin_len, root, root_len, known, known_len);
    else
        ouro_pulook_any(s, s_len, tab, tab_len, at, at_len, o, o_len, cell, cell_len, few, few_len, node, node_len, pal, pal_len, lin, lin_len, root, root_len, known, known_len);
}

void ouro_pudown_avx2(const uint8_t *s, int64_t s_len, const uint8_t *e, int64_t e_len, uint8_t *o, int64_t o_len);
void ouro_pudown_any(const uint8_t *s, int64_t s_len, const uint8_t *e, int64_t e_len, uint8_t *o, int64_t o_len);
void ouro_pudown(const uint8_t *s, int64_t s_len, const uint8_t *e, int64_t e_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_pudown_avx2(s, s_len, e, e_len, o, o_len);
    else
        ouro_pudown_any(s, s_len, e, e_len, o, o_len);
}

void ouro_pubayer_avx2(const uint8_t *s, int64_t s_len, const uint8_t *d, int64_t d_len, uint8_t *o, int64_t o_len);
void ouro_pubayer_any(const uint8_t *s, int64_t s_len, const uint8_t *d, int64_t d_len, uint8_t *o, int64_t o_len);
void ouro_pubayer(const uint8_t *s, int64_t s_len, const uint8_t *d, int64_t d_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_pubayer_avx2(s, s_len, d, d_len, o, o_len);
    else
        ouro_pubayer_any(s, s_len, d, d_len, o, o_len);
}

void ouro_pufloyd_avx2(const uint8_t *s, int64_t s_len, const uint8_t *c, int64_t c_len, const uint8_t *q, int64_t q_len, uint8_t *o, int64_t o_len);
void ouro_pufloyd_any(const uint8_t *s, int64_t s_len, const uint8_t *c, int64_t c_len, const uint8_t *q, int64_t q_len, uint8_t *o, int64_t o_len);
void ouro_pufloyd(const uint8_t *s, int64_t s_len, const uint8_t *c, int64_t c_len, const uint8_t *q, int64_t q_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_pufloyd_avx2(s, s_len, c, c_len, q, q_len, o, o_len);
    else
        ouro_pufloyd_any(s, s_len, c, c_len, q, q_len, o, o_len);
}

void ouro_pglab_avx2(const uint32_t *s, int64_t s_len, const uint16_t *lin, int64_t lin_len, const uint16_t *root, int64_t root_len, int64_t *o, int64_t o_len);
void ouro_pglab_any(const uint32_t *s, int64_t s_len, const uint16_t *lin, int64_t lin_len, const uint16_t *root, int64_t root_len, int64_t *o, int64_t o_len);
void ouro_pglab(const uint32_t *s, int64_t s_len, const uint16_t *lin, int64_t lin_len, const uint16_t *root, int64_t root_len, int64_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_pglab_avx2(s, s_len, lin, lin_len, root, root_len, o, o_len);
    else
        ouro_pglab_any(s, s_len, lin, lin_len, root, root_len, o, o_len);
}

void ouro_pucell_avx2(const uint8_t *from, int64_t from_len, const int32_t *node, int64_t node_len, const int64_t *box, int64_t box_len, uint8_t *out, int64_t out_len, int64_t *many, int64_t many_len, int64_t *near, int64_t near_len);
void ouro_pucell_any(const uint8_t *from, int64_t from_len, const int32_t *node, int64_t node_len, const int64_t *box, int64_t box_len, uint8_t *out, int64_t out_len, int64_t *many, int64_t many_len, int64_t *near, int64_t near_len);
void ouro_pucell(const uint8_t *from, int64_t from_len, const int32_t *node, int64_t node_len, const int64_t *box, int64_t box_len, uint8_t *out, int64_t out_len, int64_t *many, int64_t many_len, int64_t *near, int64_t near_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_pucell_avx2(from, from_len, node, node_len, box, box_len, out, out_len, many, many_len, near, near_len);
    else
        ouro_pucell_any(from, from_len, node, node_len, box, box_len, out, out_len, many, many_len, near, near_len);
}

void ouro_puwave_avx2(const uint32_t *s, int64_t s_len, int64_t *more, int64_t more_len, uint32_t *tab, int64_t tab_len, uint8_t *o, int64_t o_len, uint32_t *e, int64_t e_len, const uint32_t *cell, int64_t cell_len, const uint8_t *few, int64_t few_len, const int32_t *node, int64_t node_len, const uint32_t *pal, int64_t pal_len, const uint16_t *lin, int64_t lin_len, const uint16_t *root, int64_t root_len, uint32_t *known, int64_t known_len);
void ouro_puwave_any(const uint32_t *s, int64_t s_len, int64_t *more, int64_t more_len, uint32_t *tab, int64_t tab_len, uint8_t *o, int64_t o_len, uint32_t *e, int64_t e_len, const uint32_t *cell, int64_t cell_len, const uint8_t *few, int64_t few_len, const int32_t *node, int64_t node_len, const uint32_t *pal, int64_t pal_len, const uint16_t *lin, int64_t lin_len, const uint16_t *root, int64_t root_len, uint32_t *known, int64_t known_len);
void ouro_puwave(const uint32_t *s, int64_t s_len, int64_t *more, int64_t more_len, uint32_t *tab, int64_t tab_len, uint8_t *o, int64_t o_len, uint32_t *e, int64_t e_len, const uint32_t *cell, int64_t cell_len, const uint8_t *few, int64_t few_len, const int32_t *node, int64_t node_len, const uint32_t *pal, int64_t pal_len, const uint16_t *lin, int64_t lin_len, const uint16_t *root, int64_t root_len, uint32_t *known, int64_t known_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_puwave_avx2(s, s_len, more, more_len, tab, tab_len, o, o_len, e, e_len, cell, cell_len, few, few_len, node, node_len, pal, pal_len, lin, lin_len, root, root_len, known, known_len);
    else
        ouro_puwave_any(s, s_len, more, more_len, tab, tab_len, o, o_len, e, e_len, cell, cell_len, few, few_len, node, node_len, pal, pal_len, lin, lin_len, root, root_len, known, known_len);
}

void ouro_ovrow_avx2(const uint8_t *s, int64_t s_len, const uint8_t *a, int64_t a_len, uint8_t *d, int64_t d_len);
void ouro_ovrow_any(const uint8_t *s, int64_t s_len, const uint8_t *a, int64_t a_len, uint8_t *d, int64_t d_len);
void ouro_ovrow(const uint8_t *s, int64_t s_len, const uint8_t *a, int64_t a_len, uint8_t *d, int64_t d_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_ovrow_avx2(s, s_len, a, a_len, d, d_len);
    else
        ouro_ovrow_any(s, s_len, a, a_len, d, d_len);
}

void ouro_fdrow_avx2(uint8_t *p, int64_t p_len, const int32_t *q, int64_t q_len);
void ouro_fdrow_any(uint8_t *p, int64_t p_len, const int32_t *q, int64_t q_len);
void ouro_fdrow(uint8_t *p, int64_t p_len, const int32_t *q, int64_t q_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_fdrow_avx2(p, p_len, q, q_len);
    else
        ouro_fdrow_any(p, p_len, q, q_len);
}

void ouro_fdrow16_avx2(uint16_t *p, int64_t p_len, const int32_t *q, int64_t q_len);
void ouro_fdrow16_any(uint16_t *p, int64_t p_len, const int32_t *q, int64_t q_len);
void ouro_fdrow16(uint16_t *p, int64_t p_len, const int32_t *q, int64_t q_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_fdrow16_avx2(p, p_len, q, q_len);
    else
        ouro_fdrow16_any(p, p_len, q, q_len);
}

void ouro_fdpack_avx2(uint8_t *p, int64_t p_len, const int32_t *f, int64_t f_len, const int32_t *c, int64_t c_len);
void ouro_fdpack_any(uint8_t *p, int64_t p_len, const int32_t *f, int64_t f_len, const int32_t *c, int64_t c_len);
void ouro_fdpack(uint8_t *p, int64_t p_len, const int32_t *f, int64_t f_len, const int32_t *c, int64_t c_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_fdpack_avx2(p, p_len, f, f_len, c, c_len);
    else
        ouro_fdpack_any(p, p_len, f, f_len, c, c_len);
}

void ouro_keysum_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const int32_t *k, int64_t k_len, uint32_t *d, int64_t d_len);
void ouro_keysum_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const int32_t *k, int64_t k_len, uint32_t *d, int64_t d_len);
void ouro_keysum(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const int32_t *k, int64_t k_len, uint32_t *d, int64_t d_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_keysum_avx2(a, a_len, b, b_len, c, c_len, k, k_len, d, d_len);
    else
        ouro_keysum_any(a, a_len, b, b_len, c, c_len, k, k_len, d, d_len);
}

void ouro_keycut_avx2(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const int32_t *k, int64_t k_len, uint8_t *o, int64_t o_len);
void ouro_keycut_any(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const int32_t *k, int64_t k_len, uint8_t *o, int64_t o_len);
void ouro_keycut(const uint8_t *a, int64_t a_len, const uint8_t *b, int64_t b_len, const uint8_t *c, int64_t c_len, const int32_t *k, int64_t k_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_keycut_avx2(a, a_len, b, b_len, c, c_len, k, k_len, o, o_len);
    else
        ouro_keycut_any(a, a_len, b, b_len, c, c_len, k, k_len, o, o_len);
}

void ouro_keysoft_avx2(const uint32_t *d, int64_t d_len, const uint8_t *t, int64_t t_len, const int32_t *e, int64_t e_len, uint8_t *o, int64_t o_len);
void ouro_keysoft_any(const uint32_t *d, int64_t d_len, const uint8_t *t, int64_t t_len, const int32_t *e, int64_t e_len, uint8_t *o, int64_t o_len);
void ouro_keysoft(const uint32_t *d, int64_t d_len, const uint8_t *t, int64_t t_len, const int32_t *e, int64_t e_len, uint8_t *o, int64_t o_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_keysoft_avx2(d, d_len, t, t_len, e, e_len, o, o_len);
    else
        ouro_keysoft_any(d, d_len, t, t_len, e, e_len, o, o_len);
}

void ouro_keyhold_avx2(uint8_t *a, int64_t a_len, uint8_t *b, int64_t b_len, uint8_t *c, int64_t c_len, const uint8_t *t, int64_t t_len);
void ouro_keyhold_any(uint8_t *a, int64_t a_len, uint8_t *b, int64_t b_len, uint8_t *c, int64_t c_len, const uint8_t *t, int64_t t_len);
void ouro_keyhold(uint8_t *a, int64_t a_len, uint8_t *b, int64_t b_len, uint8_t *c, int64_t c_len, const uint8_t *t, int64_t t_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_keyhold_avx2(a, a_len, b, b_len, c, c_len, t, t_len);
    else
        ouro_keyhold_any(a, a_len, b, b_len, c, c_len, t, t_len);
}

void ouro_dsrow_avx2(uint8_t *p, int64_t p_len, uint8_t *r, int64_t r_len, uint8_t *q, int64_t q_len, const uint32_t *k, int64_t k_len, uint8_t *s, int64_t s_len);
void ouro_dsrow_any(uint8_t *p, int64_t p_len, uint8_t *r, int64_t r_len, uint8_t *q, int64_t q_len, const uint32_t *k, int64_t k_len, uint8_t *s, int64_t s_len);
void ouro_dsrow(uint8_t *p, int64_t p_len, uint8_t *r, int64_t r_len, uint8_t *q, int64_t q_len, const uint32_t *k, int64_t k_len, uint8_t *s, int64_t s_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_dsrow_avx2(p, p_len, r, r_len, q, q_len, k, k_len, s, s_len);
    else
        ouro_dsrow_any(p, p_len, r, r_len, q, q_len, k, k_len, s, s_len);
}

void ouro_affind_avx2(int32_t *place, int64_t place_len, const uint32_t *x, int64_t x_len, const uint32_t *m, int64_t m_len, const int32_t *e, int64_t e_len);
void ouro_affind_any(int32_t *place, int64_t place_len, const uint32_t *x, int64_t x_len, const uint32_t *m, int64_t m_len, const int32_t *e, int64_t e_len);
void ouro_affind(int32_t *place, int64_t place_len, const uint32_t *x, int64_t x_len, const uint32_t *m, int64_t m_len, const int32_t *e, int64_t e_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_affind_avx2(place, place_len, x, x_len, m, m_len, e, e_len);
    else
        ouro_affind_any(place, place_len, x, x_len, m, m_len, e, e_len);
}

void ouro_afpick_avx2(uint8_t *o, int64_t o_len, const int32_t *place, int64_t place_len, const uint8_t *s, int64_t s_len, int64_t *miss, int64_t miss_len);
void ouro_afpick_any(uint8_t *o, int64_t o_len, const int32_t *place, int64_t place_len, const uint8_t *s, int64_t s_len, int64_t *miss, int64_t miss_len);
void ouro_afpick(uint8_t *o, int64_t o_len, const int32_t *place, int64_t place_len, const uint8_t *s, int64_t s_len, int64_t *miss, int64_t miss_len)
{
    if (av_get_cpu_flags() & AV_CPU_FLAG_AVX2)
        ouro_afpick_avx2(o, o_len, place, place_len, s, s_len, miss, miss_len);
    else
        ouro_afpick_any(o, o_len, place, place_len, s, s_len, miss, miss_len);
}
#endif
