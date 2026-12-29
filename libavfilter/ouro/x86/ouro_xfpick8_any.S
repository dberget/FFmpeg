/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_xfpick8_any
	.p2align	4
	.type	ouro_xfpick8_any,@function
ouro_xfpick8_any:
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
	movzbl	(%r11,%r9), %r11d
	cmpl	%ecx, 4(%r8,%r9,4)
	movb	%r11b, (%rax,%r9)
	movq	%rdx, %r11
	cmovbq	%rdi, %r11
	movzbl	1(%r11,%r9), %r11d
	movb	%r11b, 1(%rax,%r9)
	addq	$2, %r9
	cmpq	%r9, %r10
	jne	.LBB0_4
.LBB0_5:
	testb	$1, %sil
	je	.LBB0_7
	cmpl	%ecx, (%r8,%r9,4)
	cmovbq	%rdi, %rdx
	movzbl	(%rdx,%r9), %ecx
	movb	%cl, (%rax,%r9)
.LBB0_7:
	retq
.Lfunc_end0:
	.size	ouro_xfpick8_any, .Lfunc_end0-ouro_xfpick8_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
