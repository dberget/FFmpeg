/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_bltab_any
	.p2align	4
	.type	ouro_bltab_any,@function
ouro_bltab_any:
	testq	%rsi, %rsi
	je	.LBB0_7
	movq	8(%rsp), %rax
	cmpq	$1, %rsi
	jne	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_5
.LBB0_3:
	movabsq	$281474976710654, %r9
	andq	%rsi, %r9
	xorl	%ecx, %ecx
	.p2align	4
.LBB0_4:
	movzbl	(%rdi,%rcx), %r10d
	shll	$8, %r10d
	movzbl	(%rdx,%rcx), %r11d
	addq	%r8, %r10
	movzbl	(%r11,%r10), %r10d
	movb	%r10b, (%rax,%rcx)
	movzbl	1(%rdi,%rcx), %r10d
	shll	$8, %r10d
	movzbl	1(%rdx,%rcx), %r11d
	addq	%r8, %r10
	movzbl	(%r11,%r10), %r10d
	movb	%r10b, 1(%rax,%rcx)
	addq	$2, %rcx
	cmpq	%rcx, %r9
	jne	.LBB0_4
.LBB0_5:
	testb	$1, %sil
	je	.LBB0_7
	movzbl	(%rdi,%rcx), %esi
	shll	$8, %esi
	movzbl	(%rdx,%rcx), %edx
	addq	%rsi, %r8
	movzbl	(%rdx,%r8), %edx
	movb	%dl, (%rax,%rcx)
.LBB0_7:
	retq
.Lfunc_end0:
	.size	ouro_bltab_any, .Lfunc_end0-ouro_bltab_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
