/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_fmabs_avx2
	.p2align	4
	.type	ouro_fmabs_avx2,@function
ouro_fmabs_avx2:
	testq	%rsi, %rsi
	je	.LBB0_13
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%eax, %eax
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710528, %rcx
	cmpq	$128, %rsi
	jae	.LBB0_6
	xorl	%eax, %eax
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rax
	andq	%rcx, %rax
	xorl	%r9d, %r9d
	.p2align	4
.LBB0_7:
	vmovdqu	(%rdi,%r9), %ymm0
	vmovdqu	32(%rdi,%r9), %ymm1
	vmovdqu	64(%rdi,%r9), %ymm2
	vmovdqu	96(%rdi,%r9), %ymm3
	vmovdqu	(%rdx,%r9), %ymm4
	vmovdqu	32(%rdx,%r9), %ymm5
	vmovdqu	64(%rdx,%r9), %ymm6
	vmovdqu	96(%rdx,%r9), %ymm7
	vpminub	%ymm4, %ymm0, %ymm8
	vpmaxub	%ymm4, %ymm0, %ymm0
	vpsubb	%ymm8, %ymm0, %ymm0
	vpminub	%ymm5, %ymm1, %ymm4
	vpmaxub	%ymm5, %ymm1, %ymm1
	vpsubb	%ymm4, %ymm1, %ymm1
	vpminub	%ymm6, %ymm2, %ymm4
	vpmaxub	%ymm6, %ymm2, %ymm2
	vpsubb	%ymm4, %ymm2, %ymm2
	vpminub	%ymm7, %ymm3, %ymm4
	vpmaxub	%ymm7, %ymm3, %ymm3
	vpsubb	%ymm4, %ymm3, %ymm3
	vmovdqu	%ymm0, (%r8,%r9)
	vmovdqu	%ymm1, 32(%r8,%r9)
	vmovdqu	%ymm2, 64(%r8,%r9)
	vmovdqu	%ymm3, 96(%r8,%r9)
	subq	$-128, %r9
	cmpq	%r9, %rax
	jne	.LBB0_7
	cmpq	%rax, %rsi
	je	.LBB0_13
	testb	$120, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rax, %r9
	addq	$120, %rcx
	movq	%rcx, %rax
	andq	%rsi, %rax
	.p2align	4
.LBB0_11:
	vmovq	(%rdi,%r9), %xmm0
	vmovq	(%rdx,%r9), %xmm1
	vpminub	%xmm1, %xmm0, %xmm2
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpsubb	%xmm2, %xmm0, %xmm0
	vmovq	%xmm0, (%r8,%r9)
	addq	$8, %r9
	cmpq	%r9, %rax
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdi,%rax), %ecx
	movzbl	(%rdx,%rax), %r9d
	movl	%ecx, %r10d
	subl	%r9d, %r10d
	subl	%ecx, %r9d
	cmovbl	%r10d, %r9d
	movb	%r9b, (%r8,%rax)
	incq	%rax
.LBB0_12:
	cmpq	%rax, %rsi
	jne	.LBB0_3
.LBB0_13:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_fmabs_avx2, .Lfunc_end0-ouro_fmabs_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
