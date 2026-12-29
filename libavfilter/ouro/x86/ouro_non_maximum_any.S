/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_non_maximum_any
	.p2align	4
	.type	ouro_non_maximum_any,@function
ouro_non_maximum_any:
	cmpq	$3, %rsi
	jb	.LBB0_13
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	72(%rsp), %rax
	movq	56(%rsp), %rcx
	leaq	4(%rdx), %r9
	leaq	4(%rcx), %r10
	leaq	4(%r8), %r11
	addq	$-2, %rsi
	leaq	2(%rcx), %rbx
	xorl	%r14d, %r14d
	jmp	.LBB0_2
	.p2align	4
.LBB0_11:
	movb	%bpl, 1(%rax,%r14)
	addq	$2, %rdx
	addq	$2, %rbx
	movq	%r15, %r14
	cmpq	%r15, %rsi
	je	.LBB0_12
.LBB0_2:
	leaq	1(%r14), %r15
	movzbl	1(%rdi,%r14), %ebp
	testl	%ebp, %ebp
	je	.LBB0_7
	cmpl	$2, %ebp
	je	.LBB0_6
	cmpl	$1, %ebp
	jne	.LBB0_8
	leaq	(%r8,%r14,2), %r12
	leaq	(%r10,%r14,2), %r13
	jmp	.LBB0_9
	.p2align	4
.LBB0_6:
	leaq	(%r9,%r14,2), %r13
	movq	%rdx, %r12
	jmp	.LBB0_9
	.p2align	4
.LBB0_7:
	movq	56(%rsp), %rcx
	leaq	(%rcx,%r14,2), %r12
	leaq	(%r11,%r14,2), %r13
	jmp	.LBB0_9
	.p2align	4
.LBB0_8:
	leaq	(%r8,%r15,2), %r12
	movq	%rbx, %r13
.LBB0_9:
	movzwl	(%r12), %ebp
	movzwl	(%r13), %r12d
	cmpw	%r12w, %bp
	cmoval	%ebp, %r12d
	movzwl	2(%rdx), %r13d
	movzwl	%r13w, %ecx
	cmpl	$255, %ecx
	movl	$255, %ebp
	cmovbl	%r13d, %ebp
	cmpw	%r12w, %cx
	ja	.LBB0_11
	xorl	%ebp, %ebp
	jmp	.LBB0_11
.LBB0_12:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_13:
	retq
.Lfunc_end0:
	.size	ouro_non_maximum_any, .Lfunc_end0-ouro_non_maximum_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
