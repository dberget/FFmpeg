/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_pucell_any
	.p2align	4
	.type	ouro_pucell_any,@function
ouro_pucell_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	72(%rsp), %r9
	testq	%rsi, %rsi
	je	.LBB0_1
	movq	%rsi, %r14
	movq	88(%rsp), %rbx
	movq	(%r8), %rax
	movq	8(%r8), %rcx
	movq	%rcx, -8(%rsp)
	movq	16(%r8), %rcx
	movq	%rcx, -16(%rsp)
	movq	24(%r8), %r10
	movq	32(%r8), %rcx
	movq	%rcx, -24(%rsp)
	movq	40(%r8), %rcx
	movq	%rcx, -32(%rsp)
	movabsq	$9223372036854775807, %r8
	xorl	%r13d, %r13d
	jmp	.LBB0_3
	.p2align	4
.LBB0_9:
	movq	%r12, %rbx
	subq	%r9, %rbx
	subq	%r15, %r9
	cmpq	%r9, %rbx
	cmovgq	%rbx, %r9
	movq	-24(%rsp), %rbx
	subq	%r10, %rbx
	subq	-8(%rsp), %r10
	cmpq	%r10, %rbx
	cmovgq	%rbx, %r10
	movq	-32(%rsp), %rbx
	subq	%rsi, %rbx
	subq	-16(%rsp), %rsi
	cmpq	%rsi, %rbx
	cmovgq	%rbx, %rsi
	imulq	%rbp, %rbp
	imulq	%rax, %rax
	addq	%rbp, %rax
	imulq	%rcx, %rcx
	addq	%rax, %rcx
	movq	%r15, %rax
	movq	%rdi, %rbx
	movq	%rcx, (%rdi,%r13,8)
	imulq	%r9, %r9
	imulq	%r10, %r10
	addq	%r9, %r10
	imulq	%rsi, %rsi
	addq	%r10, %rsi
	movq	%r12, %r10
	cmpq	%rsi, %r8
	cmovgeq	%rsi, %r8
	incq	%r13
	cmpq	%r13, %r14
	movq	%r11, %rdi
	je	.LBB0_10
.LBB0_3:
	movq	%rdi, %r11
	movzbl	(%rdi,%r13), %ecx
	shll	$4, %ecx
	movslq	(%rdx,%rcx), %r9
	movq	%rax, %r15
	subq	%r9, %rax
	movq	%r9, %rbp
	movq	%r10, %r12
	subq	%r10, %rbp
	cmpq	%rbp, %rax
	cmovgq	%rax, %rbp
	testq	%rbp, %rbp
	jg	.LBB0_5
	xorl	%ebp, %ebp
.LBB0_5:
	movq	%rbx, %rdi
	movslq	4(%rdx,%rcx), %r10
	movq	-8(%rsp), %rsi
	subq	%r10, %rsi
	movq	%r10, %rax
	subq	-24(%rsp), %rax
	cmpq	%rax, %rsi
	cmovgq	%rsi, %rax
	testq	%rax, %rax
	jg	.LBB0_7
	xorl	%eax, %eax
.LBB0_7:
	movslq	8(%rdx,%rcx), %rsi
	movq	-16(%rsp), %rbx
	subq	%rsi, %rbx
	movq	%rsi, %rcx
	subq	-32(%rsp), %rcx
	cmpq	%rcx, %rbx
	cmovgq	%rbx, %rcx
	testq	%rcx, %rcx
	jg	.LBB0_9
	xorl	%ecx, %ecx
	jmp	.LBB0_9
.LBB0_10:
	cmpq	$1, %r14
	jne	.LBB0_12
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	movq	56(%rsp), %r11
	jmp	.LBB0_14
.LBB0_1:
	xorl	%eax, %eax
	jmp	.LBB0_16
.LBB0_12:
	movabsq	$281474976710654, %rdx
	andq	%r14, %rdx
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	movq	56(%rsp), %r11
	.p2align	4
.LBB0_13:
	movzbl	(%rdi,%rcx), %r10d
	xorl	%r9d, %r9d
	cmpq	%r8, (%rbx,%rcx,8)
	movb	%r10b, (%r11,%rax)
	setle	%r9b
	addq	%rax, %r9
	movzbl	1(%rdi,%rcx), %eax
	movb	%al, (%r11,%r9)
	xorl	%eax, %eax
	cmpq	%r8, 8(%rbx,%rcx,8)
	setle	%al
	addq	%r9, %rax
	addq	$2, %rcx
	cmpq	%rcx, %rdx
	jne	.LBB0_13
.LBB0_14:
	testb	$1, %r14b
	movq	72(%rsp), %r9
	je	.LBB0_16
	movzbl	(%rdi,%rcx), %edx
	movb	%dl, (%r11,%rax)
	xorl	%edx, %edx
	cmpq	%r8, (%rbx,%rcx,8)
	setle	%dl
	addq	%rdx, %rax
.LBB0_16:
	movq	%rax, (%r9)
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_pucell_any, .Lfunc_end0-ouro_pucell_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
