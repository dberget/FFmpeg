/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	purechromashift_avx2
	.p2align	4
	.type	purechromashift_avx2,@function
purechromashift_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	movq	%rsi, %rbx
	movslq	(%rdx), %rax
	movq	%rsi, %rbp
	negq	%rbp
	cmpq	%rbp, %rax
	cmovgq	%rax, %rbp
	cmpq	%rsi, %rbp
	movq	%rsi, %r14
	cmovlq	%rbp, %r14
	movq	%rdi, %rcx
	xorl	%r15d, %r15d
	testl	%r14d, %r14d
	movl	$0, %r13d
	cmovgl	%r14d, %r13d
	movq	%r14, %rax
	negq	%rax
	testq	%rax, %rax
	cmovgq	%rax, %r15
	testq	%r14, %r14
	jle	.LBB0_2
	movzbl	(%rcx), %esi
	movq	%r8, %rdi
	movq	%r13, %rdx
	movq	%r8, (%rsp)
	movq	%rcx, %r12
	callq	memset@PLT
	movq	%r12, %rcx
	movq	(%rsp), %r8
.LBB0_2:
	movq	%rbx, %r12
	subq	%r15, %r12
	movq	%r12, %rdx
	subq	%r13, %rdx
	jle	.LBB0_4
	leaq	(%r8,%r13), %rdi
	subq	%r14, %r13
	addq	%rcx, %r13
	movq	%r13, %rsi
	movq	%r8, %r14
	movq	%rcx, %r13
	callq	memcpy@PLT
	movq	%r13, %rcx
	movq	%r14, %r8
.LBB0_4:
	testq	%rbp, %rbp
	js	.LBB0_6
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB0_6:
	addq	%r12, %r8
	movzbl	-1(%rcx,%rbx), %esi
	movq	%r8, %rdi
	movq	%r15, %rdx
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	jmp	memset@PLT
.Lfunc_end0:
	.size	purechromashift_avx2, .Lfunc_end0-purechromashift_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
