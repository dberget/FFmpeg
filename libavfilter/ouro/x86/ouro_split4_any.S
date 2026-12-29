/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_split4_any
	.p2align	4
	.type	ouro_split4_any,@function
ouro_split4_any:
	cmpq	$4, %rsi
	jb	.LBB0_3
	movq	24(%rsp), %rax
	movq	8(%rsp), %rcx
	shrq	$2, %rsi
	xorl	%r9d, %r9d
	.p2align	4
.LBB0_2:
	movzbl	(%rdi,%r9,4), %r10d
	movb	%r10b, (%rdx,%r9)
	movzbl	1(%rdi,%r9,4), %r10d
	movb	%r10b, (%r8,%r9)
	movzbl	2(%rdi,%r9,4), %r10d
	movb	%r10b, (%rcx,%r9)
	movzbl	3(%rdi,%r9,4), %r10d
	movb	%r10b, (%rax,%r9)
	incq	%r9
	cmpq	%r9, %rsi
	jne	.LBB0_2
.LBB0_3:
	retq
.Lfunc_end0:
	.size	ouro_split4_any, .Lfunc_end0-ouro_split4_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
