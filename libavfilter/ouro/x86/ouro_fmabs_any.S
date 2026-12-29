/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_fmabs_any
	.p2align	4
	.type	ouro_fmabs_any,@function
ouro_fmabs_any:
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
	xorl	%r9d, %r9d
	.p2align	4
.LBB0_7:
	movdqu	(%rdi,%r9), %xmm0
	movdqu	16(%rdi,%r9), %xmm1
	movdqu	(%rdx,%r9), %xmm2
	movdqu	16(%rdx,%r9), %xmm3
	movdqa	%xmm0, %xmm4
	pminub	%xmm2, %xmm4
	pmaxub	%xmm2, %xmm0
	psubb	%xmm4, %xmm0
	movdqa	%xmm1, %xmm2
	pminub	%xmm3, %xmm2
	pmaxub	%xmm3, %xmm1
	psubb	%xmm2, %xmm1
	movdqu	%xmm0, (%r8,%r9)
	movdqu	%xmm1, 16(%r8,%r9)
	addq	$32, %r9
	cmpq	%r9, %rax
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
	movd	(%rdi,%r9), %xmm0
	movd	(%rdx,%r9), %xmm1
	movdqa	%xmm0, %xmm2
	pminub	%xmm1, %xmm2
	pmaxub	%xmm1, %xmm0
	psubb	%xmm2, %xmm0
	movd	%xmm0, (%r8,%r9)
	addq	$4, %r9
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
	retq
.Lfunc_end0:
	.size	ouro_fmabs_any, .Lfunc_end0-ouro_fmabs_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
