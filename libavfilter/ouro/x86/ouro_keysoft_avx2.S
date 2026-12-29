/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_keysoft_avx2
	.p2align	4
	.type	ouro_keysoft_avx2,@function
ouro_keysoft_avx2:
	testq	%rsi, %rsi
	je	.LBB0_9
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rsi, %r10
	movq	56(%rsp), %rsi
	movslq	4(%r8), %rcx
	movslq	(%r8), %r8
	cmpq	$8, %r10
	jae	.LBB0_4
	xorl	%r9d, %r9d
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710648, %r9
	movq	%r10, -8(%rsp)
	andq	%r10, %r9
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_5:
	movl	(%rdi,%r10,4), %r11d
	cmpq	%r11, %rcx
	cmovlq	%rcx, %r11
	movl	4(%rdi,%r10,4), %ebx
	cmpq	%rbx, %rcx
	cmovlq	%rcx, %rbx
	movl	8(%rdi,%r10,4), %r14d
	cmpq	%r14, %rcx
	cmovlq	%rcx, %r14
	movl	12(%rdi,%r10,4), %r15d
	cmpq	%r15, %rcx
	cmovlq	%rcx, %r15
	movl	16(%rdi,%r10,4), %r12d
	cmpq	%r12, %rcx
	cmovlq	%rcx, %r12
	movl	20(%rdi,%r10,4), %r13d
	cmpq	%r13, %rcx
	cmovlq	%rcx, %r13
	movl	24(%rdi,%r10,4), %ebp
	cmpq	%rbp, %rcx
	cmovlq	%rcx, %rbp
	movl	28(%rdi,%r10,4), %eax
	cmpq	%rax, %rcx
	cmovlq	%rcx, %rax
	cmpq	%r11, %r8
	cmovgq	%r8, %r11
	cmpq	%rbx, %r8
	cmovgq	%r8, %rbx
	cmpq	%r14, %r8
	cmovgq	%r8, %r14
	cmpq	%r15, %r8
	cmovgq	%r8, %r15
	cmpq	%r12, %r8
	cmovgq	%r8, %r12
	cmpq	%r13, %r8
	cmovgq	%r8, %r13
	cmpq	%rbp, %r8
	cmovgq	%r8, %rbp
	cmpq	%rax, %r8
	cmovgq	%r8, %rax
	subq	%r8, %r11
	subq	%r8, %rbx
	subq	%r8, %r14
	subq	%r8, %r15
	subq	%r8, %r12
	subq	%r8, %r13
	subq	%r8, %rbp
	subq	%r8, %rax
	movzbl	(%rdx,%r11), %r11d
	vmovd	%r11d, %xmm0
	vpinsrb	$1, (%rdx,%rbx), %xmm0, %xmm0
	vpinsrb	$2, (%rdx,%r14), %xmm0, %xmm0
	vpinsrb	$3, (%rdx,%r15), %xmm0, %xmm0
	vpinsrb	$4, (%rdx,%r12), %xmm0, %xmm0
	vpinsrb	$5, (%rdx,%r13), %xmm0, %xmm0
	vpinsrb	$6, (%rdx,%rbp), %xmm0, %xmm0
	vpinsrb	$7, (%rdx,%rax), %xmm0, %xmm0
	vmovq	%xmm0, (%rsi,%r10)
	addq	$8, %r10
	cmpq	%r10, %r9
	jne	.LBB0_5
	movq	-8(%rsp), %r10
	jmp	.LBB0_7
.LBB0_3:
	movl	(%rdi,%r9,4), %eax
	cmpq	%rax, %rcx
	cmovlq	%rcx, %rax
	cmpq	%rax, %r8
	cmovgq	%r8, %rax
	subq	%r8, %rax
	movzbl	(%rdx,%rax), %eax
	movb	%al, (%rsi,%r9)
	incq	%r9
.LBB0_7:
	cmpq	%r9, %r10
	jne	.LBB0_3
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_9:
	retq
.Lfunc_end0:
	.size	ouro_keysoft_avx2, .Lfunc_end0-ouro_keysoft_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
