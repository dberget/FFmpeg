/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_xfpick8_avx2
	.p2align	4
	.type	ouro_xfpick8_avx2,@function
ouro_xfpick8_avx2:
	testq	%rsi, %rsi
	je	.LBB0_8
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rdx, %rax
	movq	72(%rsp), %r11
	movq	56(%rsp), %rcx
	movl	(%rcx), %ecx
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%r9d, %r9d
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %r9
	andq	%rsi, %r9
	movl	%ecx, -4(%rsp)
	vmovd	%ecx, %xmm0
	vpbroadcastd	%xmm0, %ymm0
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_4:
	vmovdqu	(%r8,%r10,4), %ymm1
	vpmaxud	%ymm0, %ymm1, %ymm2
	vpcmpeqd	%ymm2, %ymm1, %ymm1
	movq	%r11, %rcx
	vmovmskps	%ymm1, %r11d
	notl	%r11d
	testb	$1, %r11b
	movq	%rax, %rbx
	cmovneq	%rdi, %rbx
	testb	$2, %r11b
	movq	%rax, %r14
	cmovneq	%rdi, %r14
	testb	$4, %r11b
	movq	%rax, %r15
	cmovneq	%rdi, %r15
	testb	$8, %r11b
	movq	%rax, %r12
	cmovneq	%rdi, %r12
	testb	$16, %r11b
	movq	%rax, %r13
	cmovneq	%rdi, %r13
	testb	$32, %r11b
	movq	%rax, %rbp
	cmovneq	%rdi, %rbp
	testb	$64, %r11b
	movq	%rax, %rdx
	cmovneq	%rdi, %rdx
	testb	$-128, %r11b
	movq	%rax, %r11
	cmovneq	%rdi, %r11
	movzbl	(%rbx,%r10), %ebx
	vmovd	%ebx, %xmm1
	vpinsrb	$1, 1(%r14,%r10), %xmm1, %xmm1
	vpinsrb	$2, 2(%r15,%r10), %xmm1, %xmm1
	vpinsrb	$3, 3(%r12,%r10), %xmm1, %xmm1
	vpinsrb	$4, 4(%r13,%r10), %xmm1, %xmm1
	vpinsrb	$5, 5(%rbp,%r10), %xmm1, %xmm1
	vpinsrb	$6, 6(%rdx,%r10), %xmm1, %xmm1
	vpinsrb	$7, 7(%r11,%r10), %xmm1, %xmm1
	movq	%rcx, %r11
	vmovq	%xmm1, (%rcx,%r10)
	addq	$8, %r10
	cmpq	%r10, %r9
	jne	.LBB0_4
	cmpq	%r9, %rsi
	movl	-4(%rsp), %ecx
	je	.LBB0_7
	.p2align	4
.LBB0_6:
	cmpl	%ecx, (%r8,%r9,4)
	movq	%rax, %rdx
	cmovbq	%rdi, %rdx
	movzbl	(%rdx,%r9), %edx
	movb	%dl, (%r11,%r9)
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
	.size	ouro_xfpick8_avx2, .Lfunc_end0-ouro_xfpick8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
