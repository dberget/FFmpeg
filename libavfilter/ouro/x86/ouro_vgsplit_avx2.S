/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_vgsplit_avx2
	.p2align	4
	.type	ouro_vgsplit_avx2,@function
ouro_vgsplit_avx2:
	testq	%rsi, %rsi
	je	.LBB0_13
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%eax, %eax
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710640, %rcx
	cmpq	$16, %rsi
	jae	.LBB0_6
	xorl	%eax, %eax
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rax
	andq	%rcx, %rax
	leaq	(%rsi,%rsi), %r10
	movabsq	$562949953421280, %r9
	andq	%r10, %r9
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_7:
	vmovups	(%r8,%r10,4), %ymm0
	vmovups	32(%r8,%r10,4), %ymm1
	vmovups	64(%r8,%r10,4), %ymm2
	vmovups	96(%r8,%r10,4), %ymm3
	vshufps	$136, %ymm1, %ymm0, %ymm4
	vpermpd	$216, %ymm4, %ymm4
	vshufps	$221, %ymm1, %ymm0, %ymm0
	vpermpd	$216, %ymm0, %ymm0
	vshufps	$136, %ymm3, %ymm2, %ymm1
	vpermpd	$216, %ymm1, %ymm1
	vshufps	$221, %ymm3, %ymm2, %ymm2
	vpermpd	$216, %ymm2, %ymm2
	vmovups	%ymm4, (%rdi,%r10,2)
	vmovups	%ymm1, 32(%rdi,%r10,2)
	vmovups	%ymm0, (%rdx,%r10,2)
	vmovups	%ymm2, 32(%rdx,%r10,2)
	addq	$32, %r10
	cmpq	%r10, %r9
	jne	.LBB0_7
	cmpq	%rax, %rsi
	je	.LBB0_13
	testb	$12, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rax, %r9
	addq	$12, %rcx
	movq	%rcx, %rax
	andq	%rsi, %rax
	.p2align	4
.LBB0_11:
	vmovups	(%r8,%r9,8), %xmm0
	vmovups	16(%r8,%r9,8), %xmm1
	vshufps	$136, %xmm1, %xmm0, %xmm2
	vshufps	$221, %xmm1, %xmm0, %xmm0
	vmovups	%xmm2, (%rdi,%r9,4)
	vmovups	%xmm0, (%rdx,%r9,4)
	addq	$4, %r9
	cmpq	%r9, %rax
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movl	(%r8,%rax,8), %ecx
	movl	%ecx, (%rdi,%rax,4)
	movl	4(%r8,%rax,8), %ecx
	movl	%ecx, (%rdx,%rax,4)
	incq	%rax
.LBB0_12:
	cmpq	%rax, %rsi
	jne	.LBB0_3
.LBB0_13:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_vgsplit_avx2, .Lfunc_end0-ouro_vgsplit_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
