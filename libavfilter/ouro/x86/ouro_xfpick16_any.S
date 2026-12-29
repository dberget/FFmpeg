/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_xfpick16_any
	.p2align	4
	.type	ouro_xfpick16_any,@function
ouro_xfpick16_any:
	testq	%rsi, %rsi
	je	.LBB0_7
	movq	24(%rsp), %rax
	movq	8(%rsp), %rcx
	movl	(%rcx), %ecx
	cmpq	$1, %rsi
	jne	.LBB0_3
	xorl	%r9d, %r9d
	jmp	.LBB0_5
.LBB0_3:
	movabsq	$281474976710654, %r10
	andq	%rsi, %r10
	xorl	%r9d, %r9d
	.p2align	4
.LBB0_4:
	cmpl	%ecx, (%r8,%r9,4)
	movq	%rdx, %r11
	cmovbq	%rdi, %r11
	movzwl	(%r11,%r9,2), %r11d
	cmpl	%ecx, 4(%r8,%r9,4)
	movw	%r11w, (%rax,%r9,2)
	movq	%rdx, %r11
	cmovbq	%rdi, %r11
	movzwl	2(%r11,%r9,2), %r11d
	movw	%r11w, 2(%rax,%r9,2)
	addq	$2, %r9
	cmpq	%r9, %r10
	jne	.LBB0_4
.LBB0_5:
	testb	$1, %sil
	je	.LBB0_7
	cmpl	%ecx, (%r8,%r9,4)
	cmovbq	%rdi, %rdx
	movzwl	(%rdx,%r9,2), %ecx
	movw	%cx, (%rax,%r9,2)
.LBB0_7:
	retq
.Lfunc_end0:
	.size	ouro_xfpick16_any, .Lfunc_end0-ouro_xfpick16_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
