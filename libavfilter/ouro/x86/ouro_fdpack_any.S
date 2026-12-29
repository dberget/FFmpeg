/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_fdpack_any
	.p2align	4
	.type	ouro_fdpack_any,@function
ouro_fdpack_any:
	testq	%rsi, %rsi
	je	.LBB0_11
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %rax
	andq	%rsi, %rax
	xorl	%ecx, %ecx
	pxor	%xmm0, %xmm0
	.p2align	4
.LBB0_4:
	movd	(%rdi,%rcx), %xmm1
	punpcklbw	%xmm0, %xmm1
	punpcklwd	%xmm0, %xmm1
	movdqu	(%rdx,%rcx,4), %xmm2
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm2
	movdqu	(%r8,%rcx,4), %xmm1
	paddd	%xmm2, %xmm1
	psrad	$16, %xmm1
	packssdw	%xmm1, %xmm1
	packuswb	%xmm1, %xmm1
	movd	%xmm1, (%rdi,%rcx)
	addq	$4, %rcx
	cmpq	%rcx, %rax
	jne	.LBB0_4
.LBB0_5:
	cmpq	%rax, %rsi
	je	.LBB0_11
.LBB0_6:
	movzbl	(%rdi,%rax), %ecx
	imull	(%rdx,%rax,4), %ecx
	addl	(%r8,%rax,4), %ecx
	shrl	$16, %ecx
	testw	%cx, %cx
	jg	.LBB0_8
	xorl	%ecx, %ecx
.LBB0_8:
	movswl	%cx, %r9d
	cmpl	$255, %r9d
	jl	.LBB0_10
	movl	$255, %ecx
.LBB0_10:
	movb	%cl, (%rdi,%rax)
	incq	%rax
	jmp	.LBB0_5
.LBB0_11:
	retq
.Lfunc_end0:
	.size	ouro_fdpack_any, .Lfunc_end0-ouro_fdpack_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
