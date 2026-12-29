/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_mipick_any
	.p2align	4
	.type	ouro_mipick_any,@function
ouro_mipick_any:
	testq	%rsi, %rsi
	je	.LBB0_6
	cmpq	$9, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_5
.LBB0_3:
	movl	%esi, %eax
	andl	$7, %eax
	movl	$8, %ecx
	cmovneq	%rax, %rcx
	movq	%rsi, %rax
	subq	%rcx, %rax
	xorl	%ecx, %ecx
	.p2align	4
.LBB0_4:
	movdqu	(%rdx,%rcx,4), %xmm0
	movdqu	16(%rdx,%rcx,4), %xmm1
	pshuflw	$232, %xmm0, %xmm0
	pshufhw	$232, %xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshuflw	$232, %xmm1, %xmm1
	pshufhw	$232, %xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpcklqdq	%xmm1, %xmm0
	movdqu	%xmm0, (%rdi,%rcx,2)
	addq	$8, %rcx
	cmpq	%rcx, %rax
	jne	.LBB0_4
	.p2align	4
.LBB0_5:
	movzwl	(%rdx,%rax,4), %ecx
	movw	%cx, (%rdi,%rax,2)
	incq	%rax
	cmpq	%rax, %rsi
	jne	.LBB0_5
.LBB0_6:
	retq
.Lfunc_end0:
	.size	ouro_mipick_any, .Lfunc_end0-ouro_mipick_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
