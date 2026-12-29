/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	2139095040
	.long	2139095040
	.long	2139095040
	.long	2139095040
	.text
	.globl	ouro_tmodd_any
	.p2align	4
	.type	ouro_tmodd_any,@function
ouro_tmodd_any:
	testq	%rsi, %rsi
	je	.LBB0_1
	cmpq	$8, %rsi
	jae	.LBB0_5
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	jmp	.LBB0_9
.LBB0_1:
	xorl	%ecx, %ecx
	jmp	.LBB0_2
.LBB0_5:
	movabsq	$281474976710648, %rax
	andq	%rsi, %rax
	leaq	(,%rsi,4), %r8
	movabsq	$1125899906842592, %rcx
	andq	%r8, %rcx
	pxor	%xmm0, %xmm0
	xorl	%r8d, %r8d
	movdqa	.LCPI0_0(%rip), %xmm2
	pxor	%xmm1, %xmm1
	.p2align	4
.LBB0_6:
	movdqu	(%rdi,%r8), %xmm3
	movdqu	16(%rdi,%r8), %xmm4
	pand	%xmm2, %xmm3
	pand	%xmm2, %xmm4
	pcmpeqd	%xmm2, %xmm3
	psubd	%xmm3, %xmm0
	pcmpeqd	%xmm2, %xmm4
	psubd	%xmm4, %xmm1
	addq	$32, %r8
	cmpq	%r8, %rcx
	jne	.LBB0_6
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %ecx
	jmp	.LBB0_8
.LBB0_2:
	movl	%ecx, (%rdx)
	retq
.LBB0_8:
	cmpq	%rax, %rsi
	je	.LBB0_2
.LBB0_9:
	movl	(%rdi,%rax,4), %r8d
	notl	%r8d
	andl	$2139095040, %r8d
	cmpl	$1, %r8d
	adcl	$0, %ecx
	incq	%rax
	jmp	.LBB0_8
.Lfunc_end0:
	.size	ouro_tmodd_any, .Lfunc_end0-ouro_tmodd_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
