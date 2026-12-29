/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ourank3_any
	.p2align	4
	.type	ourank3_any,@function
ourank3_any:
	testq	%rsi, %rsi
	je	.LBB0_13
	movq	8(%rsp), %rax
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710624, %r9
	cmpq	$32, %rsi
	jae	.LBB0_6
	xorl	%ecx, %ecx
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rcx
	andq	%r9, %rcx
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_7:
	movdqu	(%rdi,%r10), %xmm0
	movdqu	16(%rdi,%r10), %xmm1
	movdqu	(%rdx,%r10), %xmm2
	movdqu	16(%rdx,%r10), %xmm3
	movdqu	(%r8,%r10), %xmm4
	movdqu	16(%r8,%r10), %xmm5
	movdqa	%xmm0, %xmm6
	pminub	%xmm2, %xmm6
	movdqa	%xmm1, %xmm7
	pminub	%xmm3, %xmm7
	pmaxub	%xmm2, %xmm0
	pminub	%xmm4, %xmm0
	pmaxub	%xmm6, %xmm0
	pmaxub	%xmm3, %xmm1
	pminub	%xmm5, %xmm1
	pmaxub	%xmm7, %xmm1
	movdqu	%xmm0, (%rax,%r10)
	movdqu	%xmm1, 16(%rax,%r10)
	addq	$32, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_7
	cmpq	%rcx, %rsi
	je	.LBB0_13
	testb	$28, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rcx, %r10
	addq	$28, %r9
	movq	%r9, %rcx
	andq	%rsi, %rcx
	.p2align	4
.LBB0_11:
	movd	(%rdi,%r10), %xmm0
	movd	(%rdx,%r10), %xmm1
	movd	(%r8,%r10), %xmm2
	movdqa	%xmm0, %xmm3
	pminub	%xmm1, %xmm3
	pmaxub	%xmm1, %xmm0
	pminub	%xmm2, %xmm0
	pmaxub	%xmm3, %xmm0
	movd	%xmm0, (%rax,%r10)
	addq	$4, %r10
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
	retq
.Lfunc_end0:
	.size	ourank3_any, .Lfunc_end0-ourank3_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
