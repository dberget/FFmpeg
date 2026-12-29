/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	0x406fe00000000000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_1:
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_2:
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
.LCPI0_3:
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
	.globl	ouro_xfover8_avx2
	.p2align	4
	.type	ouro_xfover8_avx2,@function
ouro_xfover8_avx2:
	testq	%rsi, %rsi
	je	.LBB0_15
	subq	$40, %rsp
	movq	80(%rsp), %rax
	movq	48(%rsp), %rcx
	movq	64(%rsp), %r9
	vmovd	8(%r9), %xmm3
	vcvtps2pd	(%r9), %xmm13
	vmovss	20(%r9), %xmm15
	vcvtps2pd	12(%r9), %xmm14
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%r9d, %r9d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %r10
	vbroadcastsd	%xmm14, %ymm4
	vbroadcastsd	%xmm13, %ymm5
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%r9d, %r9d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r9
	andq	%r10, %r9
	vmovupd	%ymm14, -96(%rsp)
	vpermpd	$85, %ymm14, %ymm6
	vmovupd	%ymm13, -64(%rsp)
	vpermpd	$85, %ymm13, %ymm7
	vmovaps	%xmm15, -128(%rsp)
	vbroadcastss	%xmm15, %ymm0
	vmovups	%ymm0, (%rsp)
	vmovdqa	%xmm3, -112(%rsp)
	vpbroadcastd	%xmm3, %ymm0
	vmovdqu	%ymm0, -32(%rsp)
	xorl	%r11d, %r11d
	vxorpd	%xmm11, %xmm11, %xmm11
	vbroadcastss	.LCPI0_1(%rip), %ymm12
	.p2align	4
.LBB0_6:
	vpmovzxbd	(%rdi,%r11), %ymm3
	vpmovzxbd	8(%rdi,%r11), %ymm13
	vcvtdq2pd	%xmm13, %ymm2
	vextracti128	$1, %ymm13, %xmm13
	vcvtdq2pd	%xmm13, %ymm13
	vcvtdq2pd	%xmm3, %ymm14
	vextracti128	$1, %ymm3, %xmm3
	vcvtdq2pd	%xmm3, %ymm3
	vpmovzxbd	(%r8,%r11), %ymm15
	vpmovzxbd	8(%r8,%r11), %ymm0
	vcvtdq2pd	%xmm0, %ymm1
	vextracti128	$1, %ymm0, %xmm0
	vcvtdq2pd	%xmm0, %ymm0
	vcvtdq2pd	%xmm15, %ymm8
	vextracti128	$1, %ymm15, %xmm15
	vcvtdq2pd	%xmm15, %ymm15
	vmulpd	%ymm4, %ymm15, %ymm15
	vmulpd	%ymm4, %ymm8, %ymm8
	vmulpd	%ymm0, %ymm4, %ymm0
	vmulpd	%ymm1, %ymm4, %ymm1
	vcvtpd2ps	%ymm1, %xmm1
	vcvtpd2ps	%ymm0, %xmm0
	vcvtpd2ps	%ymm8, %xmm8
	vcvtpd2ps	%ymm15, %xmm15
	vinsertf128	$1, %xmm0, %ymm1, %ymm0
	vinsertf128	$1, %xmm15, %ymm8, %ymm1
	vmulpd	%ymm3, %ymm5, %ymm3
	vmulpd	%ymm5, %ymm14, %ymm8
	vmulpd	%ymm5, %ymm13, %ymm13
	vmulpd	%ymm2, %ymm5, %ymm2
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm13, %xmm13
	vinsertf128	$1, %xmm13, %ymm2, %ymm2
	vaddps	%ymm0, %ymm2, %ymm13
	vcvtpd2ps	%ymm8, %xmm0
	vcvtpd2ps	%ymm3, %xmm2
	vpmovzxbd	(%rcx,%r11), %ymm14
	vpmovzxbd	8(%rcx,%r11), %ymm3
	vinsertf128	$1, %xmm2, %ymm0, %ymm0
	vcvtdq2pd	%xmm3, %ymm2
	vextracti128	$1, %ymm3, %xmm3
	vcvtdq2pd	%xmm3, %ymm3
	vpmovzxbd	(%rdx,%r11), %ymm8
	vpmovzxbd	8(%rdx,%r11), %ymm9
	vcvtdq2pd	%xmm9, %ymm10
	vaddps	%ymm1, %ymm0, %ymm15
	vextracti128	$1, %ymm9, %xmm0
	vcvtdq2pd	%xmm0, %ymm0
	vcvtdq2pd	%xmm8, %ymm1
	vmulpd	%ymm0, %ymm6, %ymm0
	vmulpd	%ymm6, %ymm10, %ymm9
	vcvtpd2ps	%ymm9, %xmm9
	vcvtpd2ps	%ymm0, %xmm0
	vinsertf128	$1, %xmm0, %ymm9, %ymm0
	vextracti128	$1, %ymm8, %xmm8
	vcvtdq2pd	%xmm8, %ymm8
	vmulpd	%ymm6, %ymm8, %ymm8
	vmulpd	%ymm1, %ymm6, %ymm1
	vcvtpd2ps	%ymm1, %xmm1
	vcvtpd2ps	%ymm8, %xmm8
	vmulpd	%ymm3, %ymm7, %ymm3
	vmulpd	%ymm2, %ymm7, %ymm2
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm3, %xmm3
	vinsertf128	$1, %xmm8, %ymm1, %ymm1
	vinsertf128	$1, %xmm3, %ymm2, %ymm2
	vcvtdq2pd	%xmm14, %ymm3
	vaddps	%ymm0, %ymm2, %ymm0
	vextracti128	$1, %ymm14, %xmm2
	vcvtdq2pd	%xmm2, %ymm2
	vmulpd	%ymm2, %ymm7, %ymm2
	vmulpd	%ymm3, %ymm7, %ymm3
	vcvtpd2ps	%ymm3, %xmm3
	vcvtpd2ps	%ymm2, %xmm2
	vinsertf128	$1, %xmm2, %ymm3, %ymm2
	vaddps	%ymm1, %ymm2, %ymm1
	vmovups	(%rsp), %ymm2
	vmulps	%ymm0, %ymm2, %ymm0
	vmulps	%ymm1, %ymm2, %ymm1
	vmovups	-32(%rsp), %ymm3
	vmulps	%ymm3, %ymm13, %ymm2
	vaddps	%ymm0, %ymm2, %ymm0
	vmulps	%ymm3, %ymm15, %ymm2
	vextractf128	$1, %ymm0, %xmm3
	vcvtps2pd	%xmm3, %ymm3
	vaddps	%ymm1, %ymm2, %ymm1
	vcvtps2pd	%xmm0, %ymm0
	vextractf128	$1, %ymm1, %xmm2
	vcvtps2pd	%xmm2, %ymm2
	vcvtps2pd	%xmm1, %ymm1
	vbroadcastsd	.LCPI0_0(%rip), %ymm8
	vminpd	%ymm8, %ymm1, %ymm1
	vminpd	%ymm8, %ymm2, %ymm2
	vminpd	%ymm8, %ymm0, %ymm0
	vminpd	%ymm8, %ymm3, %ymm3
	vcmpltpd	%ymm1, %ymm11, %ymm8
	vandpd	%ymm1, %ymm8, %ymm1
	vcmpltpd	%ymm2, %ymm11, %ymm8
	vandpd	%ymm2, %ymm8, %ymm2
	vcmpltpd	%ymm0, %ymm11, %ymm8
	vandpd	%ymm0, %ymm8, %ymm0
	vcmpltpd	%ymm3, %ymm11, %ymm8
	vandpd	%ymm3, %ymm8, %ymm3
	vroundpd	$9, %ymm1, %ymm1
	vcvttpd2dq	%ymm1, %xmm1
	vroundpd	$9, %ymm2, %ymm2
	vcvttpd2dq	%ymm2, %xmm2
	vinsertf128	$1, %xmm2, %ymm1, %ymm1
	vroundpd	$9, %ymm3, %ymm2
	vroundpd	$9, %ymm0, %ymm0
	vcvttpd2dq	%ymm0, %xmm0
	vcvttpd2dq	%ymm2, %xmm2
	vinsertf128	$1, %xmm2, %ymm0, %ymm0
	vandpd	%ymm0, %ymm12, %ymm0
	vandpd	%ymm1, %ymm12, %ymm1
	vpackusdw	%ymm0, %ymm1, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpackuswb	%xmm1, %xmm0, %xmm0
	vpshufd	$216, %xmm0, %xmm0
	vmovdqu	%xmm0, (%rax,%r11)
	addq	$16, %r11
	cmpq	%r11, %r9
	jne	.LBB0_6
	cmpq	%r9, %rsi
	vmovupd	-64(%rsp), %ymm13
	vmovupd	-96(%rsp), %ymm14
	vmovdqa	-112(%rsp), %xmm3
	vmovaps	-128(%rsp), %xmm15
	je	.LBB0_14
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%r9, %r11
	addq	$12, %r10
	movq	%r10, %r9
	andq	%rsi, %r9
	vpermpd	$85, %ymm14, %ymm6
	vpermpd	$85, %ymm13, %ymm7
	vbroadcastss	%xmm15, %xmm8
	vpbroadcastd	%xmm3, %xmm9
	vbroadcastsd	.LCPI0_0(%rip), %ymm10
	vxorpd	%xmm11, %xmm11, %xmm11
	vmovd	.LCPI0_3(%rip), %xmm12
	.p2align	4
.LBB0_10:
	vpmovzxbd	(%rdi,%r11), %xmm0
	vcvtdq2pd	%xmm0, %ymm0
	vpmovzxbd	(%r8,%r11), %xmm1
	vcvtdq2pd	%xmm1, %ymm1
	vmulpd	%ymm1, %ymm4, %ymm1
	vcvtpd2ps	%ymm1, %xmm1
	vmulpd	%ymm0, %ymm5, %ymm0
	vcvtpd2ps	%ymm0, %xmm0
	vaddps	%xmm1, %xmm0, %xmm0
	vmulps	%xmm0, %xmm9, %xmm0
	vpmovzxbd	(%rcx,%r11), %xmm1
	vcvtdq2pd	%xmm1, %ymm1
	vpmovzxbd	(%rdx,%r11), %xmm2
	vcvtdq2pd	%xmm2, %ymm2
	vmulpd	%ymm1, %ymm7, %ymm1
	vmulpd	%ymm2, %ymm6, %ymm2
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm1, %xmm1
	vaddps	%xmm2, %xmm1, %xmm1
	vmulps	%xmm1, %xmm8, %xmm1
	vaddps	%xmm1, %xmm0, %xmm0
	vcvtps2pd	%xmm0, %ymm0
	vminpd	%ymm10, %ymm0, %ymm0
	vmaxpd	%ymm11, %ymm0, %ymm0
	vroundpd	$9, %ymm0, %ymm0
	vcvttpd2dq	%ymm0, %xmm0
	vpshufb	%xmm12, %xmm0, %xmm0
	vmovd	%xmm0, (%rax,%r11)
	addq	$4, %r11
	cmpq	%r11, %r9
	jne	.LBB0_10
	cmpq	%r9, %rsi
	je	.LBB0_14
.LBB0_12:
	vinsertps	$16, %xmm15, %xmm3, %xmm2
	vmovsd	.LCPI0_0(%rip), %xmm3
	vxorpd	%xmm4, %xmm4, %xmm4
	.p2align	4
.LBB0_13:
	movzbl	(%rdi,%r9), %r10d
	vmovd	%r10d, %xmm0
	vpinsrb	$1, (%rcx,%r9), %xmm0, %xmm0
	vpmovzxbd	%xmm0, %xmm0
	vcvtdq2pd	%xmm0, %xmm0
	movzbl	(%r8,%r9), %r10d
	vmovd	%r10d, %xmm1
	vpinsrb	$1, (%rdx,%r9), %xmm1, %xmm1
	vpmovzxbd	%xmm1, %xmm1
	vcvtdq2pd	%xmm1, %xmm1
	vmulpd	%xmm1, %xmm14, %xmm1
	vcvtpd2ps	%xmm1, %xmm1
	vmulpd	%xmm0, %xmm13, %xmm0
	vcvtpd2ps	%xmm0, %xmm0
	vaddps	%xmm1, %xmm0, %xmm0
	vmulps	%xmm0, %xmm2, %xmm0
	vmovshdup	%xmm0, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	vcvtss2sd	%xmm0, %xmm0, %xmm0
	vminsd	%xmm3, %xmm0, %xmm0
	vmaxsd	%xmm4, %xmm0, %xmm0
	vroundsd	$9, %xmm0, %xmm0, %xmm0
	vcvttsd2si	%xmm0, %r10d
	movb	%r10b, (%rax,%r9)
	incq	%r9
	cmpq	%r9, %rsi
	jne	.LBB0_13
.LBB0_14:
	addq	$40, %rsp
.LBB0_15:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_xfover8_avx2, .Lfunc_end0-ouro_xfover8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
