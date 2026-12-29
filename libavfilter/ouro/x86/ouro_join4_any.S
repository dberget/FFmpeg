/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_join4_any
	.p2align	4
	.type	ouro_join4_any,@function
ouro_join4_any:
	testq	%rsi, %rsi
	je	.LBB0_7
	movq	24(%rsp), %rax
	movq	8(%rsp), %rcx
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
	movzbl	(%rdi,%r9), %r11d
	movb	%r11b, (%rax,%r9,4)
	movzbl	(%rdx,%r9), %r11d
	movb	%r11b, 1(%rax,%r9,4)
	movzbl	(%r8,%r9), %r11d
	movb	%r11b, 2(%rax,%r9,4)
	movzbl	(%rcx,%r9), %r11d
	movb	%r11b, 3(%rax,%r9,4)
	movzbl	1(%rdi,%r9), %r11d
	movb	%r11b, 4(%rax,%r9,4)
	movzbl	1(%rdx,%r9), %r11d
	movb	%r11b, 5(%rax,%r9,4)
	movzbl	1(%r8,%r9), %r11d
	movb	%r11b, 6(%rax,%r9,4)
	movzbl	1(%rcx,%r9), %r11d
	movb	%r11b, 7(%rax,%r9,4)
	addq	$2, %r9
	cmpq	%r9, %r10
	jne	.LBB0_4
.LBB0_5:
	testb	$1, %sil
	je	.LBB0_7
	movzbl	(%rdi,%r9), %esi
	movb	%sil, (%rax,%r9,4)
	movzbl	(%rdx,%r9), %edx
	movb	%dl, 1(%rax,%r9,4)
	movzbl	(%r8,%r9), %edx
	movb	%dl, 2(%rax,%r9,4)
	movzbl	(%rcx,%r9), %ecx
	movb	%cl, 3(%rax,%r9,4)
.LBB0_7:
	retq
.Lfunc_end0:
	.size	ouro_join4_any, .Lfunc_end0-ouro_join4_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
