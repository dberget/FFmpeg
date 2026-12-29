/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_xfdist8_avx2
	.p2align	4
	.type	ouro_xfdist8_avx2,@function
ouro_xfdist8_avx2:
	testq	%rsi, %rsi
	je	.LBB0_8
	movq	8(%rsp), %rax
	vmovss	(%r8), %xmm0
	vcvtss2sd	%xmm0, %xmm0, %xmm0
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %rcx
	andq	%rsi, %rcx
	vbroadcastsd	%xmm0, %ymm1
	xorl	%r8d, %r8d
	.p2align	4
.LBB0_4:
	vpmovzxbd	(%rdi,%r8), %ymm2
	vcvtdq2pd	%xmm2, %ymm3
	vextracti128	$1, %ymm2, %xmm2
	vcvtdq2pd	%xmm2, %ymm2
	vdivpd	%ymm1, %ymm2, %ymm2
	vdivpd	%ymm1, %ymm3, %ymm3
	vcvtpd2ps	%ymm3, %xmm3
	vpmovzxbd	(%rdx,%r8), %ymm4
	vcvtdq2pd	%xmm4, %ymm5
	vextracti128	$1, %ymm4, %xmm4
	vcvtdq2pd	%xmm4, %ymm4
	vdivpd	%ymm1, %ymm4, %ymm4
	vdivpd	%ymm1, %ymm5, %ymm5
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm5, %xmm5
	vinsertf128	$1, %xmm2, %ymm3, %ymm2
	vcvtpd2ps	%ymm4, %xmm3
	vinsertf128	$1, %xmm3, %ymm5, %ymm3
	vsubps	%ymm3, %ymm2, %ymm2
	vmulps	%ymm2, %ymm2, %ymm2
	vaddps	(%rax,%r8,4), %ymm2, %ymm2
	vmovups	%ymm2, (%rax,%r8,4)
	addq	$8, %r8
	cmpq	%r8, %rcx
	jne	.LBB0_4
	cmpq	%rcx, %rsi
	je	.LBB0_8
.LBB0_6:
	vmovddup	%xmm0, %xmm0
	.p2align	4
.LBB0_7:
	movzbl	(%rdi,%rcx), %r8d
	vmovd	%r8d, %xmm1
	vpinsrb	$1, (%rdx,%rcx), %xmm1, %xmm1
	vpmovzxbd	%xmm1, %xmm1
	vcvtdq2pd	%xmm1, %xmm1
	vdivpd	%xmm0, %xmm1, %xmm1
	vcvtpd2ps	%xmm1, %xmm1
	vmovshdup	%xmm1, %xmm2
	vsubss	%xmm2, %xmm1, %xmm1
	vmulss	%xmm1, %xmm1, %xmm1
	vaddss	(%rax,%rcx,4), %xmm1, %xmm1
	vmovss	%xmm1, (%rax,%rcx,4)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_7
.LBB0_8:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_xfdist8_avx2, .Lfunc_end0-ouro_xfdist8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
