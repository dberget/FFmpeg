/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_gfmul_any
	.p2align	4
	.type	ouro_gfmul_any,@function
ouro_gfmul_any:
	testq	%rsi, %rsi
	je	.LBB0_7
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%eax, %eax
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710648, %rax
	andq	%rsi, %rax
	leaq	(,%rsi,4), %r9
	movabsq	$1125899906842592, %rcx
	andq	%r9, %rcx
	xorl	%r9d, %r9d
	.p2align	4
.LBB0_5:
	movups	(%rdi,%r9), %xmm0
	movups	16(%rdi,%r9), %xmm1
	movups	(%rdx,%r9), %xmm2
	mulps	%xmm0, %xmm2
	movups	16(%rdx,%r9), %xmm0
	mulps	%xmm1, %xmm0
	movups	%xmm2, (%r8,%r9)
	movups	%xmm0, 16(%r8,%r9)
	addq	$32, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_3:
	movss	(%rdi,%rax,4), %xmm0
	mulss	(%rdx,%rax,4), %xmm0
	movss	%xmm0, (%r8,%rax,4)
	incq	%rax
.LBB0_6:
	cmpq	%rax, %rsi
	jne	.LBB0_3
.LBB0_7:
	retq
.Lfunc_end0:
	.size	ouro_gfmul_any, .Lfunc_end0-ouro_gfmul_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
