/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.short	511
	.short	511
	.short	511
	.short	511
	.short	511
	.short	511
	.short	511
	.short	511
	.short	511
	.short	511
	.short	511
	.short	511
	.short	511
	.short	511
	.short	511
	.short	511
.LCPI0_1:
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_2:
	.long	0x7fffffff
.LCPI0_3:
	.long	0x40800000
.LCPI0_4:
	.long	0x3f800000
.LCPI0_6:
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_5:
	.quad	0x406fe00000000000
	.section	.rodata,"a",@progbits
	.p2align	1, 0x0
.LCPI0_7:
	.short	511
.LCPI0_8:
	.short	1
	.text
	.globl	ouro_cas_avx2
	.p2align	4
	.type	ouro_cas_avx2,@function
ouro_cas_avx2:
	cmpq	$3, %rsi
	jb	.LBB0_10
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$216, %rsp
	movq	%rdx, %rcx
	movq	%rsi, %r14
	movq	288(%rsp), %rdx
	movq	272(%rsp), %rax
	vmovss	(%rax), %xmm9
	movzbl	(%rdi), %r10d
	movzbl	1(%rdi), %r12d
	movzbl	(%rcx), %ebx
	movzbl	1(%rcx), %r11d
	movzbl	(%r8), %r9d
	movzbl	1(%r8), %r13d
	addq	$-2, %r14
	cmpq	$32, %r14
	jae	.LBB0_3
	xorl	%esi, %esi
	jmp	.LBB0_7
.LBB0_3:
	movq	%r14, %rsi
	andq	$-32, %rsi
	vmovapd	%xmm9, -64(%rsp)
	vbroadcastss	%xmm9, %ymm0
	vmovupd	%ymm0, 16(%rsp)
	vmovd	%r13d, %xmm0
	vpslldq	$15, %xmm0, %xmm0
	vinserti128	$1, %xmm0, %ymm0, %ymm5
	vmovd	%r9d, %xmm0
	vpslldq	$15, %xmm0, %xmm0
	vinserti128	$1, %xmm0, %ymm0, %ymm1
	vmovd	%r11d, %xmm0
	vpslldq	$15, %xmm0, %xmm0
	vinserti128	$1, %xmm0, %ymm0, %ymm4
	vmovd	%ebx, %xmm0
	vpslldq	$15, %xmm0, %xmm0
	vinserti128	$1, %xmm0, %ymm0, %ymm0
	vmovd	%r12d, %xmm2
	vpslldq	$15, %xmm2, %xmm2
	vinserti128	$1, %xmm2, %ymm0, %ymm3
	vmovd	%r10d, %xmm2
	vpslldq	$15, %xmm2, %xmm2
	vinserti128	$1, %xmm2, %ymm0, %ymm2
	xorl	%r9d, %r9d
	vbroadcastss	.LCPI0_2(%rip), %ymm6
	vmovups	%ymm6, -16(%rsp)
	vbroadcastss	.LCPI0_6(%rip), %ymm6
	vmovupd	%ymm6, -48(%rsp)
	.p2align	4
.LBB0_4:
	vmovdqu	2(%rdi,%r9), %ymm7
	vperm2i128	$33, %ymm7, %ymm3, %ymm3
	vpalignr	$15, %ymm3, %ymm7, %ymm13
	vperm2i128	$33, %ymm13, %ymm2, %ymm2
	vpalignr	$15, %ymm2, %ymm13, %ymm2
	vmovdqu	2(%rcx,%r9), %ymm6
	vmovdqu	%ymm6, -96(%rsp)
	vperm2i128	$33, %ymm6, %ymm4, %ymm3
	vpalignr	$15, %ymm3, %ymm6, %ymm14
	vperm2i128	$33, %ymm14, %ymm0, %ymm0
	vpalignr	$15, %ymm0, %ymm14, %ymm0
	vmovdqu	2(%r8,%r9), %ymm9
	vperm2i128	$33, %ymm9, %ymm5, %ymm3
	vpalignr	$15, %ymm3, %ymm9, %ymm15
	vmovdqu	%ymm9, 144(%rsp)
	vperm2i128	$33, %ymm15, %ymm1, %ymm1
	vpalignr	$15, %ymm1, %ymm15, %ymm3
	vpminub	%ymm6, %ymm14, %ymm1
	vpminub	%ymm1, %ymm13, %ymm1
	vpminub	%ymm1, %ymm0, %ymm1
	vpminub	%ymm1, %ymm15, %ymm1
	vpmaxub	%ymm6, %ymm14, %ymm4
	vpmaxub	%ymm4, %ymm13, %ymm4
	vpmaxub	%ymm4, %ymm0, %ymm4
	vpmaxub	%ymm4, %ymm15, %ymm4
	vextracti128	$1, %ymm1, %xmm5
	vpmovzxbw	%xmm5, %ymm5
	vpmovzxbw	%xmm1, %ymm6
	vmovdqa	%ymm7, %ymm8
	vmovdqu	%ymm7, 176(%rsp)
	vpminub	%ymm7, %ymm2, %ymm7
	vpminub	%ymm3, %ymm7, %ymm7
	vpminub	%ymm7, %ymm1, %ymm1
	vpminub	%ymm1, %ymm9, %ymm7
	vextracti128	$1, %ymm7, %xmm1
	vpmovzxbw	%xmm1, %ymm1
	vpaddw	%ymm5, %ymm1, %ymm1
	vpmovzxbw	%xmm7, %ymm5
	vpaddw	%ymm6, %ymm5, %ymm7
	vpmovzxbw	%xmm4, %ymm5
	vpmaxub	%ymm2, %ymm8, %ymm2
	vpmaxub	%ymm3, %ymm2, %ymm2
	vpmaxub	%ymm2, %ymm4, %ymm2
	vpmaxub	%ymm2, %ymm9, %ymm6
	vpmovzxbw	%xmm6, %ymm2
	vpaddw	%ymm5, %ymm2, %ymm5
	vpbroadcastw	.LCPI0_7(%rip), %ymm11
	vpxor	%ymm5, %ymm11, %ymm2
	vpminuw	%ymm2, %ymm7, %ymm3
	vpmovzxwd	%xmm3, %ymm2
	vcvtdq2pd	%xmm2, %ymm7
	vextracti128	$1, %ymm4, %xmm4
	vextracti128	$1, %ymm2, %xmm2
	vcvtdq2pd	%xmm2, %ymm2
	vpbroadcastw	.LCPI0_8(%rip), %ymm12
	vpmaxuw	%ymm12, %ymm5, %ymm8
	vpmovzxwd	%xmm8, %ymm9
	vcvtdq2pd	%xmm9, %ymm5
	vpmovzxbw	%xmm4, %ymm4
	vdivpd	%ymm5, %ymm7, %ymm5
	vextracti128	$1, %ymm3, %xmm3
	vpmovzxwd	%xmm3, %ymm3
	vcvtdq2pd	%xmm3, %ymm7
	vextracti128	$1, %ymm6, %xmm6
	vextracti128	$1, %ymm3, %xmm3
	vcvtdq2pd	%xmm3, %ymm10
	vpmovzxbw	%xmm6, %ymm3
	vextracti128	$1, %ymm9, %xmm6
	vcvtdq2pd	%xmm6, %ymm6
	vpaddw	%ymm4, %ymm3, %ymm4
	vdivpd	%ymm6, %ymm2, %ymm2
	vextracti128	$1, %ymm8, %xmm3
	vpmovzxwd	%xmm3, %ymm6
	vcvtdq2pd	%xmm6, %ymm3
	vpxor	%ymm4, %ymm11, %ymm8
	vdivpd	%ymm3, %ymm7, %ymm3
	vpminuw	%ymm8, %ymm1, %ymm1
	vpmovzxwd	%xmm1, %ymm7
	vcvtdq2pd	%xmm7, %ymm8
	vextracti128	$1, %ymm6, %xmm6
	vcvtdq2pd	%xmm6, %ymm6
	vdivpd	%ymm6, %ymm10, %ymm6
	vpmaxuw	%ymm12, %ymm4, %ymm4
	vpmovzxwd	%xmm4, %ymm9
	vcvtdq2pd	%xmm9, %ymm10
	vdivpd	%ymm10, %ymm8, %ymm8
	vextracti128	$1, %ymm7, %xmm7
	vcvtdq2pd	%xmm7, %ymm7
	vextracti128	$1, %ymm9, %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vdivpd	%ymm9, %ymm7, %ymm7
	vextracti128	$1, %ymm1, %xmm1
	vpmovzxwd	%xmm1, %ymm1
	vcvtdq2pd	%xmm1, %ymm9
	vextracti128	$1, %ymm4, %xmm4
	vpmovzxwd	%xmm4, %ymm4
	vcvtdq2pd	%xmm4, %ymm10
	vdivpd	%ymm10, %ymm9, %ymm9
	vextracti128	$1, %ymm1, %xmm1
	vcvtdq2pd	%xmm1, %ymm1
	vextracti128	$1, %ymm4, %xmm4
	vcvtdq2pd	%xmm4, %ymm4
	vdivpd	%ymm4, %ymm1, %ymm1
	vcvtpd2ps	%ymm5, %xmm4
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm3, %xmm3
	vcvtpd2ps	%ymm6, %xmm5
	vinsertf128	$1, %xmm2, %ymm4, %ymm2
	vinsertf128	$1, %xmm5, %ymm3, %ymm3
	vcvtpd2ps	%ymm8, %xmm4
	vcvtpd2ps	%ymm7, %xmm5
	vcvtpd2ps	%ymm9, %xmm6
	vinsertf128	$1, %xmm5, %ymm4, %ymm4
	vcvtpd2ps	%ymm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm6, %ymm5
	vmovupd	-16(%rsp), %ymm6
	vandpd	%ymm6, %ymm2, %ymm1
	vsqrtps	%ymm1, %ymm1
	vandpd	%ymm6, %ymm3, %ymm2
	vsqrtps	%ymm2, %ymm2
	vandpd	%ymm6, %ymm4, %ymm3
	vsqrtps	%ymm3, %ymm3
	vandpd	%ymm6, %ymm5, %ymm4
	vsqrtps	%ymm4, %ymm7
	vmovups	16(%rsp), %ymm5
	vdivps	%ymm5, %ymm3, %ymm11
	vdivps	%ymm5, %ymm2, %ymm10
	vpmovzxbd	%xmm13, %ymm2
	vpshufd	$238, %xmm13, %xmm3
	vextracti128	$1, %ymm13, %xmm4
	vpshufd	$238, %xmm4, %xmm6
	vpmovzxbd	%xmm6, %ymm6
	vpbroadcastq	26(%rcx,%r9), %xmm8
	vpmovzxbd	%xmm8, %ymm8
	vpaddd	%ymm6, %ymm8, %ymm6
	vpmovzxbd	18(%rcx,%r9), %ymm8
	vpmovzxbd	%xmm4, %ymm4
	vpaddd	%ymm4, %ymm8, %ymm4
	vpbroadcastq	10(%rcx,%r9), %xmm8
	vpmovzxbd	%xmm3, %ymm3
	vpmovzxbd	%xmm8, %ymm8
	vpaddd	%ymm3, %ymm8, %ymm3
	vpmovzxbd	-96(%rsp), %ymm8
	vpaddd	%ymm2, %ymm8, %ymm2
	vpmovzxbd	%xmm15, %ymm8
	vpaddd	%ymm2, %ymm8, %ymm2
	vpmovzxbd	%xmm0, %ymm8
	vpaddd	%ymm2, %ymm8, %ymm8
	vpshufd	$238, %xmm15, %xmm2
	vpmovzxbd	%xmm2, %ymm2
	vpaddd	%ymm2, %ymm3, %ymm2
	vpshufd	$238, %xmm0, %xmm3
	vpmovzxbd	%xmm3, %ymm3
	vpaddd	%ymm2, %ymm3, %ymm9
	vextracti128	$1, %ymm15, %xmm3
	vpmovzxbd	%xmm3, %ymm2
	vpaddd	%ymm2, %ymm4, %ymm2
	vextracti128	$1, %ymm0, %xmm4
	vpmovzxbd	%xmm4, %ymm0
	vpaddd	%ymm2, %ymm0, %ymm2
	vdivps	%ymm5, %ymm1, %ymm0
	vpshufd	$238, %xmm3, %xmm1
	vpmovzxbd	%xmm1, %ymm1
	vpaddd	%ymm1, %ymm6, %ymm1
	vextractf128	$1, %ymm0, %xmm3
	vcvtps2pd	%xmm3, %ymm6
	vpshufd	$238, %xmm4, %xmm3
	vpmovzxbd	%xmm3, %ymm3
	vpaddd	%ymm1, %ymm3, %ymm3
	vextracti128	$1, %ymm8, %xmm1
	vcvtdq2pd	%xmm1, %ymm1
	vmulpd	%ymm6, %ymm1, %ymm1
	vmovupd	%ymm1, 80(%rsp)
	vextractf128	$1, %ymm10, %xmm1
	vcvtps2pd	%xmm1, %ymm4
	vcvtdq2pd	%xmm8, %ymm1
	vcvtps2pd	%xmm0, %ymm6
	vmulpd	%ymm6, %ymm1, %ymm1
	vmovupd	%ymm1, 48(%rsp)
	vextracti128	$1, %ymm9, %xmm6
	vcvtdq2pd	%xmm6, %ymm6
	vmulpd	%ymm4, %ymm6, %ymm6
	vmovaps	%ymm11, %ymm1
	vmovups	%ymm11, 112(%rsp)
	vextractf128	$1, %ymm11, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vcvtdq2pd	%xmm9, %ymm8
	vcvtps2pd	%xmm10, %ymm9
	vmulpd	%ymm9, %ymm8, %ymm9
	vextracti128	$1, %ymm2, %xmm8
	vcvtdq2pd	%xmm8, %ymm8
	vmulpd	%ymm4, %ymm8, %ymm11
	vdivps	%ymm5, %ymm7, %ymm7
	vcvtdq2pd	%xmm2, %ymm2
	vcvtps2pd	%xmm1, %ymm4
	vmulpd	%ymm4, %ymm2, %ymm12
	vextractf128	$1, %ymm7, %xmm2
	vcvtps2pd	%xmm2, %ymm2
	vextracti128	$1, %ymm3, %xmm4
	vcvtdq2pd	%xmm4, %ymm4
	vmulpd	%ymm2, %ymm4, %ymm2
	vcvtdq2pd	%xmm3, %ymm3
	vcvtps2pd	%xmm7, %ymm4
	vmulpd	%ymm4, %ymm3, %ymm3
	vextracti128	$1, %ymm14, %xmm4
	vpshufd	$238, %xmm4, %xmm8
	vpmovzxbd	%xmm8, %ymm8
	vcvtpd2ps	%ymm3, %xmm3
	vcvtps2pd	%xmm3, %ymm3
	vcvtdq2pd	%xmm8, %ymm1
	vaddpd	%ymm3, %ymm1, %ymm3
	vextracti128	$1, %ymm8, %xmm1
	vcvtdq2pd	%xmm1, %ymm1
	vcvtpd2ps	%ymm2, %xmm2
	vcvtps2pd	%xmm2, %ymm2
	vaddpd	%ymm2, %ymm1, %ymm2
	vpmovzxbd	%xmm4, %ymm1
	vcvtpd2ps	%ymm12, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vcvtdq2pd	%xmm1, %ymm8
	vaddpd	%ymm4, %ymm8, %ymm4
	vextracti128	$1, %ymm1, %xmm1
	vcvtdq2pd	%xmm1, %ymm1
	vcvtpd2ps	%ymm11, %xmm8
	vcvtps2pd	%xmm8, %ymm8
	vaddpd	%ymm1, %ymm8, %ymm1
	vpshufd	$238, %xmm14, %xmm8
	vpmovzxbd	%xmm8, %ymm8
	vcvtdq2pd	%xmm8, %ymm11
	vextracti128	$1, %ymm8, %xmm8
	vcvtdq2pd	%xmm8, %ymm8
	vcvtpd2ps	%ymm6, %xmm6
	vcvtpd2ps	%ymm9, %xmm9
	vcvtps2pd	%xmm9, %ymm9
	vaddpd	%ymm9, %ymm11, %ymm9
	vcvtps2pd	%xmm6, %ymm6
	vaddpd	%ymm6, %ymm8, %ymm6
	vpmovzxbd	%xmm14, %ymm8
	vcvtdq2pd	%xmm8, %ymm11
	vextracti128	$1, %ymm8, %xmm8
	vcvtdq2pd	%xmm8, %ymm8
	vcvtpd2psy	80(%rsp), %xmm12
	vcvtpd2psy	48(%rsp), %xmm5
	vcvtps2pd	%xmm5, %ymm5
	vaddpd	%ymm5, %ymm11, %ymm5
	vcvtps2pd	%xmm12, %ymm11
	vaddpd	%ymm11, %ymm8, %ymm8
	vcvtpd2ps	%ymm3, %xmm3
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm4, %xmm4
	vcvtpd2ps	%ymm1, %xmm1
	vinsertf128	$1, %xmm2, %ymm3, %ymm2
	vinsertf128	$1, %xmm1, %ymm4, %ymm1
	vcvtpd2ps	%ymm9, %xmm3
	vcvtpd2ps	%ymm6, %xmm4
	vcvtpd2ps	%ymm5, %xmm5
	vinsertf128	$1, %xmm4, %ymm3, %ymm3
	vcvtpd2ps	%ymm8, %xmm4
	vinsertf128	$1, %xmm4, %ymm5, %ymm4
	vbroadcastss	.LCPI0_3(%rip), %ymm8
	vmulps	%ymm0, %ymm8, %ymm0
	vmulps	%ymm8, %ymm10, %ymm5
	vmulps	112(%rsp), %ymm8, %ymm6
	vmulps	%ymm7, %ymm8, %ymm7
	vbroadcastss	.LCPI0_4(%rip), %ymm8
	vaddps	%ymm7, %ymm8, %ymm7
	vdivps	%ymm7, %ymm2, %ymm2
	vaddps	%ymm6, %ymm8, %ymm6
	vdivps	%ymm6, %ymm1, %ymm1
	vaddps	%ymm5, %ymm8, %ymm5
	vdivps	%ymm5, %ymm3, %ymm3
	vaddps	%ymm0, %ymm8, %ymm0
	vdivps	%ymm0, %ymm4, %ymm0
	vextractf128	$1, %ymm2, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vcvtps2pd	%xmm2, %ymm2
	vextractf128	$1, %ymm1, %xmm5
	vcvtps2pd	%xmm5, %ymm5
	vcvtps2pd	%xmm1, %ymm1
	vextractf128	$1, %ymm3, %xmm6
	vcvtps2pd	%xmm6, %ymm6
	vcvtps2pd	%xmm3, %ymm3
	vextractf128	$1, %ymm0, %xmm7
	vcvtps2pd	%xmm7, %ymm7
	vcvtps2pd	%xmm0, %ymm0
	vbroadcastsd	.LCPI0_5(%rip), %ymm8
	vminpd	%ymm8, %ymm0, %ymm0
	vminpd	%ymm8, %ymm7, %ymm7
	vminpd	%ymm8, %ymm3, %ymm3
	vminpd	%ymm8, %ymm6, %ymm6
	vminpd	%ymm8, %ymm1, %ymm1
	vminpd	%ymm8, %ymm5, %ymm5
	vminpd	%ymm8, %ymm2, %ymm2
	vminpd	%ymm8, %ymm4, %ymm4
	vxorpd	%xmm9, %xmm9, %xmm9
	vcmpltpd	%ymm0, %ymm9, %ymm8
	vandpd	%ymm0, %ymm8, %ymm0
	vcmpltpd	%ymm7, %ymm9, %ymm8
	vandpd	%ymm7, %ymm8, %ymm7
	vcmpltpd	%ymm3, %ymm9, %ymm8
	vandpd	%ymm3, %ymm8, %ymm3
	vcmpltpd	%ymm6, %ymm9, %ymm8
	vandpd	%ymm6, %ymm8, %ymm6
	vcmpltpd	%ymm1, %ymm9, %ymm8
	vandpd	%ymm1, %ymm8, %ymm1
	vcmpltpd	%ymm5, %ymm9, %ymm8
	vandpd	%ymm5, %ymm8, %ymm5
	vcmpltpd	%ymm2, %ymm9, %ymm8
	vandpd	%ymm2, %ymm8, %ymm2
	vcmpltpd	%ymm4, %ymm9, %ymm8
	vandpd	%ymm4, %ymm8, %ymm4
	vroundpd	$9, %ymm6, %ymm6
	vroundpd	$9, %ymm3, %ymm3
	vroundpd	$9, %ymm7, %ymm7
	vroundpd	$9, %ymm0, %ymm0
	vcvttpd2dq	%ymm0, %xmm0
	vcvttpd2dq	%ymm7, %xmm7
	vcvttpd2dq	%ymm3, %xmm3
	vcvttpd2dq	%ymm6, %xmm6
	vinsertf128	$1, %xmm7, %ymm0, %ymm0
	vinsertf128	$1, %xmm6, %ymm3, %ymm3
	vroundpd	$9, %ymm5, %ymm5
	vroundpd	$9, %ymm1, %ymm1
	vcvttpd2dq	%ymm1, %xmm1
	vcvttpd2dq	%ymm5, %xmm5
	vinsertf128	$1, %xmm5, %ymm1, %ymm1
	vmovdqu	144(%rsp), %ymm5
	vroundpd	$9, %ymm2, %ymm2
	vcvttpd2dq	%ymm2, %xmm2
	vroundpd	$9, %ymm4, %ymm4
	vcvttpd2dq	%ymm4, %xmm4
	vinsertf128	$1, %xmm4, %ymm2, %ymm2
	vmovdqu	-96(%rsp), %ymm4
	vmovupd	-48(%rsp), %ymm6
	vandpd	%ymm6, %ymm2, %ymm2
	vandpd	%ymm6, %ymm1, %ymm1
	vpackusdw	%ymm2, %ymm1, %ymm1
	vandpd	%ymm6, %ymm3, %ymm2
	vmovdqu	176(%rsp), %ymm3
	vandpd	%ymm6, %ymm0, %ymm0
	vpackusdw	%ymm2, %ymm0, %ymm0
	vpermq	$216, %ymm1, %ymm1
	vpermq	$216, %ymm0, %ymm0
	vpackuswb	%ymm1, %ymm0, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vmovdqu	%ymm0, (%rdx,%r9)
	addq	$32, %r9
	vmovdqa	%ymm15, %ymm1
	vmovdqa	%ymm14, %ymm0
	vmovdqa	%ymm13, %ymm2
	cmpq	%r9, %rsi
	jne	.LBB0_4
	cmpq	%rsi, %r14
	vmovapd	-64(%rsp), %xmm9
	je	.LBB0_9
	vextracti128	$1, %ymm5, %xmm0
	vpextrb	$15, %xmm0, %r13d
	vpextrb	$14, %xmm0, %r9d
	vextracti128	$1, %ymm4, %xmm0
	vpextrb	$15, %xmm0, %r11d
	vpextrb	$14, %xmm0, %ebx
	vextracti128	$1, %ymm3, %xmm0
	vpextrb	$15, %xmm0, %r12d
	vpextrb	$14, %xmm0, %r10d
.LBB0_7:
	movq	%rdi, -120(%rsp)
	movq	%r8, -112(%rsp)
	vbroadcastss	.LCPI0_2(%rip), %xmm1
	vmovss	.LCPI0_3(%rip), %xmm2
	vmovss	.LCPI0_4(%rip), %xmm3
	vmovsd	.LCPI0_5(%rip), %xmm4
	vpxor	%xmm5, %xmm5, %xmm5
	movq	%r14, -104(%rsp)
	.p2align	4
.LBB0_8:
	movl	%r12d, %ebp
	movzbl	%bl, %r14d
	movb	%r11b, -96(%rsp)
	movl	%r13d, %ebx
	movzbl	%r11b, %eax
	cmpb	%al, %r14b
	vcvtsi2sd	%eax, %xmm15, %xmm0
	movl	%eax, %r15d
	cmovbl	%r14d, %eax
	movzbl	2(%rcx,%rsi), %r11d
	cmoval	%r14d, %r15d
	cmpb	%r11b, %al
	cmovael	%r11d, %eax
	cmpb	%r12b, %al
	movzbl	%r12b, %r8d
	cmovael	%r8d, %eax
	cmpb	%r13b, %al
	movq	%rcx, %rdx
	movzbl	%r13b, %ecx
	cmovael	%ecx, %eax
	cmpb	%r11b, %r15b
	cmovbel	%r11d, %r15d
	cmpb	%r8b, %r15b
	cmovbel	%r8d, %r15d
	cmpb	%cl, %r15b
	cmovbel	%ecx, %r15d
	movzbl	%al, %edi
	cmpb	%r10b, %dil
	movzbl	%r10b, %r10d
	cmovael	%r10d, %eax
	movq	-120(%rsp), %r12
	movzbl	2(%r12,%rsi), %r12d
	cmpb	%r12b, %al
	cmovael	%r12d, %eax
	cmpb	%r9b, %al
	movzbl	%r9b, %r9d
	cmovael	%r9d, %eax
	movq	-112(%rsp), %r13
	movzbl	2(%r13,%rsi), %r13d
	cmpb	%r13b, %al
	cmovael	%r13d, %eax
	movzbl	%al, %eax
	addl	%edi, %eax
	movzbl	%r15b, %edi
	cmpb	%r10b, %dil
	cmovbel	%r10d, %r15d
	cmpb	%r12b, %r15b
	cmovbel	%r12d, %r15d
	cmpb	%r9b, %r15b
	cmovbel	%r9d, %r15d
	cmpb	%r13b, %r15b
	cmovbel	%r13d, %r15d
	movzbl	%r15b, %r9d
	leal	(%r9,%rdi), %r10d
	movl	%r10d, %r15d
	xorl	$511, %r15d
	cmpw	%r15w, %ax
	cmovbl	%eax, %r15d
	vcvtsi2sd	%r15d, %xmm15, %xmm6
	cmpw	$1, %r10w
	adcl	%edi, %r9d
	movzwl	%r9w, %eax
	vcvtsi2sd	%eax, %xmm15, %xmm7
	addl	%r8d, %r14d
	addl	%ecx, %r14d
	movq	%rdx, %rcx
	vdivsd	%xmm7, %xmm6, %xmm6
	vcvtsd2ss	%xmm6, %xmm6, %xmm6
	vandps	%xmm1, %xmm6, %xmm6
	vsqrtss	%xmm6, %xmm6, %xmm6
	vdivss	%xmm9, %xmm6, %xmm6
	vcvtss2sd	%xmm6, %xmm6, %xmm7
	addl	%r11d, %r14d
	vcvtsi2sd	%r14d, %xmm15, %xmm8
	movq	288(%rsp), %rdx
	vmulsd	%xmm7, %xmm8, %xmm7
	vcvtsd2ss	%xmm7, %xmm7, %xmm7
	vcvtss2sd	%xmm7, %xmm7, %xmm7
	vaddsd	%xmm7, %xmm0, %xmm0
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	vmulss	%xmm2, %xmm6, %xmm6
	vaddss	%xmm3, %xmm6, %xmm6
	vdivss	%xmm6, %xmm0, %xmm0
	vcvtss2sd	%xmm0, %xmm0, %xmm0
	movl	%ebx, %r9d
	vminsd	%xmm4, %xmm0, %xmm0
	vmaxsd	%xmm5, %xmm0, %xmm0
	vroundsd	$9, %xmm0, %xmm0, %xmm0
	vcvttsd2si	%xmm0, %eax
	movb	%al, (%rdx,%rsi)
	movzbl	-96(%rsp), %eax
	movl	%eax, %ebx
	movl	%ebp, %r10d
	movq	-104(%rsp), %r14
	incq	%rsi
	cmpq	%rsi, %r14
	jne	.LBB0_8
.LBB0_9:
	addq	$216, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_10:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_cas_avx2, .Lfunc_end0-ouro_cas_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
