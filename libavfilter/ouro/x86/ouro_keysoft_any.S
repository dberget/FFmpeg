/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_keysoft_any
	.p2align	4
	.type	ouro_keysoft_any,@function
ouro_keysoft_any:
	testq	%rsi, %rsi
	je	.LBB0_7
	movq	8(%rsp), %rax
	movslq	4(%r8), %r9
	movslq	(%r8), %rcx
	cmpq	$1, %rsi
	jne	.LBB0_3
	xorl	%r8d, %r8d
	jmp	.LBB0_5
.LBB0_3:
	movabsq	$281474976710654, %r10
	andq	%rsi, %r10
	xorl	%r8d, %r8d
	.p2align	4
.LBB0_4:
	movl	(%rdi,%r8,4), %r11d
	cmpq	%r11, %r9
	cmovlq	%r9, %r11
	cmpq	%r11, %rcx
	cmovgq	%rcx, %r11
	subq	%rcx, %r11
	movzbl	(%rdx,%r11), %r11d
	movb	%r11b, (%rax,%r8)
	movl	4(%rdi,%r8,4), %r11d
	cmpq	%r11, %r9
	cmovlq	%r9, %r11
	cmpq	%r11, %rcx
	cmovgq	%rcx, %r11
	subq	%rcx, %r11
	movzbl	(%rdx,%r11), %r11d
	movb	%r11b, 1(%rax,%r8)
	addq	$2, %r8
	cmpq	%r8, %r10
	jne	.LBB0_4
.LBB0_5:
	testb	$1, %sil
	je	.LBB0_7
	movl	(%rdi,%r8,4), %esi
	cmpq	%rsi, %r9
	cmovlq	%r9, %rsi
	cmpq	%rsi, %rcx
	cmovgq	%rcx, %rsi
	subq	%rcx, %rsi
	movzbl	(%rdx,%rsi), %ecx
	movb	%cl, (%rax,%r8)
.LBB0_7:
	retq
.Lfunc_end0:
	.size	ouro_keysoft_any, .Lfunc_end0-ouro_keysoft_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
