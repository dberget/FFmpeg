/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	0x406fe00000000000
.LCPI0_4:
	.quad	0x3ff0000000000000
.LCPI0_5:
	.quad	0x3fe6666660000000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_1:
	.long	0x3eaa7efa
.LCPI0_2:
	.long	0x40800000
.LCPI0_3:
	.long	0x3f000000
.LCPI0_6:
	.long	0xbeaa7efa
.LCPI0_7:
	.long	0x3f800000
.LCPI0_8:
	.long	0x3f333333
.LCPI0_9:
	.long	0xbf800000
.LCPI0_10:
	.long	0x4b000000
.LCPI0_11:
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_12:
	.byte	0
	.byte	4
	.byte	8
	.byte	12
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_13:
	.quad	0x406fe00000000000
	.quad	0x406fe00000000000
.LCPI0_14:
	.quad	0x3ff0000000000000
	.quad	0x3ff0000000000000
.LCPI0_15:
	.byte	0
	.byte	4
	.byte	8
	.byte	12
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.text
	.globl	ouro_colorbalance_avx2
	.p2align	4
	.type	ouro_colorbalance_avx2,@function
ouro_colorbalance_avx2:
	testq	%rsi, %rsi
	je	.LBB0_15
	pushq	%rbp
	pushq	%rbx
	subq	$568, %rsp
	movq	640(%rsp), %rax
	movq	624(%rsp), %rcx
	movq	608(%rsp), %r9
	movq	592(%rsp), %r10
	vmovss	(%r10), %xmm15
	vmovd	4(%r10), %xmm0
	vmovd	8(%r10), %xmm1
	vmovss	12(%r10), %xmm2
	vmovss	16(%r10), %xmm3
	vmovss	20(%r10), %xmm4
	vmovss	24(%r10), %xmm5
	vmovss	28(%r10), %xmm6
	vmovss	32(%r10), %xmm7
	cmpq	$4, %rsi
	vmovapd	%xmm2, -32(%rsp)
	vmovapd	%xmm3, -48(%rsp)
	vmovapd	%xmm4, -64(%rsp)
	vmovaps	%xmm5, -80(%rsp)
	vmovapd	%xmm6, -96(%rsp)
	vmovapd	%xmm7, -112(%rsp)
	vmovaps	%xmm15, (%rsp)
	vmovdqa	%xmm0, -16(%rsp)
	jae	.LBB0_3
	xorl	%r10d, %r10d
	vmovdqa	%xmm1, %xmm15
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %r11
	cmpq	$16, %rsi
	vmovdqa	%xmm1, -128(%rsp)
	jae	.LBB0_5
	xorl	%r10d, %r10d
	vmovdqa	%xmm1, %xmm15
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r10
	andq	%r11, %r10
	vbroadcastss	%xmm15, %ymm8
	vmovups	%ymm8, 48(%rsp)
	vpbroadcastd	%xmm0, %ymm0
	vmovdqu	%ymm0, 16(%rsp)
	vpbroadcastd	%xmm1, %ymm0
	vmovdqu	%ymm0, 528(%rsp)
	vbroadcastss	%xmm2, %ymm0
	vmovupd	%ymm0, 496(%rsp)
	vbroadcastss	%xmm3, %ymm0
	vmovupd	%ymm0, 464(%rsp)
	vbroadcastss	%xmm4, %ymm0
	vmovupd	%ymm0, 432(%rsp)
	vbroadcastss	%xmm5, %ymm0
	vmovups	%ymm0, 400(%rsp)
	vbroadcastss	%xmm6, %ymm0
	vmovupd	%ymm0, 368(%rsp)
	vbroadcastss	%xmm7, %ymm0
	vmovupd	%ymm0, 336(%rsp)
	xorl	%ebx, %ebx
	vpbroadcastd	.LCPI0_11(%rip), %ymm0
	vmovdqu	%ymm0, 304(%rsp)
	.p2align	4
.LBB0_6:
	vpmovzxbd	(%rdx,%rbx), %ymm0
	vpmovzxbd	8(%rdx,%rbx), %ymm1
	vcvtdq2pd	%xmm1, %ymm3
	vextracti128	$1, %ymm1, %xmm1
	vcvtdq2pd	%xmm1, %ymm1
	vcvtdq2pd	%xmm0, %ymm4
	vextracti128	$1, %ymm0, %xmm0
	vcvtdq2pd	%xmm0, %ymm0
	vbroadcastsd	.LCPI0_0(%rip), %ymm6
	vdivpd	%ymm6, %ymm0, %ymm5
	vdivpd	%ymm6, %ymm4, %ymm0
	vdivpd	%ymm6, %ymm1, %ymm1
	vdivpd	%ymm6, %ymm3, %ymm3
	vcvtpd2ps	%ymm3, %xmm4
	vcvtpd2ps	%ymm1, %xmm8
	vcvtpd2ps	%ymm0, %xmm0
	vcvtpd2ps	%ymm5, %xmm5
	vcvtps2pd	%xmm5, %ymm1
	vcvtps2pd	%xmm4, %ymm3
	vpmovzxbd	(%r8,%rbx), %ymm9
	vpmovzxbd	8(%r8,%rbx), %ymm10
	vcvtdq2pd	%xmm10, %ymm11
	vextracti128	$1, %ymm10, %xmm10
	vcvtdq2pd	%xmm10, %ymm10
	vcvtdq2pd	%xmm9, %ymm12
	vextracti128	$1, %ymm9, %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vdivpd	%ymm6, %ymm9, %ymm9
	vdivpd	%ymm6, %ymm12, %ymm12
	vinsertf128	$1, %xmm8, %ymm4, %ymm13
	vdivpd	%ymm6, %ymm10, %ymm4
	vinsertf128	$1, %xmm5, %ymm0, %ymm15
	vdivpd	%ymm6, %ymm11, %ymm5
	vcvtps2pd	%xmm8, %ymm8
	vcvtpd2ps	%ymm5, %xmm11
	vcvtpd2ps	%ymm4, %xmm4
	vcvtpd2ps	%ymm12, %xmm5
	vinsertf128	$1, %xmm4, %ymm11, %ymm2
	vcvtpd2ps	%ymm9, %xmm9
	vinsertf128	$1, %xmm9, %ymm5, %ymm7
	vcvtps2pd	%xmm9, %ymm10
	vcvtps2pd	%xmm11, %ymm9
	vcvtps2pd	%xmm4, %ymm11
	vcmpltps	%ymm2, %ymm13, %ymm12
	vmovups	%ymm13, 208(%rsp)
	vmovups	%ymm2, 272(%rsp)
	vextractf128	$1, %ymm12, %xmm4
	vpmovsxdq	%xmm4, %ymm4
	vblendvpd	%ymm4, %ymm11, %ymm8, %ymm4
	vcmpltps	%ymm13, %ymm2, %ymm13
	vextractf128	$1, %ymm13, %xmm14
	vpmovsxdq	%xmm14, %ymm14
	vblendvpd	%ymm14, %ymm11, %ymm8, %ymm8
	vmovupd	%ymm7, 240(%rsp)
	vmovupd	%ymm15, 176(%rsp)
	vcmpltps	%ymm7, %ymm15, %ymm14
	vextractf128	$1, %ymm14, %xmm11
	vpmovsxdq	%xmm11, %ymm2
	vpmovsxdq	%xmm12, %ymm11
	vblendvpd	%ymm11, %ymm9, %ymm3, %ymm11
	vblendvpd	%ymm2, %ymm10, %ymm1, %ymm12
	vpmovsxdq	%xmm13, %ymm2
	vblendvpd	%ymm2, %ymm9, %ymm3, %ymm3
	vcmpltps	%ymm15, %ymm7, %ymm2
	vextractf128	$1, %ymm2, %xmm9
	vpmovsxdq	%xmm9, %ymm9
	vblendvpd	%ymm9, %ymm10, %ymm1, %ymm9
	vpmovzxbd	8(%rdi,%rbx), %ymm1
	vpmovzxbd	(%rdi,%rbx), %ymm10
	vcvtps2pd	%xmm0, %ymm0
	vcvtps2pd	%xmm5, %ymm5
	vpmovsxdq	%xmm14, %ymm13
	vblendvpd	%ymm13, %ymm5, %ymm0, %ymm13
	vpmovsxdq	%xmm2, %ymm2
	vblendvpd	%ymm2, %ymm5, %ymm0, %ymm0
	vcvtdq2pd	%xmm10, %ymm2
	vcvtdq2pd	%xmm1, %ymm5
	vextracti128	$1, %ymm1, %xmm1
	vcvtdq2pd	%xmm1, %ymm1
	vdivpd	%ymm6, %ymm1, %ymm1
	vdivpd	%ymm6, %ymm5, %ymm5
	vextracti128	$1, %ymm10, %xmm10
	vdivpd	%ymm6, %ymm2, %ymm2
	vcvtdq2pd	%xmm10, %ymm10
	vcvtpd2ps	%ymm2, %xmm2
	vcvtps2pd	%xmm2, %ymm14
	vmaxpd	%ymm14, %ymm13, %ymm13
	vminpd	%ymm14, %ymm0, %ymm0
	vdivpd	%ymm6, %ymm10, %ymm10
	vcvtpd2ps	%ymm10, %xmm10
	vcvtpd2ps	%ymm5, %xmm5
	vcvtpd2ps	%ymm1, %xmm1
	vaddpd	%ymm0, %ymm13, %ymm0
	vinsertf128	$1, %xmm1, %ymm5, %ymm6
	vmovupd	%ymm6, 144(%rsp)
	vcvtps2pd	%xmm1, %ymm13
	vcvtps2pd	%xmm5, %ymm5
	vinsertf128	$1, %xmm10, %ymm2, %ymm1
	vmovupd	%ymm1, 112(%rsp)
	vcvtps2pd	%xmm10, %ymm2
	vmaxpd	%ymm2, %ymm12, %ymm10
	vmaxpd	%ymm5, %ymm11, %ymm11
	vmaxpd	%ymm13, %ymm4, %ymm4
	vminpd	%ymm2, %ymm9, %ymm2
	vaddpd	%ymm2, %ymm10, %ymm2
	vminpd	%ymm5, %ymm3, %ymm3
	vaddpd	%ymm3, %ymm11, %ymm3
	vminpd	%ymm13, %ymm8, %ymm5
	vaddpd	%ymm5, %ymm4, %ymm4
	vcvtpd2ps	%ymm0, %xmm0
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm3, %xmm3
	vcvtpd2ps	%ymm4, %xmm4
	vinsertf128	$1, %xmm2, %ymm0, %ymm5
	vinsertf128	$1, %xmm4, %ymm3, %ymm8
	vbroadcastss	.LCPI0_1(%rip), %ymm1
	vsubps	%ymm8, %ymm1, %ymm0
	vsubps	%ymm5, %ymm1, %ymm2
	vbroadcastss	.LCPI0_2(%rip), %ymm15
	vmulps	%ymm2, %ymm15, %ymm2
	vmulps	%ymm0, %ymm15, %ymm0
	vbroadcastss	.LCPI0_3(%rip), %ymm13
	vaddps	%ymm2, %ymm13, %ymm2
	vextractf128	$1, %ymm2, %xmm3
	vcvtps2pd	%xmm3, %ymm3
	vcvtps2pd	%xmm2, %ymm2
	vaddps	%ymm0, %ymm13, %ymm0
	vextractf128	$1, %ymm0, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vcvtps2pd	%xmm0, %ymm0
	vxorpd	%xmm6, %xmm6, %xmm6
	vcmpltpd	%ymm0, %ymm6, %ymm9
	vcmpltpd	%ymm4, %ymm6, %ymm10
	vcmpltpd	%ymm2, %ymm6, %ymm11
	vcmpltpd	%ymm3, %ymm6, %ymm12
	vandpd	%ymm3, %ymm12, %ymm3
	vandpd	%ymm2, %ymm11, %ymm2
	vandpd	%ymm4, %ymm10, %ymm4
	vandpd	%ymm0, %ymm9, %ymm0
	vbroadcastsd	.LCPI0_4(%rip), %ymm7
	vminpd	%ymm7, %ymm0, %ymm0
	vminpd	%ymm7, %ymm4, %ymm4
	vminpd	%ymm7, %ymm2, %ymm2
	vminpd	%ymm7, %ymm3, %ymm3
	vbroadcastsd	.LCPI0_5(%rip), %ymm1
	vmulpd	%ymm1, %ymm3, %ymm3
	vmulpd	%ymm1, %ymm2, %ymm2
	vmulpd	%ymm1, %ymm4, %ymm4
	vmulpd	%ymm1, %ymm0, %ymm0
	vcvtpd2ps	%ymm0, %xmm0
	vcvtpd2ps	%ymm4, %xmm4
	vcvtpd2ps	%ymm2, %xmm2
	vinsertf128	$1, %xmm4, %ymm0, %ymm0
	vmovupd	%ymm0, 80(%rsp)
	vcvtpd2ps	%ymm3, %xmm3
	vinsertf128	$1, %xmm3, %ymm2, %ymm3
	vbroadcastss	.LCPI0_6(%rip), %ymm1
	vaddps	%ymm1, %ymm8, %ymm2
	vaddps	%ymm1, %ymm5, %ymm4
	vmulps	%ymm4, %ymm15, %ymm4
	vmulps	%ymm2, %ymm15, %ymm2
	vmovaps	%ymm13, %ymm0
	vaddps	%ymm4, %ymm13, %ymm4
	vextractf128	$1, %ymm4, %xmm9
	vcvtps2pd	%xmm9, %ymm9
	vaddps	%ymm2, %ymm13, %ymm2
	vcvtps2pd	%xmm4, %ymm10
	vextractf128	$1, %ymm2, %xmm4
	vcvtps2pd	%xmm4, %ymm11
	vcvtps2pd	%xmm2, %ymm2
	vcmpltpd	%ymm2, %ymm6, %ymm12
	vcmpltpd	%ymm9, %ymm6, %ymm4
	vandpd	%ymm4, %ymm9, %ymm4
	vcmpltpd	%ymm10, %ymm6, %ymm9
	vandpd	%ymm10, %ymm9, %ymm10
	vcmpltpd	%ymm11, %ymm6, %ymm9
	vandpd	%ymm11, %ymm9, %ymm11
	vandpd	%ymm2, %ymm12, %ymm9
	vbroadcastss	.LCPI0_7(%rip), %ymm14
	vsubps	%ymm5, %ymm14, %ymm2
	vaddps	%ymm1, %ymm2, %ymm2
	vmulps	%ymm2, %ymm15, %ymm2
	vaddps	%ymm2, %ymm13, %ymm2
	vextractf128	$1, %ymm2, %xmm12
	vcvtps2pd	%xmm12, %ymm12
	vcmpltpd	%ymm12, %ymm6, %ymm13
	vandpd	%ymm12, %ymm13, %ymm12
	vcvtps2pd	%xmm2, %ymm2
	vcmpltpd	%ymm2, %ymm6, %ymm13
	vandpd	%ymm2, %ymm13, %ymm2
	vsubps	%ymm8, %ymm14, %ymm13
	vaddps	%ymm1, %ymm13, %ymm13
	vmulps	%ymm15, %ymm13, %ymm13
	vaddps	%ymm0, %ymm13, %ymm13
	vextractf128	$1, %ymm13, %xmm14
	vcvtps2pd	%xmm14, %ymm14
	vcmpltpd	%ymm14, %ymm6, %ymm1
	vandpd	%ymm1, %ymm14, %ymm1
	vcvtps2pd	%xmm13, %ymm13
	vcmpltpd	%ymm13, %ymm6, %ymm14
	vandpd	%ymm13, %ymm14, %ymm13
	vminpd	%ymm7, %ymm9, %ymm9
	vminpd	%ymm7, %ymm13, %ymm13
	vmulpd	%ymm13, %ymm9, %ymm9
	vminpd	%ymm7, %ymm11, %ymm11
	vminpd	%ymm7, %ymm1, %ymm1
	vmulpd	%ymm1, %ymm11, %ymm1
	vminpd	%ymm7, %ymm10, %ymm10
	vminpd	%ymm7, %ymm2, %ymm2
	vmulpd	%ymm2, %ymm10, %ymm2
	vminpd	%ymm7, %ymm4, %ymm4
	vminpd	%ymm7, %ymm12, %ymm10
	vmulpd	%ymm4, %ymm10, %ymm4
	vcvtpd2ps	%ymm9, %xmm9
	vcvtpd2ps	%ymm1, %xmm1
	vcvtpd2ps	%ymm2, %xmm2
	vinsertf128	$1, %xmm1, %ymm9, %ymm1
	vcvtpd2ps	%ymm4, %xmm4
	vinsertf128	$1, %xmm4, %ymm2, %ymm2
	vbroadcastss	.LCPI0_8(%rip), %ymm4
	vmulps	%ymm4, %ymm2, %ymm10
	vmulps	%ymm4, %ymm1, %ymm4
	vbroadcastss	.LCPI0_1(%rip), %ymm2
	vaddps	%ymm2, %ymm5, %ymm1
	vaddps	%ymm2, %ymm8, %ymm2
	vbroadcastss	.LCPI0_9(%rip), %ymm5
	vaddps	%ymm5, %ymm2, %ymm2
	vaddps	%ymm5, %ymm1, %ymm1
	vmulps	%ymm1, %ymm15, %ymm1
	vmulps	%ymm2, %ymm15, %ymm2
	vaddps	%ymm0, %ymm1, %ymm1
	vextractf128	$1, %ymm1, %xmm5
	vcvtps2pd	%xmm5, %ymm5
	vaddps	%ymm0, %ymm2, %ymm2
	vcvtps2pd	%xmm1, %ymm1
	vextractf128	$1, %ymm2, %xmm8
	vcvtps2pd	%xmm8, %ymm8
	vcvtps2pd	%xmm2, %ymm2
	vcmpltpd	%ymm5, %ymm6, %ymm9
	vandpd	%ymm5, %ymm9, %ymm5
	vcmpltpd	%ymm1, %ymm6, %ymm9
	vandpd	%ymm1, %ymm9, %ymm1
	vcmpltpd	%ymm8, %ymm6, %ymm9
	vandpd	%ymm8, %ymm9, %ymm8
	vcmpltpd	%ymm2, %ymm6, %ymm9
	vandpd	%ymm2, %ymm9, %ymm2
	vminpd	%ymm7, %ymm2, %ymm2
	vminpd	%ymm7, %ymm8, %ymm8
	vminpd	%ymm7, %ymm1, %ymm1
	vminpd	%ymm7, %ymm5, %ymm5
	vbroadcastsd	.LCPI0_5(%rip), %ymm0
	vmulpd	%ymm0, %ymm5, %ymm5
	vmulpd	%ymm0, %ymm1, %ymm1
	vmulpd	%ymm0, %ymm8, %ymm8
	vmulpd	%ymm0, %ymm2, %ymm2
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm8, %xmm8
	vcvtpd2ps	%ymm1, %xmm1
	vcvtpd2ps	%ymm5, %xmm9
	vinsertf128	$1, %xmm8, %ymm2, %ymm5
	vinsertf128	$1, %xmm9, %ymm1, %ymm8
	vmovups	48(%rsp), %ymm2
	vmulps	%ymm3, %ymm2, %ymm1
	vaddps	112(%rsp), %ymm1, %ymm1
	vmovups	80(%rsp), %ymm0
	vmulps	%ymm0, %ymm2, %ymm2
	vaddps	144(%rsp), %ymm2, %ymm2
	vmovups	16(%rsp), %ymm11
	vmulps	%ymm4, %ymm11, %ymm9
	vaddps	%ymm2, %ymm9, %ymm2
	vmulps	%ymm10, %ymm11, %ymm9
	vaddps	%ymm1, %ymm9, %ymm1
	vmovups	528(%rsp), %ymm11
	vmulps	%ymm8, %ymm11, %ymm9
	vaddps	%ymm1, %ymm9, %ymm1
	vmulps	%ymm5, %ymm11, %ymm9
	vextractf128	$1, %ymm1, %xmm11
	vcvtps2pd	%xmm11, %ymm11
	vaddps	%ymm2, %ymm9, %ymm2
	vcvtps2pd	%xmm1, %ymm1
	vextractf128	$1, %ymm2, %xmm9
	vcvtps2pd	%xmm9, %ymm9
	vcvtps2pd	%xmm2, %ymm2
	vcmpltpd	%ymm11, %ymm6, %ymm12
	vandpd	%ymm11, %ymm12, %ymm11
	vcmpltpd	%ymm9, %ymm6, %ymm12
	vandpd	%ymm9, %ymm12, %ymm9
	vcmpltpd	%ymm2, %ymm6, %ymm12
	vandpd	%ymm2, %ymm12, %ymm2
	vcmpltpd	%ymm1, %ymm6, %ymm12
	vminpd	%ymm7, %ymm2, %ymm2
	vminpd	%ymm7, %ymm9, %ymm9
	vbroadcastsd	.LCPI0_0(%rip), %ymm15
	vmulpd	%ymm15, %ymm9, %ymm9
	vmulpd	%ymm2, %ymm15, %ymm2
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm9, %xmm9
	vandpd	%ymm1, %ymm12, %ymm1
	vinsertf128	$1, %xmm9, %ymm2, %ymm2
	vminpd	%ymm7, %ymm1, %ymm1
	vminpd	%ymm7, %ymm11, %ymm9
	vmulpd	%ymm15, %ymm9, %ymm9
	vmulpd	%ymm1, %ymm15, %ymm1
	vcvtpd2ps	%ymm1, %xmm1
	vcvtpd2ps	%ymm9, %xmm9
	vinsertf128	$1, %xmm9, %ymm1, %ymm1
	vbroadcastss	.LCPI0_10(%rip), %ymm13
	vaddps	%ymm1, %ymm13, %ymm1
	vaddps	%ymm2, %ymm13, %ymm2
	vmovups	304(%rsp), %ymm14
	vandps	%ymm2, %ymm14, %ymm2
	vandps	%ymm1, %ymm14, %ymm1
	vpackusdw	%ymm2, %ymm1, %ymm1
	vextracti128	$1, %ymm1, %xmm2
	vpackuswb	%xmm2, %xmm1, %xmm1
	vpshufd	$216, %xmm1, %xmm1
	vmovdqu	%xmm1, (%r9,%rbx)
	vmovups	496(%rsp), %ymm2
	vmulps	%ymm3, %ymm2, %ymm1
	vmulps	%ymm0, %ymm2, %ymm2
	vaddps	208(%rsp), %ymm2, %ymm2
	vaddps	176(%rsp), %ymm1, %ymm1
	vmovups	464(%rsp), %ymm11
	vmulps	%ymm4, %ymm11, %ymm9
	vaddps	%ymm2, %ymm9, %ymm2
	vmulps	%ymm10, %ymm11, %ymm9
	vaddps	%ymm1, %ymm9, %ymm1
	vmovups	432(%rsp), %ymm11
	vmulps	%ymm8, %ymm11, %ymm9
	vaddps	%ymm1, %ymm9, %ymm1
	vmulps	%ymm5, %ymm11, %ymm9
	vextractf128	$1, %ymm1, %xmm11
	vcvtps2pd	%xmm11, %ymm11
	vcvtps2pd	%xmm1, %ymm1
	vaddps	%ymm2, %ymm9, %ymm2
	vextractf128	$1, %ymm2, %xmm9
	vcvtps2pd	%xmm9, %ymm9
	vcvtps2pd	%xmm2, %ymm2
	vcmpltpd	%ymm11, %ymm6, %ymm12
	vandpd	%ymm11, %ymm12, %ymm11
	vcmpltpd	%ymm1, %ymm6, %ymm12
	vandpd	%ymm1, %ymm12, %ymm1
	vcmpltpd	%ymm9, %ymm6, %ymm12
	vandpd	%ymm9, %ymm12, %ymm9
	vcmpltpd	%ymm2, %ymm6, %ymm12
	vandpd	%ymm2, %ymm12, %ymm2
	vminpd	%ymm7, %ymm2, %ymm2
	vminpd	%ymm7, %ymm9, %ymm9
	vmulpd	%ymm15, %ymm9, %ymm9
	vmulpd	%ymm2, %ymm15, %ymm2
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm9, %xmm9
	vinsertf128	$1, %xmm9, %ymm2, %ymm2
	vminpd	%ymm7, %ymm1, %ymm1
	vminpd	%ymm7, %ymm11, %ymm9
	vmulpd	%ymm1, %ymm15, %ymm1
	vcvtpd2ps	%ymm1, %xmm1
	vmulpd	%ymm15, %ymm9, %ymm9
	vcvtpd2ps	%ymm9, %xmm9
	vinsertf128	$1, %xmm9, %ymm1, %ymm1
	vaddps	%ymm1, %ymm13, %ymm1
	vaddps	%ymm2, %ymm13, %ymm2
	vandps	%ymm2, %ymm14, %ymm2
	vandps	%ymm1, %ymm14, %ymm1
	vpackusdw	%ymm2, %ymm1, %ymm1
	vextracti128	$1, %ymm1, %xmm2
	vpackuswb	%xmm2, %xmm1, %xmm1
	vmovups	400(%rsp), %ymm2
	vmulps	%ymm0, %ymm2, %ymm0
	vaddps	272(%rsp), %ymm0, %ymm0
	vmulps	%ymm3, %ymm2, %ymm2
	vaddps	240(%rsp), %ymm2, %ymm2
	vmovups	368(%rsp), %ymm9
	vmulps	%ymm4, %ymm9, %ymm3
	vaddps	%ymm3, %ymm0, %ymm0
	vmulps	%ymm10, %ymm9, %ymm3
	vaddps	%ymm3, %ymm2, %ymm2
	vpshufd	$216, %xmm1, %xmm1
	vmovups	336(%rsp), %ymm4
	vmulps	%ymm4, %ymm8, %ymm3
	vaddps	%ymm2, %ymm3, %ymm2
	vmulps	%ymm5, %ymm4, %ymm3
	vextractf128	$1, %ymm2, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vcvtps2pd	%xmm2, %ymm2
	vaddps	%ymm0, %ymm3, %ymm0
	vextractf128	$1, %ymm0, %xmm3
	vcvtps2pd	%xmm3, %ymm3
	vmovdqu	%xmm1, (%rcx,%rbx)
	vcvtps2pd	%xmm0, %ymm0
	vcmpltpd	%ymm4, %ymm6, %ymm1
	vandpd	%ymm4, %ymm1, %ymm1
	vcmpltpd	%ymm2, %ymm6, %ymm4
	vandpd	%ymm2, %ymm4, %ymm2
	vcmpltpd	%ymm3, %ymm6, %ymm4
	vandpd	%ymm3, %ymm4, %ymm3
	vcmpltpd	%ymm0, %ymm6, %ymm4
	vandpd	%ymm0, %ymm4, %ymm0
	vminpd	%ymm7, %ymm0, %ymm0
	vminpd	%ymm7, %ymm3, %ymm3
	vmulpd	%ymm0, %ymm15, %ymm0
	vcvtpd2ps	%ymm0, %xmm0
	vmulpd	%ymm3, %ymm15, %ymm3
	vcvtpd2ps	%ymm3, %xmm3
	vinsertf128	$1, %xmm3, %ymm0, %ymm0
	vminpd	%ymm7, %ymm2, %ymm2
	vminpd	%ymm7, %ymm1, %ymm1
	vmulpd	%ymm1, %ymm15, %ymm1
	vmulpd	%ymm2, %ymm15, %ymm2
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm2, %ymm1
	vaddps	%ymm1, %ymm13, %ymm1
	vaddps	%ymm0, %ymm13, %ymm0
	vandps	%ymm0, %ymm14, %ymm0
	vandps	%ymm1, %ymm14, %ymm1
	vpackusdw	%ymm0, %ymm1, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpackuswb	%xmm1, %xmm0, %xmm0
	vpshufd	$216, %xmm0, %xmm0
	vmovdqu	%xmm0, (%rax,%rbx)
	addq	$16, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_6
	cmpq	%r10, %rsi
	vmovdqa	-128(%rsp), %xmm15
	vmovapd	-32(%rsp), %xmm2
	vmovapd	-48(%rsp), %xmm3
	vmovapd	-64(%rsp), %xmm4
	vmovaps	-80(%rsp), %xmm5
	vmovapd	-96(%rsp), %xmm6
	vmovapd	-112(%rsp), %xmm7
	je	.LBB0_14
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%r10, %rbx
	addq	$12, %r11
	movq	%r11, %r10
	andq	%rsi, %r10
	vbroadcastss	(%rsp), %xmm0
	vmovaps	%xmm0, 272(%rsp)
	vbroadcastss	-16(%rsp), %xmm0
	vmovaps	%xmm0, 240(%rsp)
	vpbroadcastd	%xmm15, %xmm0
	vmovdqa	%xmm0, 208(%rsp)
	vbroadcastss	%xmm2, %xmm0
	vmovapd	%xmm0, 176(%rsp)
	vbroadcastss	%xmm3, %xmm0
	vmovapd	%xmm0, 144(%rsp)
	vbroadcastss	%xmm4, %xmm0
	vmovapd	%xmm0, 112(%rsp)
	vbroadcastss	%xmm5, %xmm0
	vmovaps	%xmm0, 80(%rsp)
	vbroadcastss	%xmm6, %xmm0
	vmovapd	%xmm0, 48(%rsp)
	vbroadcastss	%xmm7, %xmm0
	vmovapd	%xmm0, 16(%rsp)
	vbroadcastsd	.LCPI0_0(%rip), %ymm9
	vbroadcastss	.LCPI0_2(%rip), %xmm11
	vbroadcastss	.LCPI0_3(%rip), %xmm12
	vxorps	%xmm13, %xmm13, %xmm13
	vbroadcastsd	.LCPI0_4(%rip), %ymm14
	vmovd	.LCPI0_15(%rip), %xmm2
	vbroadcastss	.LCPI0_1(%rip), %xmm15
	.p2align	4
.LBB0_10:
	vpmovzxbd	(%rdi,%rbx), %xmm3
	vcvtdq2pd	%xmm3, %ymm3
	vdivpd	%ymm9, %ymm3, %ymm3
	vcvtpd2ps	%ymm3, %xmm5
	vpmovzxbd	(%rdx,%rbx), %xmm3
	vcvtdq2pd	%xmm3, %ymm3
	vdivpd	%ymm9, %ymm3, %ymm3
	vcvtpd2ps	%ymm3, %xmm4
	vcvtps2pd	%xmm4, %ymm6
	vpmovzxbd	(%r8,%rbx), %xmm3
	vcvtdq2pd	%xmm3, %ymm3
	vdivpd	%ymm9, %ymm3, %ymm3
	vcvtpd2ps	%ymm3, %xmm3
	vcvtps2pd	%xmm3, %ymm7
	vcmpltps	%xmm3, %xmm4, %xmm10
	vpmovsxdq	%xmm10, %ymm10
	vblendvpd	%ymm10, %ymm7, %ymm6, %ymm10
	vcmpltps	%xmm4, %xmm3, %xmm8
	vpmovsxdq	%xmm8, %ymm8
	vblendvpd	%ymm8, %ymm7, %ymm6, %ymm6
	vcvtps2pd	%xmm5, %ymm7
	vmaxpd	%ymm7, %ymm10, %ymm8
	vminpd	%ymm7, %ymm6, %ymm6
	vaddpd	%ymm6, %ymm8, %ymm6
	vcvtpd2ps	%ymm6, %xmm7
	vsubps	%xmm7, %xmm15, %xmm6
	vmulps	%xmm6, %xmm11, %xmm6
	vaddps	%xmm6, %xmm12, %xmm6
	vcvtps2pd	%xmm6, %ymm6
	vmaxpd	%ymm13, %ymm6, %ymm6
	vminpd	%ymm14, %ymm6, %ymm6
	vbroadcastsd	.LCPI0_5(%rip), %ymm0
	vmulpd	%ymm0, %ymm6, %ymm6
	vcvtpd2ps	%ymm6, %xmm6
	vbroadcastss	.LCPI0_6(%rip), %xmm1
	vaddps	%xmm1, %xmm7, %xmm8
	vmulps	%xmm11, %xmm8, %xmm8
	vaddps	%xmm12, %xmm8, %xmm8
	vcvtps2pd	%xmm8, %ymm8
	vmaxpd	%ymm13, %ymm8, %ymm8
	vbroadcastss	.LCPI0_7(%rip), %xmm10
	vsubps	%xmm7, %xmm10, %xmm10
	vaddps	%xmm1, %xmm10, %xmm10
	vmulps	%xmm11, %xmm10, %xmm10
	vaddps	%xmm12, %xmm10, %xmm10
	vcvtps2pd	%xmm10, %ymm10
	vminpd	%ymm14, %ymm8, %ymm8
	vmaxpd	%ymm13, %ymm10, %ymm10
	vminpd	%ymm14, %ymm10, %ymm10
	vmulpd	%ymm10, %ymm8, %ymm8
	vcvtpd2ps	%ymm8, %xmm8
	vaddps	%xmm7, %xmm15, %xmm7
	vbroadcastss	.LCPI0_9(%rip), %xmm1
	vaddps	%xmm1, %xmm7, %xmm7
	vmulps	%xmm7, %xmm11, %xmm7
	vaddps	%xmm7, %xmm12, %xmm7
	vcvtps2pd	%xmm7, %ymm10
	vbroadcastss	.LCPI0_8(%rip), %xmm1
	vmulps	%xmm1, %xmm8, %xmm7
	vmaxpd	%ymm13, %ymm10, %ymm8
	vminpd	%ymm14, %ymm8, %ymm8
	vmulpd	%ymm0, %ymm8, %ymm8
	vcvtpd2ps	%ymm8, %xmm10
	vmulps	272(%rsp), %xmm6, %xmm8
	vaddps	%xmm5, %xmm8, %xmm5
	vmulps	240(%rsp), %xmm7, %xmm8
	vaddps	%xmm5, %xmm8, %xmm5
	vmulps	208(%rsp), %xmm10, %xmm8
	vaddps	%xmm5, %xmm8, %xmm5
	vcvtps2pd	%xmm5, %ymm5
	vmaxpd	%ymm13, %ymm5, %ymm5
	vminpd	%ymm14, %ymm5, %ymm5
	vmulpd	%ymm5, %ymm9, %ymm5
	vcvtpd2ps	%ymm5, %xmm5
	vbroadcastss	.LCPI0_10(%rip), %xmm0
	vaddps	%xmm0, %xmm5, %xmm5
	vpshufb	%xmm2, %xmm5, %xmm5
	vmovd	%xmm5, (%r9,%rbx)
	vmulps	176(%rsp), %xmm6, %xmm5
	vaddps	%xmm4, %xmm5, %xmm4
	vmulps	144(%rsp), %xmm7, %xmm5
	vaddps	%xmm5, %xmm4, %xmm4
	vmulps	112(%rsp), %xmm10, %xmm5
	vaddps	%xmm4, %xmm5, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vmaxpd	%ymm13, %ymm4, %ymm4
	vminpd	%ymm14, %ymm4, %ymm4
	vmulpd	%ymm4, %ymm9, %ymm4
	vcvtpd2ps	%ymm4, %xmm4
	vaddps	%xmm0, %xmm4, %xmm4
	vpshufb	%xmm2, %xmm4, %xmm4
	vmovd	%xmm4, (%rcx,%rbx)
	vmulps	80(%rsp), %xmm6, %xmm4
	vaddps	%xmm3, %xmm4, %xmm3
	vmulps	48(%rsp), %xmm7, %xmm4
	vaddps	%xmm4, %xmm3, %xmm3
	vmulps	16(%rsp), %xmm10, %xmm4
	vaddps	%xmm3, %xmm4, %xmm3
	vcvtps2pd	%xmm3, %ymm3
	vmaxpd	%ymm13, %ymm3, %ymm3
	vminpd	%ymm14, %ymm3, %ymm3
	vmulpd	%ymm3, %ymm9, %ymm3
	vcvtpd2ps	%ymm3, %xmm3
	vaddps	%xmm0, %xmm3, %xmm3
	vpshufb	%xmm2, %xmm3, %xmm3
	vmovd	%xmm3, (%rax,%rbx)
	addq	$4, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_10
	cmpq	%r10, %rsi
	vmovdqa	-128(%rsp), %xmm15
	je	.LBB0_14
.LBB0_12:
	vmovsd	.LCPI0_0(%rip), %xmm0
	vmovss	.LCPI0_1(%rip), %xmm2
	vmovss	.LCPI0_2(%rip), %xmm3
	vmovss	.LCPI0_3(%rip), %xmm4
	vxorps	%xmm5, %xmm5, %xmm5
	vmovsd	.LCPI0_4(%rip), %xmm6
	vmovsd	.LCPI0_5(%rip), %xmm7
	vmovss	.LCPI0_10(%rip), %xmm1
	.p2align	4
.LBB0_13:
	movzbl	(%rdi,%r10), %r11d
	vxorps	%xmm11, %xmm11, %xmm11
	vcvtsi2sd	%r11d, %xmm11, %xmm8
	vdivsd	%xmm0, %xmm8, %xmm8
	vcvtsd2ss	%xmm8, %xmm8, %xmm10
	vcvtss2sd	%xmm10, %xmm10, %xmm11
	movzbl	(%rdx,%r10), %r11d
	vmovd	%r11d, %xmm8
	vpinsrb	$4, (%r8,%r10), %xmm8, %xmm8
	vcvtdq2pd	%xmm8, %xmm8
	vdivpd	.LCPI0_13(%rip), %xmm8, %xmm8
	vcvtpd2ps	%xmm8, %xmm9
	vcvtss2sd	%xmm9, %xmm9, %xmm12
	vmovshdup	%xmm9, %xmm8
	vcvtss2sd	%xmm8, %xmm8, %xmm13
	vshufps	$225, %xmm9, %xmm9, %xmm14
	vcmpltps	%xmm9, %xmm14, %xmm14
	vshufps	$80, %xmm14, %xmm14, %xmm14
	vmovddup	%xmm13, %xmm13
	vmovddup	%xmm12, %xmm12
	vblendvpd	%xmm14, %xmm13, %xmm12, %xmm12
	vmovddup	%xmm11, %xmm11
	vblendpd	$1, %xmm11, %xmm12, %xmm13
	vunpcklpd	%xmm11, %xmm12, %xmm14
	vcmpltpd	%xmm13, %xmm14, %xmm13
	vblendvpd	%xmm13, %xmm12, %xmm11, %xmm11
	vshufpd	$1, %xmm11, %xmm11, %xmm12
	vaddsd	%xmm11, %xmm12, %xmm11
	vcvtsd2ss	%xmm11, %xmm11, %xmm12
	vsubss	%xmm12, %xmm2, %xmm11
	vmulss	%xmm3, %xmm11, %xmm11
	vaddss	%xmm4, %xmm11, %xmm11
	vcvtss2sd	%xmm11, %xmm11, %xmm11
	vmaxsd	%xmm5, %xmm11, %xmm11
	vminsd	%xmm6, %xmm11, %xmm11
	vmulsd	%xmm7, %xmm11, %xmm11
	vcvtsd2ss	%xmm11, %xmm11, %xmm11
	vmovss	.LCPI0_7(%rip), %xmm13
	vsubss	%xmm12, %xmm13, %xmm13
	vinsertps	$16, %xmm13, %xmm12, %xmm13
	vbroadcastss	.LCPI0_6(%rip), %xmm14
	vaddps	%xmm14, %xmm13, %xmm13
	vbroadcastss	.LCPI0_2(%rip), %xmm14
	vmulps	%xmm14, %xmm13, %xmm13
	vbroadcastss	.LCPI0_3(%rip), %xmm14
	vaddps	%xmm14, %xmm13, %xmm13
	vcvtps2pd	%xmm13, %xmm13
	vxorps	%xmm14, %xmm14, %xmm14
	vmaxpd	%xmm14, %xmm13, %xmm13
	vminpd	.LCPI0_14(%rip), %xmm13, %xmm13
	vshufpd	$1, %xmm13, %xmm13, %xmm14
	vmulsd	%xmm14, %xmm13, %xmm13
	vcvtsd2ss	%xmm13, %xmm13, %xmm13
	vaddss	%xmm2, %xmm12, %xmm12
	vaddss	.LCPI0_9(%rip), %xmm12, %xmm12
	vmulss	%xmm3, %xmm12, %xmm12
	vaddss	%xmm4, %xmm12, %xmm12
	vcvtss2sd	%xmm12, %xmm12, %xmm14
	vmulss	.LCPI0_8(%rip), %xmm13, %xmm12
	vmaxsd	%xmm5, %xmm14, %xmm13
	vminsd	%xmm6, %xmm13, %xmm13
	vmulsd	%xmm7, %xmm13, %xmm13
	vcvtsd2ss	%xmm13, %xmm13, %xmm13
	vmulss	(%rsp), %xmm11, %xmm14
	vaddss	%xmm10, %xmm14, %xmm10
	vmulss	-16(%rsp), %xmm12, %xmm14
	vaddss	%xmm14, %xmm10, %xmm10
	vmulss	%xmm13, %xmm15, %xmm14
	vaddss	%xmm10, %xmm14, %xmm10
	vcvtss2sd	%xmm10, %xmm10, %xmm10
	vmaxsd	%xmm5, %xmm10, %xmm10
	vminsd	%xmm6, %xmm10, %xmm10
	vmulsd	%xmm0, %xmm10, %xmm10
	vcvtsd2ss	%xmm10, %xmm10, %xmm10
	vaddss	%xmm1, %xmm10, %xmm10
	vmovd	%xmm10, %r11d
	vmulss	-32(%rsp), %xmm11, %xmm10
	vaddss	%xmm9, %xmm10, %xmm9
	vmulss	-48(%rsp), %xmm12, %xmm10
	vaddss	%xmm10, %xmm9, %xmm9
	vmulss	-64(%rsp), %xmm13, %xmm10
	vaddss	%xmm9, %xmm10, %xmm9
	vmulss	-80(%rsp), %xmm11, %xmm10
	vaddss	%xmm8, %xmm10, %xmm8
	vmulss	-96(%rsp), %xmm12, %xmm10
	vaddss	%xmm10, %xmm8, %xmm8
	vmulss	-112(%rsp), %xmm13, %xmm10
	vaddss	%xmm8, %xmm10, %xmm8
	vcvtss2sd	%xmm9, %xmm9, %xmm9
	vmaxsd	%xmm5, %xmm9, %xmm9
	vminsd	%xmm6, %xmm9, %xmm9
	vmulsd	%xmm0, %xmm9, %xmm9
	vcvtsd2ss	%xmm9, %xmm9, %xmm9
	vaddss	%xmm1, %xmm9, %xmm9
	vcvtss2sd	%xmm8, %xmm8, %xmm8
	vmaxsd	%xmm5, %xmm8, %xmm8
	vminsd	%xmm6, %xmm8, %xmm8
	vmulsd	%xmm0, %xmm8, %xmm8
	vcvtsd2ss	%xmm8, %xmm8, %xmm8
	vmovd	%xmm9, %ebx
	vaddss	%xmm1, %xmm8, %xmm8
	vmovd	%xmm8, %ebp
	movb	%r11b, (%r9,%r10)
	movb	%bl, (%rcx,%r10)
	movb	%bpl, (%rax,%r10)
	incq	%r10
	cmpq	%r10, %rsi
	jne	.LBB0_13
.LBB0_14:
	addq	$568, %rsp
	popq	%rbx
	popq	%rbp
.LBB0_15:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_colorbalance_avx2, .Lfunc_end0-ouro_colorbalance_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
