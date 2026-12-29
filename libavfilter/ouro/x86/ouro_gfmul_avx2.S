/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_gfmul_avx2
	.p2align	4
	.type	ouro_gfmul_avx2,@function
ouro_gfmul_avx2:
	testq	%rsi, %rsi
	je	.LBB0_13
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%eax, %eax
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710624, %rcx
	cmpq	$32, %rsi
	jae	.LBB0_6
	xorl	%eax, %eax
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rax
	andq	%rcx, %rax
	leaq	(,%rsi,4), %r10
	movabsq	$1125899906842496, %r9
	andq	%r10, %r9
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_7:
	vmovups	(%rdi,%r10), %ymm0
	vmovups	32(%rdi,%r10), %ymm1
	vmovups	64(%rdi,%r10), %ymm2
	vmovups	96(%rdi,%r10), %ymm3
	vmulps	(%rdx,%r10), %ymm0, %ymm0
	vmulps	32(%rdx,%r10), %ymm1, %ymm1
	vmulps	64(%rdx,%r10), %ymm2, %ymm2
	vmulps	96(%rdx,%r10), %ymm3, %ymm3
	vmovups	%ymm0, (%r8,%r10)
	vmovups	%ymm1, 32(%r8,%r10)
	vmovups	%ymm2, 64(%r8,%r10)
	vmovups	%ymm3, 96(%r8,%r10)
	subq	$-128, %r10
	cmpq	%r10, %r9
	jne	.LBB0_7
	cmpq	%rax, %rsi
	je	.LBB0_13
	testb	$28, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rax, %r9
	addq	$28, %rcx
	movq	%rcx, %rax
	andq	%rsi, %rax
	.p2align	4
.LBB0_11:
	vmovups	(%rdi,%r9,4), %xmm0
	vmulps	(%rdx,%r9,4), %xmm0, %xmm0
	vmovups	%xmm0, (%r8,%r9,4)
	addq	$4, %r9
	cmpq	%r9, %rax
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	vmovss	(%rdi,%rax,4), %xmm0
	vmulss	(%rdx,%rax,4), %xmm0, %xmm0
	vmovss	%xmm0, (%r8,%rax,4)
	incq	%rax
.LBB0_12:
	cmpq	%rax, %rsi
	jne	.LBB0_3
.LBB0_13:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_gfmul_avx2, .Lfunc_end0-ouro_gfmul_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
