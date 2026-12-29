/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_xfdist16_avx2
	.p2align	4
	.type	ouro_xfdist16_avx2,@function
ouro_xfdist16_avx2:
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
	leaq	(%rsi,%rsi), %r9
	movabsq	$562949953421296, %r8
	andq	%r9, %r8
	xorl	%r9d, %r9d
	.p2align	4
.LBB0_4:
	vpmovzxwd	(%rdi,%r9), %ymm2
	vcvtdq2pd	%xmm2, %ymm3
	vextracti128	$1, %ymm2, %xmm2
	vcvtdq2pd	%xmm2, %ymm2
	vdivpd	%ymm1, %ymm2, %ymm2
	vdivpd	%ymm1, %ymm3, %ymm3
	vcvtpd2ps	%ymm3, %xmm3
	vpmovzxwd	(%rdx,%r9), %ymm4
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
	vaddps	(%rax,%r9,2), %ymm2, %ymm2
	vmovups	%ymm2, (%rax,%r9,2)
	addq	$16, %r9
	cmpq	%r9, %r8
	jne	.LBB0_4
	cmpq	%rcx, %rsi
	je	.LBB0_8
.LBB0_6:
	vmovddup	%xmm0, %xmm0
	.p2align	4
.LBB0_7:
	movzwl	(%rdi,%rcx,2), %r8d
	vmovd	%r8d, %xmm1
	vpinsrw	$1, (%rdx,%rcx,2), %xmm1, %xmm1
	vpmovzxwd	%xmm1, %xmm1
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
	.size	ouro_xfdist16_avx2, .Lfunc_end0-ouro_xfdist16_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
