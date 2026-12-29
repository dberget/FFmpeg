/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_xfpick16_avx2
	.p2align	4
	.type	ouro_xfpick16_avx2,@function
ouro_xfpick16_avx2:
	testq	%rsi, %rsi
	je	.LBB0_8
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rdx, %r10
	movq	72(%rsp), %rdx
	movq	56(%rsp), %rcx
	movl	(%rcx), %ecx
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%r9d, %r9d
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %r9
	andq	%rsi, %r9
	movl	%ecx, -12(%rsp)
	vmovd	%ecx, %xmm0
	vpbroadcastd	%xmm0, %ymm0
	leaq	(%rsi,%rsi), %r11
	movabsq	$562949953421296, %rax
	andq	%r11, %rax
	movq	%rax, -8(%rsp)
	xorl	%r11d, %r11d
	.p2align	4
.LBB0_4:
	vmovdqu	(%r8,%r11,2), %ymm1
	vpmaxud	%ymm0, %ymm1, %ymm2
	vpcmpeqd	%ymm2, %ymm1, %ymm1
	vmovmskps	%ymm1, %ebx
	notl	%ebx
	testb	$1, %bl
	movq	%r10, %r14
	cmovneq	%rdi, %r14
	testb	$2, %bl
	movq	%r10, %r15
	cmovneq	%rdi, %r15
	testb	$4, %bl
	movq	%r10, %r12
	cmovneq	%rdi, %r12
	testb	$8, %bl
	movq	%r10, %r13
	cmovneq	%rdi, %r13
	testb	$16, %bl
	movq	%r10, %rbp
	cmovneq	%rdi, %rbp
	testb	$32, %bl
	movq	%rdx, %rcx
	movq	%r10, %rdx
	cmovneq	%rdi, %rdx
	testb	$64, %bl
	movq	%r10, %rax
	cmovneq	%rdi, %rax
	testb	$-128, %bl
	movq	%r10, %rbx
	cmovneq	%rdi, %rbx
	movzwl	(%r14,%r11), %r14d
	vmovd	%r14d, %xmm1
	vpinsrw	$1, 2(%r15,%r11), %xmm1, %xmm1
	vpinsrw	$2, 4(%r12,%r11), %xmm1, %xmm1
	vpinsrw	$3, 6(%r13,%r11), %xmm1, %xmm1
	vpinsrw	$4, 8(%rbp,%r11), %xmm1, %xmm1
	vpinsrw	$5, 10(%rdx,%r11), %xmm1, %xmm1
	movq	%rcx, %rdx
	vpinsrw	$6, 12(%rax,%r11), %xmm1, %xmm1
	vpinsrw	$7, 14(%rbx,%r11), %xmm1, %xmm1
	vmovdqu	%xmm1, (%rcx,%r11)
	addq	$16, %r11
	cmpq	%r11, -8(%rsp)
	jne	.LBB0_4
	cmpq	%r9, %rsi
	movl	-12(%rsp), %ecx
	je	.LBB0_7
	.p2align	4
.LBB0_6:
	cmpl	%ecx, (%r8,%r9,4)
	movq	%r10, %rax
	cmovbq	%rdi, %rax
	movzwl	(%rax,%r9,2), %eax
	movw	%ax, (%rdx,%r9,2)
	incq	%r9
	cmpq	%r9, %rsi
	jne	.LBB0_6
.LBB0_7:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_8:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_xfpick16_avx2, .Lfunc_end0-ouro_xfpick16_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
