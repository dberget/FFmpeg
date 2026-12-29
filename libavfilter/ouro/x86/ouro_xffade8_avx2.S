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
	.globl	ouro_xffade8_avx2
	.p2align	4
	.type	ouro_xffade8_avx2,@function
ouro_xffade8_avx2:
	testq	%rsi, %rsi
	je	.LBB0_14
	movq	8(%rsp), %rax
	vcvtps2pd	(%r8), %xmm0
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %r8
	vbroadcastsd	%xmm0, %ymm1
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%ecx, %ecx
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %rcx
	andq	%r8, %rcx
	vpermpd	$85, %ymm0, %ymm2
	vbroadcastsd	.LCPI0_0(%rip), %ymm3
	xorl	%r9d, %r9d
	vxorpd	%xmm4, %xmm4, %xmm4
	vbroadcastss	.LCPI0_1(%rip), %ymm5
	.p2align	4
.LBB0_6:
	vpmovzxbd	8(%rdi,%r9), %ymm6
	vpmovzxbd	(%rdi,%r9), %ymm7
	vcvtdq2pd	%xmm7, %ymm8
	vextracti128	$1, %ymm7, %xmm7
	vcvtdq2pd	%xmm7, %ymm7
	vcvtdq2pd	%xmm6, %ymm9
	vextracti128	$1, %ymm6, %xmm6
	vcvtdq2pd	%xmm6, %ymm6
	vpmovzxbd	8(%rdx,%r9), %ymm10
	vpmovzxbd	(%rdx,%r9), %ymm11
	vcvtdq2pd	%xmm11, %ymm12
	vextracti128	$1, %ymm11, %xmm11
	vcvtdq2pd	%xmm11, %ymm11
	vcvtdq2pd	%xmm10, %ymm13
	vextracti128	$1, %ymm10, %xmm10
	vcvtdq2pd	%xmm10, %ymm10
	vmulpd	%ymm2, %ymm10, %ymm10
	vmulpd	%ymm2, %ymm13, %ymm13
	vmulpd	%ymm2, %ymm11, %ymm11
	vmulpd	%ymm2, %ymm12, %ymm12
	vcvtpd2ps	%ymm12, %xmm12
	vcvtpd2ps	%ymm11, %xmm11
	vcvtpd2ps	%ymm13, %xmm13
	vcvtpd2ps	%ymm10, %xmm10
	vmulpd	%ymm6, %ymm1, %ymm6
	vmulpd	%ymm1, %ymm9, %ymm9
	vmulpd	%ymm7, %ymm1, %ymm7
	vmulpd	%ymm1, %ymm8, %ymm8
	vcvtpd2ps	%ymm8, %xmm8
	vcvtpd2ps	%ymm7, %xmm7
	vaddps	%xmm12, %xmm8, %xmm8
	vaddps	%xmm7, %xmm11, %xmm7
	vcvtpd2ps	%ymm9, %xmm9
	vaddps	%xmm13, %xmm9, %xmm9
	vcvtpd2ps	%ymm6, %xmm6
	vaddps	%xmm6, %xmm10, %xmm6
	vcvtps2pd	%xmm6, %ymm6
	vcvtps2pd	%xmm9, %ymm9
	vcvtps2pd	%xmm7, %ymm7
	vcvtps2pd	%xmm8, %ymm8
	vminpd	%ymm3, %ymm8, %ymm8
	vminpd	%ymm3, %ymm7, %ymm7
	vminpd	%ymm3, %ymm9, %ymm9
	vminpd	%ymm3, %ymm6, %ymm6
	vcmpltpd	%ymm6, %ymm4, %ymm10
	vcmpltpd	%ymm9, %ymm4, %ymm11
	vcmpltpd	%ymm7, %ymm4, %ymm12
	vcmpltpd	%ymm8, %ymm4, %ymm13
	vandpd	%ymm8, %ymm13, %ymm8
	vandpd	%ymm7, %ymm12, %ymm7
	vandpd	%ymm9, %ymm11, %ymm9
	vandpd	%ymm6, %ymm10, %ymm6
	vroundpd	$9, %ymm6, %ymm6
	vroundpd	$9, %ymm7, %ymm7
	vroundpd	$9, %ymm8, %ymm8
	vcvttpd2dq	%ymm8, %xmm8
	vcvttpd2dq	%ymm7, %xmm7
	vroundpd	$9, %ymm9, %ymm9
	vinsertf128	$1, %xmm7, %ymm8, %ymm7
	vcvttpd2dq	%ymm9, %xmm8
	vcvttpd2dq	%ymm6, %xmm6
	vinsertf128	$1, %xmm6, %ymm8, %ymm6
	vandpd	%ymm5, %ymm6, %ymm6
	vandpd	%ymm5, %ymm7, %ymm7
	vpackusdw	%ymm6, %ymm7, %ymm6
	vextracti128	$1, %ymm6, %xmm7
	vpackuswb	%xmm7, %xmm6, %xmm6
	vpshufd	$216, %xmm6, %xmm6
	vmovdqu	%xmm6, (%rax,%r9)
	addq	$16, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_6
	cmpq	%rcx, %rsi
	je	.LBB0_14
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%rcx, %r9
	addq	$12, %r8
	movq	%r8, %rcx
	andq	%rsi, %rcx
	vpermpd	$85, %ymm0, %ymm2
	vbroadcastsd	.LCPI0_0(%rip), %ymm3
	vxorpd	%xmm4, %xmm4, %xmm4
	vmovd	.LCPI0_3(%rip), %xmm5
	.p2align	4
.LBB0_10:
	vpmovzxbd	(%rdi,%r9), %xmm6
	vcvtdq2pd	%xmm6, %ymm6
	vpmovzxbd	(%rdx,%r9), %xmm7
	vcvtdq2pd	%xmm7, %ymm7
	vmulpd	%ymm7, %ymm2, %ymm7
	vcvtpd2ps	%ymm7, %xmm7
	vmulpd	%ymm6, %ymm1, %ymm6
	vcvtpd2ps	%ymm6, %xmm6
	vaddps	%xmm7, %xmm6, %xmm6
	vcvtps2pd	%xmm6, %ymm6
	vminpd	%ymm3, %ymm6, %ymm6
	vmaxpd	%ymm4, %ymm6, %ymm6
	vroundpd	$9, %ymm6, %ymm6
	vcvttpd2dq	%ymm6, %xmm6
	vpshufb	%xmm5, %xmm6, %xmm6
	vmovd	%xmm6, (%rax,%r9)
	addq	$4, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_10
	cmpq	%rcx, %rsi
	je	.LBB0_14
.LBB0_12:
	vmovsd	.LCPI0_0(%rip), %xmm1
	vxorpd	%xmm2, %xmm2, %xmm2
	.p2align	4
.LBB0_13:
	movzbl	(%rdi,%rcx), %r8d
	vmovd	%r8d, %xmm3
	vpinsrb	$1, (%rdx,%rcx), %xmm3, %xmm3
	vpmovzxbd	%xmm3, %xmm3
	vcvtdq2pd	%xmm3, %xmm3
	vmulpd	%xmm3, %xmm0, %xmm3
	vcvtpd2ps	%xmm3, %xmm3
	vmovshdup	%xmm3, %xmm4
	vaddss	%xmm3, %xmm4, %xmm3
	vcvtss2sd	%xmm3, %xmm3, %xmm3
	vminsd	%xmm1, %xmm3, %xmm3
	vmaxsd	%xmm2, %xmm3, %xmm3
	vroundsd	$9, %xmm3, %xmm3, %xmm3
	vcvttsd2si	%xmm3, %r8d
	movb	%r8b, (%rax,%rcx)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_13
.LBB0_14:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_xffade8_avx2, .Lfunc_end0-ouro_xffade8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
