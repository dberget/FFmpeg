/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	0x406fe00000000000
.LCPI0_3:
	.quad	0x3ff0000000000000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_1:
	.long	0x437f0000
.LCPI0_2:
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_4:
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
.LCPI0_5:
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
	.globl	ouro_dsrow_avx2
	.p2align	4
	.type	ouro_dsrow_avx2,@function
ouro_dsrow_avx2:
	testq	%rsi, %rsi
	je	.LBB0_15
	subq	$216, %rsp
	movq	240(%rsp), %rax
	movq	224(%rsp), %rcx
	vmovsd	(%rcx), %xmm15
	vmovsd	8(%rcx), %xmm0
	vshufps	$225, %xmm0, %xmm0, %xmm0
	vcvtps2pd	%xmm0, %xmm12
	vmovss	16(%rcx), %xmm0
	vcvtss2sd	%xmm0, %xmm0, %xmm13
	vmovss	20(%rcx), %xmm0
	vcvtss2sd	%xmm0, %xmm0, %xmm14
	xorl	%ecx, %ecx
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%r9d, %r9d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %r10
	vbroadcastsd	%xmm12, %ymm0
	vmovups	%ymm0, -48(%rsp)
	cmpq	$16, %rsi
	vmovups	%ymm12, -80(%rsp)
	vmovaps	%xmm13, -112(%rsp)
	vmovaps	%xmm14, -128(%rsp)
	jae	.LBB0_5
	xorl	%r9d, %r9d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r9
	andq	%r10, %r9
	vmovshdup	%xmm15, %xmm0
	vbroadcastss	%xmm0, %ymm0
	vmovups	%ymm0, 144(%rsp)
	vmovaps	%xmm15, -96(%rsp)
	vbroadcastss	%xmm15, %ymm0
	vmovups	%ymm0, 112(%rsp)
	vpermpd	$85, %ymm12, %ymm0
	vmovups	%ymm0, 80(%rsp)
	vbroadcastsd	%xmm14, %ymm0
	vmovups	%ymm0, 48(%rsp)
	vbroadcastsd	%xmm13, %ymm0
	vmovups	%ymm0, 16(%rsp)
	xorl	%r11d, %r11d
	vpbroadcastd	.LCPI0_2(%rip), %ymm0
	vmovdqu	%ymm0, -16(%rsp)
	vbroadcastsd	.LCPI0_0(%rip), %ymm10
	.p2align	4
.LBB0_6:
	vpmovzxbd	(%rdi,%r11), %ymm0
	vpmovzxbd	8(%rdi,%r11), %ymm1
	vcvtdq2pd	%xmm1, %ymm2
	vextracti128	$1, %ymm1, %xmm1
	vcvtdq2pd	%xmm1, %ymm1
	vcvtdq2pd	%xmm0, %ymm3
	vextracti128	$1, %ymm0, %xmm0
	vcvtdq2pd	%xmm0, %ymm0
	vdivpd	%ymm10, %ymm0, %ymm5
	vdivpd	%ymm10, %ymm3, %ymm3
	vdivpd	%ymm10, %ymm1, %ymm1
	vdivpd	%ymm10, %ymm2, %ymm0
	vcvtpd2ps	%ymm0, %xmm0
	vcvtpd2ps	%ymm1, %xmm1
	vcvtpd2ps	%ymm3, %xmm2
	vpmovzxbd	(%rdx,%r11), %ymm3
	vpmovzxbd	8(%rdx,%r11), %ymm6
	vcvtdq2pd	%xmm6, %ymm7
	vextracti128	$1, %ymm6, %xmm6
	vcvtdq2pd	%xmm6, %ymm6
	vcvtdq2pd	%xmm3, %ymm8
	vextracti128	$1, %ymm3, %xmm3
	vcvtdq2pd	%xmm3, %ymm3
	vdivpd	%ymm10, %ymm3, %ymm3
	vdivpd	%ymm10, %ymm8, %ymm8
	vdivpd	%ymm10, %ymm6, %ymm6
	vdivpd	%ymm10, %ymm7, %ymm7
	vcvtpd2ps	%ymm5, %xmm5
	vcvtpd2ps	%ymm7, %xmm7
	vcvtpd2ps	%ymm6, %xmm15
	vcvtpd2ps	%ymm8, %xmm8
	vpmovzxbd	(%r8,%r11), %ymm6
	vpmovzxbd	8(%r8,%r11), %ymm14
	vcvtdq2pd	%xmm14, %ymm9
	vextracti128	$1, %ymm14, %xmm14
	vcvtdq2pd	%xmm14, %ymm12
	vcvtdq2pd	%xmm6, %ymm14
	vextracti128	$1, %ymm6, %xmm6
	vcvtdq2pd	%xmm6, %ymm6
	vdivpd	%ymm10, %ymm6, %ymm4
	vinsertf128	$1, %xmm1, %ymm0, %ymm6
	vdivpd	%ymm10, %ymm14, %ymm0
	vinsertf128	$1, %xmm5, %ymm2, %ymm14
	vdivpd	%ymm10, %ymm12, %ymm1
	vinsertf128	$1, %xmm15, %ymm7, %ymm7
	vdivpd	%ymm10, %ymm9, %ymm2
	vcvtpd2ps	%ymm3, %xmm3
	vcvtpd2ps	%ymm2, %xmm2
	vinsertf128	$1, %xmm3, %ymm8, %ymm8
	vcvtpd2ps	%ymm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm2, %ymm3
	vmovupd	%ymm3, 176(%rsp)
	vcvtpd2ps	%ymm0, %xmm0
	vcvtpd2ps	%ymm4, %xmm2
	vinsertf128	$1, %xmm2, %ymm0, %ymm5
	vmovups	144(%rsp), %ymm1
	vmulps	%ymm5, %ymm1, %ymm0
	vmulps	%ymm3, %ymm1, %ymm2
	vmovups	112(%rsp), %ymm1
	vmulps	%ymm1, %ymm8, %ymm3
	vaddps	%ymm0, %ymm3, %ymm0
	vmulps	%ymm7, %ymm1, %ymm3
	vaddps	%ymm2, %ymm3, %ymm2
	vsubps	%ymm0, %ymm14, %ymm0
	vsubps	%ymm2, %ymm6, %ymm2
	vcvtps2pd	%xmm2, %ymm3
	vextractf128	$1, %ymm2, %xmm2
	vcvtps2pd	%xmm2, %ymm2
	vcvtps2pd	%xmm0, %ymm4
	vextractf128	$1, %ymm0, %xmm0
	vcvtps2pd	%xmm0, %ymm0
	vxorpd	%xmm11, %xmm11, %xmm11
	vcmpltpd	%ymm0, %ymm11, %ymm9
	vcmpltpd	%ymm4, %ymm11, %ymm12
	vcmpltpd	%ymm2, %ymm11, %ymm1
	vcmpltpd	%ymm3, %ymm11, %ymm15
	vandpd	%ymm3, %ymm15, %ymm15
	vandpd	%ymm2, %ymm1, %ymm2
	vandpd	%ymm4, %ymm12, %ymm3
	vandpd	%ymm0, %ymm9, %ymm0
	vmovupd	80(%rsp), %ymm12
	vmulpd	%ymm0, %ymm12, %ymm1
	vmulpd	%ymm3, %ymm12, %ymm4
	vmulpd	%ymm2, %ymm12, %ymm9
	vmulpd	%ymm12, %ymm15, %ymm12
	vcvtpd2ps	%ymm12, %xmm12
	vcvtpd2ps	%ymm9, %xmm9
	vcvtpd2ps	%ymm4, %xmm4
	vcvtpd2ps	%ymm1, %xmm1
	vinsertf128	$1, %xmm9, %ymm12, %ymm9
	vinsertf128	$1, %xmm1, %ymm4, %ymm1
	vaddps	%ymm1, %ymm14, %ymm1
	vaddps	%ymm6, %ymm9, %ymm4
	vmovupd	48(%rsp), %ymm13
	vmulpd	%ymm2, %ymm13, %ymm6
	vmulpd	%ymm13, %ymm15, %ymm9
	vmulpd	%ymm0, %ymm13, %ymm12
	vmulpd	%ymm3, %ymm13, %ymm14
	vcvtpd2ps	%ymm14, %xmm14
	vcvtpd2ps	%ymm12, %xmm12
	vcvtpd2ps	%ymm9, %xmm9
	vcvtpd2ps	%ymm6, %xmm13
	vinsertf128	$1, %xmm12, %ymm14, %ymm6
	vinsertf128	$1, %xmm13, %ymm9, %ymm14
	vaddps	%ymm4, %ymm14, %ymm4
	vaddps	%ymm6, %ymm1, %ymm1
	vbroadcastss	.LCPI0_1(%rip), %ymm12
	vmulps	%ymm4, %ymm12, %ymm4
	vextractf128	$1, %ymm4, %xmm9
	vcvtps2pd	%xmm9, %ymm9
	vmulps	%ymm1, %ymm12, %ymm1
	vcvtps2pd	%xmm4, %ymm4
	vextractf128	$1, %ymm1, %xmm12
	vcvtps2pd	%xmm12, %ymm12
	vcvtps2pd	%xmm1, %ymm1
	vminpd	%ymm10, %ymm1, %ymm1
	vminpd	%ymm10, %ymm12, %ymm12
	vminpd	%ymm10, %ymm4, %ymm4
	vminpd	%ymm10, %ymm9, %ymm9
	vcmpltpd	%ymm1, %ymm11, %ymm13
	vandpd	%ymm1, %ymm13, %ymm1
	vcmpltpd	%ymm12, %ymm11, %ymm13
	vandpd	%ymm12, %ymm13, %ymm12
	vcmpltpd	%ymm4, %ymm11, %ymm13
	vandpd	%ymm4, %ymm13, %ymm4
	vcmpltpd	%ymm9, %ymm11, %ymm13
	vandpd	%ymm9, %ymm13, %ymm9
	vroundpd	$9, %ymm9, %ymm9
	vroundpd	$9, %ymm4, %ymm4
	vroundpd	$9, %ymm12, %ymm12
	vroundpd	$9, %ymm1, %ymm1
	vcvttpd2dq	%ymm1, %xmm1
	vcvttpd2dq	%ymm12, %xmm12
	vcvttpd2dq	%ymm4, %xmm4
	vcvttpd2dq	%ymm9, %xmm9
	vinsertf128	$1, %xmm12, %ymm1, %ymm1
	vinsertf128	$1, %xmm9, %ymm4, %ymm4
	vmovupd	-16(%rsp), %ymm13
	vandpd	%ymm4, %ymm13, %ymm4
	vandpd	%ymm1, %ymm13, %ymm1
	vpackusdw	%ymm4, %ymm1, %ymm1
	vextracti128	$1, %ymm1, %xmm4
	vpackuswb	%xmm4, %xmm1, %xmm1
	vmovupd	-48(%rsp), %ymm11
	vmulpd	%ymm0, %ymm11, %ymm4
	vmulpd	%ymm2, %ymm11, %ymm9
	vmulpd	%ymm11, %ymm15, %ymm12
	vcvtpd2ps	%ymm12, %xmm12
	vcvtpd2ps	%ymm9, %xmm9
	vinsertf128	$1, %xmm9, %ymm12, %ymm9
	vmulpd	%ymm3, %ymm11, %ymm12
	vcvtpd2ps	%ymm12, %xmm12
	vcvtpd2ps	%ymm4, %xmm4
	vinsertf128	$1, %xmm4, %ymm12, %ymm4
	vpshufd	$216, %xmm1, %xmm1
	vaddps	%ymm4, %ymm8, %ymm4
	vaddps	%ymm7, %ymm9, %ymm7
	vaddps	%ymm7, %ymm14, %ymm7
	vaddps	%ymm6, %ymm4, %ymm4
	vbroadcastss	.LCPI0_1(%rip), %ymm12
	vmulps	%ymm7, %ymm12, %ymm7
	vextractf128	$1, %ymm7, %xmm8
	vcvtps2pd	%xmm8, %ymm8
	vcvtps2pd	%xmm7, %ymm7
	vmulps	%ymm4, %ymm12, %ymm4
	vextractf128	$1, %ymm4, %xmm9
	vcvtps2pd	%xmm9, %ymm9
	vmovdqu	%xmm1, (%rdi,%r11)
	vcvtps2pd	%xmm4, %ymm1
	vminpd	%ymm10, %ymm1, %ymm1
	vminpd	%ymm10, %ymm9, %ymm4
	vminpd	%ymm10, %ymm7, %ymm7
	vminpd	%ymm10, %ymm8, %ymm8
	vxorpd	%xmm11, %xmm11, %xmm11
	vcmpltpd	%ymm1, %ymm11, %ymm9
	vandpd	%ymm1, %ymm9, %ymm1
	vcmpltpd	%ymm4, %ymm11, %ymm9
	vandpd	%ymm4, %ymm9, %ymm4
	vcmpltpd	%ymm7, %ymm11, %ymm9
	vandpd	%ymm7, %ymm9, %ymm7
	vcmpltpd	%ymm8, %ymm11, %ymm9
	vandpd	%ymm8, %ymm9, %ymm8
	vroundpd	$9, %ymm8, %ymm8
	vroundpd	$9, %ymm7, %ymm7
	vroundpd	$9, %ymm1, %ymm1
	vcvttpd2dq	%ymm1, %xmm1
	vroundpd	$9, %ymm4, %ymm4
	vcvttpd2dq	%ymm4, %xmm4
	vinsertf128	$1, %xmm4, %ymm1, %ymm1
	vcvttpd2dq	%ymm7, %xmm4
	vcvttpd2dq	%ymm8, %xmm7
	vinsertf128	$1, %xmm7, %ymm4, %ymm4
	vandpd	%ymm4, %ymm13, %ymm4
	vandpd	%ymm1, %ymm13, %ymm1
	vpackusdw	%ymm4, %ymm1, %ymm1
	vextracti128	$1, %ymm1, %xmm4
	vpackuswb	%xmm4, %xmm1, %xmm1
	vpshufd	$216, %xmm1, %xmm1
	vmovdqu	%xmm1, (%rdx,%r11)
	vmovupd	16(%rsp), %ymm8
	vmulpd	%ymm0, %ymm8, %ymm1
	vmulpd	%ymm3, %ymm8, %ymm4
	vmulpd	%ymm2, %ymm8, %ymm7
	vmulpd	%ymm8, %ymm15, %ymm8
	vcvtpd2ps	%ymm8, %xmm8
	vcvtpd2ps	%ymm7, %xmm7
	vcvtpd2ps	%ymm4, %xmm4
	vcvtpd2ps	%ymm1, %xmm1
	vinsertf128	$1, %xmm7, %ymm8, %ymm7
	vinsertf128	$1, %xmm1, %ymm4, %ymm1
	vaddps	%ymm1, %ymm5, %ymm1
	vaddps	176(%rsp), %ymm7, %ymm4
	vaddps	%ymm4, %ymm14, %ymm4
	vaddps	%ymm6, %ymm1, %ymm1
	vmulps	%ymm4, %ymm12, %ymm4
	vextractf128	$1, %ymm4, %xmm5
	vcvtps2pd	%xmm5, %ymm5
	vcvtps2pd	%xmm4, %ymm4
	vmulps	%ymm1, %ymm12, %ymm1
	vextractf128	$1, %ymm1, %xmm6
	vcvtps2pd	%xmm6, %ymm6
	vcvtps2pd	%xmm1, %ymm1
	vminpd	%ymm10, %ymm1, %ymm1
	vminpd	%ymm10, %ymm6, %ymm6
	vminpd	%ymm10, %ymm4, %ymm4
	vminpd	%ymm10, %ymm5, %ymm5
	vcmpltpd	%ymm1, %ymm11, %ymm7
	vandpd	%ymm1, %ymm7, %ymm1
	vcmpltpd	%ymm6, %ymm11, %ymm7
	vandpd	%ymm6, %ymm7, %ymm6
	vcmpltpd	%ymm4, %ymm11, %ymm7
	vandpd	%ymm4, %ymm7, %ymm4
	vcmpltpd	%ymm5, %ymm11, %ymm7
	vandpd	%ymm5, %ymm7, %ymm5
	vroundpd	$9, %ymm6, %ymm6
	vroundpd	$9, %ymm1, %ymm1
	vcvttpd2dq	%ymm1, %xmm1
	vcvttpd2dq	%ymm6, %xmm6
	vinsertf128	$1, %xmm6, %ymm1, %ymm1
	vroundpd	$9, %ymm4, %ymm4
	vcvttpd2dq	%ymm4, %xmm4
	vroundpd	$9, %ymm5, %ymm5
	vcvttpd2dq	%ymm5, %xmm5
	vinsertf128	$1, %xmm5, %ymm4, %ymm4
	vandpd	%ymm4, %ymm13, %ymm4
	vandpd	%ymm1, %ymm13, %ymm1
	vpackusdw	%ymm4, %ymm1, %ymm1
	vextracti128	$1, %ymm1, %xmm4
	vpackuswb	%xmm4, %xmm1, %xmm1
	vpshufd	$216, %xmm1, %xmm1
	vbroadcastsd	.LCPI0_3(%rip), %ymm4
	vsubpd	%ymm0, %ymm4, %ymm0
	vsubpd	%ymm3, %ymm4, %ymm3
	vsubpd	%ymm2, %ymm4, %ymm2
	vsubpd	%ymm15, %ymm4, %ymm4
	vcvtpd2ps	%ymm4, %xmm4
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm3, %xmm3
	vinsertf128	$1, %xmm2, %ymm4, %ymm2
	vcvtpd2ps	%ymm0, %xmm0
	vinsertf128	$1, %xmm0, %ymm3, %ymm0
	vmulps	%ymm2, %ymm12, %ymm2
	vextractf128	$1, %ymm2, %xmm3
	vcvtps2pd	%xmm3, %ymm3
	vmulps	%ymm0, %ymm12, %ymm0
	vcvtps2pd	%xmm2, %ymm2
	vextractf128	$1, %ymm0, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vcvtps2pd	%xmm0, %ymm0
	vmovdqu	%xmm1, (%r8,%r11)
	vminpd	%ymm10, %ymm0, %ymm0
	vminpd	%ymm10, %ymm4, %ymm1
	vminpd	%ymm10, %ymm2, %ymm2
	vminpd	%ymm10, %ymm3, %ymm3
	vcmpltpd	%ymm0, %ymm11, %ymm4
	vandpd	%ymm0, %ymm4, %ymm0
	vcmpltpd	%ymm1, %ymm11, %ymm4
	vandpd	%ymm1, %ymm4, %ymm1
	vcmpltpd	%ymm2, %ymm11, %ymm4
	vandpd	%ymm2, %ymm4, %ymm2
	vcmpltpd	%ymm3, %ymm11, %ymm4
	vandpd	%ymm3, %ymm4, %ymm3
	vroundpd	$9, %ymm0, %ymm0
	vcvttpd2dq	%ymm0, %xmm0
	vroundpd	$9, %ymm1, %ymm1
	vcvttpd2dq	%ymm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vroundpd	$9, %ymm3, %ymm1
	vroundpd	$9, %ymm2, %ymm2
	vcvttpd2dq	%ymm2, %xmm2
	vcvttpd2dq	%ymm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm2, %ymm1
	vandpd	%ymm1, %ymm13, %ymm1
	vandpd	%ymm0, %ymm13, %ymm0
	vpackusdw	%ymm1, %ymm0, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpackuswb	%xmm1, %xmm0, %xmm0
	vpshufd	$216, %xmm0, %xmm0
	vmovdqu	%xmm0, (%rax,%r11)
	addq	$16, %r11
	cmpq	%r11, %r9
	jne	.LBB0_6
	cmpq	%r9, %rsi
	vmovaps	-96(%rsp), %xmm15
	vmovups	-80(%rsp), %ymm12
	vmovaps	-112(%rsp), %xmm13
	vmovaps	-128(%rsp), %xmm14
	je	.LBB0_14
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%r9, %r11
	addq	$12, %r10
	movq	%r10, %r9
	andq	%rsi, %r9
	vshufps	$85, %xmm15, %xmm15, %xmm0
	vbroadcastss	%xmm15, %xmm1
	vpermpd	$85, %ymm12, %ymm2
	vbroadcastsd	%xmm14, %ymm3
	vbroadcastsd	%xmm13, %ymm5
	vbroadcastsd	.LCPI0_0(%rip), %ymm6
	vxorpd	%xmm7, %xmm7, %xmm7
	vbroadcastss	.LCPI0_1(%rip), %xmm8
	vmovd	.LCPI0_5(%rip), %xmm9
	vmovupd	-48(%rsp), %ymm10
	.p2align	4
.LBB0_10:
	vpmovzxbd	(%rdi,%r11), %xmm4
	vcvtdq2pd	%xmm4, %ymm4
	vdivpd	%ymm6, %ymm4, %ymm4
	vcvtpd2ps	%ymm4, %xmm4
	vpmovzxbd	(%rdx,%r11), %xmm11
	vcvtdq2pd	%xmm11, %ymm11
	vdivpd	%ymm6, %ymm11, %ymm11
	vpmovzxbd	(%r8,%r11), %xmm12
	vcvtdq2pd	%xmm12, %ymm12
	vdivpd	%ymm6, %ymm12, %ymm12
	vcvtpd2ps	%ymm11, %xmm13
	vcvtpd2ps	%ymm12, %xmm12
	vmulps	%xmm0, %xmm12, %xmm11
	vmulps	%xmm1, %xmm13, %xmm14
	vaddps	%xmm11, %xmm14, %xmm11
	vsubps	%xmm11, %xmm4, %xmm11
	vcvtps2pd	%xmm11, %ymm11
	vmaxpd	%ymm7, %ymm11, %ymm11
	vmulpd	%ymm2, %ymm11, %ymm14
	vcvtpd2ps	%ymm14, %xmm14
	vaddps	%xmm4, %xmm14, %xmm4
	vmulpd	%ymm3, %ymm11, %ymm14
	vcvtpd2ps	%ymm14, %xmm14
	vaddps	%xmm4, %xmm14, %xmm4
	vmulps	%xmm4, %xmm8, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vminpd	%ymm6, %ymm4, %ymm4
	vmaxpd	%ymm7, %ymm4, %ymm4
	vroundpd	$9, %ymm4, %ymm4
	vcvttpd2dq	%ymm4, %xmm4
	vpshufb	%xmm9, %xmm4, %xmm4
	vmovd	%xmm4, (%rdi,%r11)
	vmulpd	%ymm10, %ymm11, %ymm4
	vcvtpd2ps	%ymm4, %xmm4
	vaddps	%xmm4, %xmm13, %xmm4
	vaddps	%xmm4, %xmm14, %xmm4
	vmulps	%xmm4, %xmm8, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vminpd	%ymm6, %ymm4, %ymm4
	vmaxpd	%ymm7, %ymm4, %ymm4
	vroundpd	$9, %ymm4, %ymm4
	vcvttpd2dq	%ymm4, %xmm4
	vpshufb	%xmm9, %xmm4, %xmm4
	vmulpd	%ymm5, %ymm11, %ymm13
	vcvtpd2ps	%ymm13, %xmm13
	vmovd	%xmm4, (%rdx,%r11)
	vaddps	%xmm13, %xmm12, %xmm4
	vaddps	%xmm4, %xmm14, %xmm4
	vmulps	%xmm4, %xmm8, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vminpd	%ymm6, %ymm4, %ymm4
	vmaxpd	%ymm7, %ymm4, %ymm4
	vroundpd	$9, %ymm4, %ymm4
	vcvttpd2dq	%ymm4, %xmm4
	vpshufb	%xmm9, %xmm4, %xmm4
	vmovd	%xmm4, (%r8,%r11)
	vbroadcastsd	.LCPI0_3(%rip), %ymm4
	vsubpd	%ymm11, %ymm4, %ymm4
	vcvtpd2ps	%ymm4, %xmm4
	vmulps	%xmm4, %xmm8, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vminpd	%ymm6, %ymm4, %ymm4
	vmaxpd	%ymm7, %ymm4, %ymm4
	vroundpd	$9, %ymm4, %ymm4
	vcvttpd2dq	%ymm4, %xmm4
	vpshufb	%xmm9, %xmm4, %xmm4
	vmovd	%xmm4, (%rax,%r11)
	addq	$4, %r11
	cmpq	%r11, %r9
	jne	.LBB0_10
	cmpq	%r9, %rsi
	vmovups	-80(%rsp), %ymm12
	vmovaps	-112(%rsp), %xmm13
	vmovaps	-128(%rsp), %xmm14
	je	.LBB0_14
.LBB0_12:
	vmovsd	.LCPI0_0(%rip), %xmm0
	vbroadcastsd	.LCPI0_0(%rip), %ymm1
	vxorpd	%xmm2, %xmm2, %xmm2
	vmovsd	.LCPI0_3(%rip), %xmm3
	vbroadcastss	.LCPI0_1(%rip), %xmm4
	vxorpd	%xmm5, %xmm5, %xmm5
	.p2align	4
.LBB0_13:
	movzbl	(%rdi,%r9), %r10d
	vxorps	%xmm9, %xmm9, %xmm9
	vcvtsi2sd	%r10d, %xmm9, %xmm6
	vdivsd	%xmm0, %xmm6, %xmm6
	vcvtsd2ss	%xmm6, %xmm6, %xmm6
	movzbl	(%rdx,%r9), %r10d
	vmovd	%r10d, %xmm7
	vpinsrb	$4, (%r8,%r9), %xmm7, %xmm7
	vcvtdq2pd	%xmm7, %xmm7
	vdivpd	%xmm1, %xmm7, %xmm7
	vcvtpd2ps	%xmm7, %xmm7
	vmulps	%xmm7, %xmm15, %xmm8
	vmovshdup	%xmm8, %xmm9
	vaddss	%xmm9, %xmm8, %xmm8
	vsubss	%xmm8, %xmm6, %xmm8
	vcvtss2sd	%xmm8, %xmm8, %xmm8
	vmaxsd	%xmm2, %xmm8, %xmm8
	vmulsd	%xmm14, %xmm8, %xmm9
	vcvtsd2ss	%xmm9, %xmm9, %xmm9
	vmulsd	%xmm13, %xmm8, %xmm10
	vcvtsd2ss	%xmm10, %xmm10, %xmm10
	vmovshdup	%xmm7, %xmm11
	vaddss	%xmm10, %xmm11, %xmm10
	vaddss	%xmm9, %xmm10, %xmm10
	vsubsd	%xmm8, %xmm3, %xmm11
	vcvtsd2ss	%xmm11, %xmm11, %xmm11
	vinsertps	$16, %xmm10, %xmm11, %xmm10
	vmovddup	%xmm8, %xmm8
	vmulpd	%xmm12, %xmm8, %xmm8
	vcvtpd2ps	%xmm8, %xmm8
	vinsertps	$16, %xmm6, %xmm7, %xmm6
	vaddps	%xmm6, %xmm8, %xmm6
	vbroadcastss	%xmm9, %xmm7
	vaddps	%xmm7, %xmm6, %xmm6
	vmovlhps	%xmm6, %xmm10, %xmm6
	vmulps	%xmm4, %xmm6, %xmm6
	vcvtps2pd	%xmm6, %ymm6
	vminpd	%ymm1, %ymm6, %ymm6
	vcmpltpd	%ymm6, %ymm5, %ymm7
	vmovmskpd	%ymm7, %r10d
	vextractf128	$1, %ymm6, %xmm7
	vshufpd	$1, %xmm7, %xmm7, %xmm8
	vroundsd	$9, %xmm8, %xmm8, %xmm8
	vcvttsd2si	%xmm8, %r11d
	testb	$8, %r10b
	cmovel	%ecx, %r11d
	movb	%r11b, (%rdi,%r9)
	vroundsd	$9, %xmm7, %xmm7, %xmm7
	vcvttsd2si	%xmm7, %r11d
	testb	$4, %r10b
	cmovel	%ecx, %r11d
	movb	%r11b, (%rdx,%r9)
	vshufpd	$1, %xmm6, %xmm6, %xmm7
	vroundsd	$9, %xmm7, %xmm7, %xmm7
	vcvttsd2si	%xmm7, %r11d
	testb	$2, %r10b
	cmovel	%ecx, %r11d
	vroundsd	$9, %xmm6, %xmm6, %xmm6
	testb	$1, %r10b
	vcvttsd2si	%xmm6, %r10d
	cmovel	%ecx, %r10d
	movb	%r11b, (%r8,%r9)
	movb	%r10b, (%rax,%r9)
	incq	%r9
	cmpq	%r9, %rsi
	jne	.LBB0_13
.LBB0_14:
	addq	$216, %rsp
.LBB0_15:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_dsrow_avx2, .Lfunc_end0-ouro_dsrow_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
