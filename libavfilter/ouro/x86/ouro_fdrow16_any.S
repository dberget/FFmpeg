/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_fdrow16_any
	.p2align	4
	.type	ouro_fdrow16_any,@function
ouro_fdrow16_any:
	testq	%rsi, %rsi
	je	.LBB0_7
	movl	(%rdx), %eax
	movl	4(%rdx), %ecx
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%edx, %edx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710648, %rdx
	andq	%rsi, %rdx
	movd	%eax, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movd	%ecx, %xmm1
	pshufd	$0, %xmm1, %xmm1
	leaq	(%rsi,%rsi), %r9
	movabsq	$562949953421296, %r8
	andq	%r9, %r8
	xorl	%r9d, %r9d
	pxor	%xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm3
	.p2align	4
.LBB0_5:
	movdqu	(%rdi,%r9), %xmm4
	movdqa	%xmm4, %xmm5
	punpcklwd	%xmm2, %xmm5
	punpckhwd	%xmm2, %xmm4
	movdqa	%xmm0, %xmm6
	pmuludq	%xmm4, %xmm6
	pshufd	$232, %xmm6, %xmm6
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm6
	movdqa	%xmm0, %xmm4
	pmuludq	%xmm5, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pshufd	$245, %xmm5, %xmm5
	pmuludq	%xmm3, %xmm5
	pshufd	$232, %xmm5, %xmm5
	punpckldq	%xmm5, %xmm4
	paddd	%xmm1, %xmm4
	paddd	%xmm1, %xmm6
	psrad	$16, %xmm6
	psrad	$16, %xmm4
	packssdw	%xmm6, %xmm4
	movdqu	%xmm4, (%rdi,%r9)
	addq	$16, %r9
	cmpq	%r9, %r8
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_3:
	movzwl	(%rdi,%rdx,2), %r8d
	imull	%eax, %r8d
	addl	%ecx, %r8d
	shrl	$16, %r8d
	movw	%r8w, (%rdi,%rdx,2)
	incq	%rdx
.LBB0_6:
	cmpq	%rdx, %rsi
	jne	.LBB0_3
.LBB0_7:
	retq
.Lfunc_end0:
	.size	ouro_fdrow16_any, .Lfunc_end0-ouro_fdrow16_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
