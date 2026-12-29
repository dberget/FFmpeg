/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_bilreal16_any
	.p2align	4
	.type	ouro_bilreal16_any,@function
ouro_bilreal16_any:
	testq	%rsi, %rsi
	je	.LBB0_7
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%eax, %eax
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710648, %rax
	andq	%rsi, %rax
	leaq	(%rsi,%rsi), %r8
	movabsq	$562949953421296, %rcx
	andq	%r8, %rcx
	xorl	%r8d, %r8d
	pxor	%xmm0, %xmm0
	.p2align	4
.LBB0_5:
	movq	(%rdi,%r8), %xmm1
	movq	8(%rdi,%r8), %xmm2
	punpcklwd	%xmm0, %xmm1
	cvtdq2ps	%xmm1, %xmm1
	punpcklwd	%xmm0, %xmm2
	cvtdq2ps	%xmm2, %xmm2
	movups	%xmm1, (%rdx,%r8,2)
	movups	%xmm2, 16(%rdx,%r8,2)
	addq	$16, %r8
	cmpq	%r8, %rcx
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_3:
	movzwl	(%rdi,%rax,2), %ecx
	xorps	%xmm0, %xmm0
	cvtsi2ss	%ecx, %xmm0
	movss	%xmm0, (%rdx,%rax,4)
	incq	%rax
.LBB0_6:
	cmpq	%rax, %rsi
	jne	.LBB0_3
.LBB0_7:
	retq
.Lfunc_end0:
	.size	ouro_bilreal16_any, .Lfunc_end0-ouro_bilreal16_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
