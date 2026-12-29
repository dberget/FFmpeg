/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ourank3_avx2
	.p2align	4
	.type	ourank3_avx2,@function
ourank3_avx2:
	testq	%rsi, %rsi
	je	.LBB0_13
	movq	8(%rsp), %rax
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710528, %r9
	cmpq	$128, %rsi
	jae	.LBB0_6
	xorl	%ecx, %ecx
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rcx
	andq	%r9, %rcx
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_7:
	vmovdqu	(%rdi,%r10), %ymm0
	vmovdqu	32(%rdi,%r10), %ymm1
	vmovdqu	64(%rdi,%r10), %ymm2
	vmovdqu	96(%rdi,%r10), %ymm3
	vmovdqu	(%rdx,%r10), %ymm4
	vmovdqu	32(%rdx,%r10), %ymm5
	vmovdqu	64(%rdx,%r10), %ymm6
	vmovdqu	96(%rdx,%r10), %ymm7
	vpminub	%ymm4, %ymm0, %ymm8
	vpminub	%ymm5, %ymm1, %ymm9
	vpminub	%ymm6, %ymm2, %ymm10
	vpminub	%ymm7, %ymm3, %ymm11
	vpmaxub	%ymm4, %ymm0, %ymm0
	vpmaxub	%ymm5, %ymm1, %ymm1
	vpmaxub	%ymm6, %ymm2, %ymm2
	vpmaxub	%ymm7, %ymm3, %ymm3
	vpminub	(%r8,%r10), %ymm0, %ymm0
	vpmaxub	%ymm0, %ymm8, %ymm0
	vpminub	32(%r8,%r10), %ymm1, %ymm1
	vpmaxub	%ymm1, %ymm9, %ymm1
	vpminub	64(%r8,%r10), %ymm2, %ymm2
	vpminub	96(%r8,%r10), %ymm3, %ymm3
	vpmaxub	%ymm2, %ymm10, %ymm2
	vpmaxub	%ymm3, %ymm11, %ymm3
	vmovdqu	%ymm0, (%rax,%r10)
	vmovdqu	%ymm1, 32(%rax,%r10)
	vmovdqu	%ymm2, 64(%rax,%r10)
	vmovdqu	%ymm3, 96(%rax,%r10)
	subq	$-128, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_7
	cmpq	%rcx, %rsi
	je	.LBB0_13
	testb	$120, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rcx, %r10
	addq	$120, %r9
	movq	%r9, %rcx
	andq	%rsi, %rcx
	.p2align	4
.LBB0_11:
	vmovq	(%rdi,%r10), %xmm0
	vmovq	(%rdx,%r10), %xmm1
	vmovq	(%r8,%r10), %xmm2
	vpminub	%xmm1, %xmm0, %xmm3
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpminub	%xmm2, %xmm0, %xmm0
	vpmaxub	%xmm0, %xmm3, %xmm0
	vmovq	%xmm0, (%rax,%r10)
	addq	$8, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdi,%rcx), %r9d
	movzbl	(%rdx,%rcx), %r10d
	cmpb	%r10b, %r9b
	movl	%r10d, %r11d
	cmovbl	%r9d, %r11d
	cmoval	%r9d, %r10d
	movzbl	(%r8,%rcx), %r9d
	cmpb	%r9b, %r10b
	cmovael	%r9d, %r10d
	cmpb	%r10b, %r11b
	cmoval	%r11d, %r10d
	movb	%r10b, (%rax,%rcx)
	incq	%rcx
.LBB0_12:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_13:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ourank3_avx2, .Lfunc_end0-ourank3_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
