/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_gfin8_avx2
	.p2align	4
	.type	ouro_gfin8_avx2,@function
ouro_gfin8_avx2:
	testq	%rsi, %rsi
	je	.LBB0_7
	movq	8(%rsp), %rax
	vmovss	(%rdx), %xmm0
	vcvtss2sd	%xmm0, %xmm0, %xmm0
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710648, %rcx
	andq	%rsi, %rcx
	vbroadcastsd	%xmm0, %ymm1
	xorl	%edx, %edx
	.p2align	4
.LBB0_5:
	vpmovzxbd	(%rdi,%rdx), %ymm2
	vcvtdq2pd	%xmm2, %ymm3
	vextracti128	$1, %ymm2, %xmm2
	vcvtdq2pd	%xmm2, %ymm2
	vdivpd	%ymm1, %ymm2, %ymm2
	vdivpd	%ymm1, %ymm3, %ymm3
	vcvtpd2ps	%ymm3, %xmm3
	vcvtpd2ps	%ymm2, %xmm2
	vinsertf128	$1, %xmm2, %ymm3, %ymm2
	vmovupd	%ymm2, (%r8,%rdx,4)
	vmulps	%ymm2, %ymm2, %ymm2
	vmovups	%ymm2, (%rax,%rdx,4)
	addq	$8, %rdx
	cmpq	%rdx, %rcx
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_3:
	movzbl	(%rdi,%rcx), %edx
	vcvtsi2sd	%edx, %xmm15, %xmm1
	vdivsd	%xmm0, %xmm1, %xmm1
	vcvtsd2ss	%xmm1, %xmm1, %xmm1
	vmovss	%xmm1, (%r8,%rcx,4)
	vmulss	%xmm1, %xmm1, %xmm1
	vmovss	%xmm1, (%rax,%rcx,4)
	incq	%rcx
.LBB0_6:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_7:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_gfin8_avx2, .Lfunc_end0-ouro_gfin8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
