/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_pglab_avx2
	.p2align	4
	.type	ouro_pglab_avx2,@function
ouro_pglab_avx2:
	testq	%rsi, %rsi
	je	.LBB0_4
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rdx, %rcx
	xorl	%ebx, %ebx
	movl	$2147516417, %r14d
	.p2align	4
.LBB0_2:
	movl	(%rdi,%rbx,4), %eax
	movzbl	%ah, %edx
	movzbl	%al, %r11d
	shrl	$15, %eax
	andl	$510, %eax
	movzwl	(%rcx,%rax), %r9d
	movzwl	(%rcx,%rdx,2), %r10d
	movzwl	(%rcx,%r11,2), %edx
	imull	$27015, %r9d, %eax
	imull	$35149, %r10d, %r11d
	addl	%eax, %r11d
	imull	$3372, %edx, %eax
	addl	%r11d, %eax
	addl	$32767, %eax
	imulq	%r14, %rax
	shrq	$46, %rax
	andl	$-2, %eax
	movzwl	(%r8,%rax), %eax
	imull	$13887, %r9d, %r11d
	imull	$44610, %r10d, %r13d
	addl	%r11d, %r13d
	imull	$7038, %edx, %r11d
	addl	%r13d, %r11d
	addl	$32767, %r11d
	imulq	%r14, %r11
	shrq	$46, %r11
	andl	$-2, %r11d
	movzwl	(%r8,%r11), %r11d
	imull	$5787, %r9d, %r9d
	imull	$18462, %r10d, %r10d
	addl	%r9d, %r10d
	imull	$41286, %edx, %edx
	addl	%r10d, %edx
	addl	$32767, %edx
	imulq	%r14, %rdx
	shrq	$46, %rdx
	andl	$-2, %edx
	movzwl	(%r8,%rdx), %r9d
	imulq	$13792, %rax, %r10
	imulq	$52010, %r11, %rdx
	addq	%r10, %rdx
	imulq	$-267, %r9, %r12
	imulq	$129628, %rax, %r13
	imulq	$-159158, %r11, %r10
	addq	%r13, %r10
	leaq	(%rdx,%r12), %r15
	imulq	$1698, %rax, %rax
	imulq	$51299, %r11, %r13
	addq	%rax, %r13
	imulq	$29530, %r9, %r11
	imulq	$-52997, %r9, %rbp
	addq	%r13, %rbp
	movl	$32767, %r13d
	subl	%r15d, %r13d
	imulq	%r14, %r13
	shrq	$47, %r13
	negl	%r13d
	leaq	(%r12,%rdx), %rax
	addq	$32767, %rax
	movabsq	$-9223231297218904063, %r12
	mulq	%r12
	shrq	$15, %rdx
	testq	%r15, %r15
	cmovnsq	%rdx, %r13
	leaq	(%r10,%r11), %r15
	shlq	$34, %r13
	movl	$32767, %eax
	subq	%r15, %rax
	mulq	%r12
	movq	%rdx, %r9
	shrq	$15, %r9
	negq	%r9
	leaq	(%r11,%r10), %rax
	addq	$32767, %rax
	mulq	%r12
	shrq	$15, %rdx
	testq	%r15, %r15
	cmovsq	%r9, %rdx
	shlq	$17, %rdx
	movabsq	$4294967296, %rax
	addq	%rax, %rdx
	movl	$32767, %eax
	subl	%ebp, %eax
	imulq	%r14, %rax
	shrq	$47, %rax
	negl	%eax
	leal	32767(%rbp), %r9d
	imulq	%r14, %r9
	shrq	$47, %r9
	testq	%rbp, %rbp
	cmovnsq	%r9, %rax
	orq	%r13, %rdx
	shlq	$32, %rax
	movabsq	$140737488355329, %r9
	addq	%r9, %rax
	decq	%rax
	sarq	$32, %rax
	orq	%rax, %rdx
	movq	56(%rsp), %rax
	movq	%rdx, (%rax,%rbx,8)
	incq	%rbx
	cmpq	%rbx, %rsi
	jne	.LBB0_2
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_4:
	retq
.Lfunc_end0:
	.size	ouro_pglab_avx2, .Lfunc_end0-ouro_pglab_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
