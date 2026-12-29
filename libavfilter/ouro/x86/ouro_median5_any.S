/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_median5_any
	.p2align	4
	.type	ouro_median5_any,@function
ouro_median5_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$40, %rsp
	movq	%rdi, -112(%rsp)
	movq	%rsi, -120(%rsp)
	testq	%rsi, %rsi
	je	.LBB0_14
	movq	%r8, %r14
	movq	%rdx, %rbx
	movq	112(%rsp), %r11
	movq	96(%rsp), %rdi
	movq	-120(%rsp), %rcx
	cmpq	$4, %rcx
	jae	.LBB0_3
	xorl	%r15d, %r15d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %r13
	cmpq	$16, %rcx
	jae	.LBB0_5
	xorl	%r15d, %r15d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rcx, %r15
	andq	%r13, %r15
	xorl	%eax, %eax
	movq	208(%rsp), %rdx
	movq	192(%rsp), %rsi
	movq	176(%rsp), %r8
	movq	160(%rsp), %r9
	movq	144(%rsp), %r10
	movq	-112(%rsp), %r12
	.p2align	4
.LBB0_6:
	movdqu	(%r12,%rax), %xmm2
	movdqu	(%rbx,%rax), %xmm0
	movdqa	%xmm2, %xmm3
	pminub	%xmm0, %xmm3
	pmaxub	%xmm0, %xmm2
	movdqu	(%r14,%rax), %xmm0
	movdqu	(%rdi,%rax), %xmm1
	movdqa	%xmm0, %xmm4
	pminub	%xmm1, %xmm4
	pmaxub	%xmm1, %xmm0
	movdqa	%xmm3, %xmm1
	pminub	%xmm4, %xmm1
	pmaxub	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	pminub	%xmm0, %xmm3
	pmaxub	%xmm2, %xmm0
	movdqa	%xmm3, %xmm2
	pminub	%xmm4, %xmm2
	pmaxub	%xmm4, %xmm3
	movdqu	(%r11,%rax), %xmm4
	movdqa	%xmm1, %xmm5
	pminub	%xmm4, %xmm5
	pmaxub	%xmm4, %xmm1
	movdqa	%xmm3, %xmm4
	pminub	%xmm1, %xmm4
	pmaxub	%xmm3, %xmm1
	movdqa	%xmm2, %xmm3
	pminub	%xmm4, %xmm3
	pmaxub	%xmm2, %xmm4
	movdqa	%xmm0, %xmm2
	pminub	%xmm1, %xmm2
	pmaxub	%xmm0, %xmm1
	movdqu	%xmm5, 2(%r10,%rax)
	movdqu	%xmm3, 2(%r9,%rax)
	movdqu	%xmm4, 2(%r8,%rax)
	movdqu	%xmm2, 2(%rsi,%rax)
	movdqu	%xmm1, 2(%rdx,%rax)
	addq	$16, %rax
	cmpq	%rax, %r15
	jne	.LBB0_6
	cmpq	%r15, %rcx
	je	.LBB0_14
	testb	$12, -120(%rsp)
	je	.LBB0_12
.LBB0_9:
	addq	$12, %r13
	movq	-120(%rsp), %r10
	andq	%r10, %r13
	movq	144(%rsp), %rax
	addq	$2, %rax
	movq	160(%rsp), %rcx
	leaq	2(%rcx), %rsi
	movq	176(%rsp), %rcx
	leaq	2(%rcx), %r9
	movq	192(%rsp), %rcx
	leaq	2(%rcx), %r12
	movq	208(%rsp), %rcx
	movq	%r13, %r10
	leaq	2(%rcx), %r13
	movq	-112(%rsp), %rbp
	movq	%rbx, -96(%rsp)
	movq	%rbx, %rdx
	movq	%r14, -80(%rsp)
	movq	%r14, %r8
	movq	%rdi, %r14
	movq	%r10, %rdi
	.p2align	4
.LBB0_10:
	movd	(%rbp,%r15), %xmm2
	movd	(%rdx,%r15), %xmm0
	movdqa	%xmm2, %xmm3
	pminub	%xmm0, %xmm3
	pmaxub	%xmm0, %xmm2
	movd	(%r8,%r15), %xmm0
	movd	(%r14,%r15), %xmm1
	movdqa	%xmm0, %xmm4
	pminub	%xmm1, %xmm4
	pmaxub	%xmm1, %xmm0
	movdqa	%xmm3, %xmm1
	pminub	%xmm4, %xmm1
	pmaxub	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	pminub	%xmm0, %xmm3
	pmaxub	%xmm2, %xmm0
	movdqa	%xmm3, %xmm2
	pminub	%xmm4, %xmm2
	pmaxub	%xmm4, %xmm3
	movd	(%r11,%r15), %xmm4
	movdqa	%xmm1, %xmm5
	pminub	%xmm4, %xmm5
	pmaxub	%xmm4, %xmm1
	movdqa	%xmm3, %xmm4
	pminub	%xmm1, %xmm4
	pmaxub	%xmm3, %xmm1
	movdqa	%xmm2, %xmm3
	pminub	%xmm4, %xmm3
	pmaxub	%xmm2, %xmm4
	movdqa	%xmm0, %xmm2
	pminub	%xmm1, %xmm2
	pmaxub	%xmm0, %xmm1
	movd	%xmm5, (%rax,%r15)
	movd	%xmm3, (%rsi,%r15)
	movd	%xmm4, (%r9,%r15)
	movd	%xmm2, (%r12,%r15)
	movd	%xmm1, (%r13,%r15)
	addq	$4, %rax
	addq	$4, %rsi
	addq	$4, %r9
	addq	$4, %r12
	addq	$4, %r13
	addq	$-4, %r10
	addq	$4, %r11
	addq	$4, %r14
	addq	$4, %r8
	addq	$4, %rdx
	addq	$4, %rbp
	cmpq	%r10, %r15
	jne	.LBB0_10
	movq	%rdi, %r15
	cmpq	%rdi, -120(%rsp)
	movq	-80(%rsp), %r14
	movq	-96(%rsp), %rbx
	movq	112(%rsp), %r11
	movq	96(%rsp), %rdi
	je	.LBB0_14
.LBB0_12:
	movq	208(%rsp), %rax
	leaq	2(%rax), %rcx
	movq	192(%rsp), %rax
	leaq	2(%rax), %rsi
	movq	176(%rsp), %rax
	leaq	2(%rax), %r12
	movq	160(%rsp), %rax
	leaq	2(%rax), %r13
	movq	144(%rsp), %rax
	leaq	2(%rax), %rbp
	movq	-120(%rsp), %rax
	.p2align	4
.LBB0_13:
	movq	%rbx, -96(%rsp)
	movq	%r14, -80(%rsp)
	movq	-112(%rsp), %rdx
	movzbl	(%rdx,%r15), %edx
	movzbl	(%rbx,%r15), %r9d
	cmpb	%r9b, %dl
	movl	%r9d, %ebx
	cmoval	%edx, %r9d
	cmovbl	%edx, %ebx
	movzbl	(%r14,%r15), %r8d
	movzbl	(%rdi,%r15), %edx
	cmpb	%dl, %r8b
	movl	%edx, %r14d
	cmovbl	%r8d, %r14d
	cmoval	%r8d, %edx
	cmpb	%r14b, %bl
	movl	%r14d, %r8d
	cmovbl	%ebx, %r8d
	cmoval	%ebx, %r14d
	cmpb	%dl, %r9b
	movl	%edx, %ebx
	cmovbl	%r9d, %ebx
	cmoval	%r9d, %edx
	cmpb	%r14b, %bl
	movl	%r14d, %r9d
	cmovbl	%ebx, %r9d
	cmovbel	%r14d, %ebx
	movzbl	(%r11,%r15), %r14d
	cmpb	%r14b, %r8b
	movl	%r14d, %r10d
	cmovbl	%r8d, %r10d
	cmovbel	%r14d, %r8d
	cmpb	%r8b, %bl
	movl	%r8d, %r14d
	cmovbl	%ebx, %r14d
	cmoval	%ebx, %r8d
	cmpb	%r14b, %r9b
	movl	%r14d, %ebx
	cmovbl	%r9d, %ebx
	cmoval	%r9d, %r14d
	cmpb	%r8b, %dl
	movl	%r8d, %r9d
	cmovbl	%edx, %r9d
	cmoval	%edx, %r8d
	movb	%r10b, (%rbp,%r15)
	movb	%bl, (%r13,%r15)
	movq	-96(%rsp), %rbx
	movb	%r14b, (%r12,%r15)
	movq	-80(%rsp), %r14
	movb	%r9b, (%rsi,%r15)
	movb	%r8b, (%rcx,%r15)
	decq	%rax
	incq	%rcx
	incq	%rsi
	incq	%r12
	incq	%r13
	incq	%rbp
	incq	%r11
	incq	%rdi
	incq	%r14
	incq	%rbx
	incq	-112(%rsp)
	cmpq	%rax, %r15
	jne	.LBB0_13
.LBB0_14:
	movq	144(%rsp), %r12
	movzbl	2(%r12), %eax
	movb	%al, (%r12)
	movq	-120(%rsp), %r10
	movzbl	1(%r12,%r10), %eax
	movb	%al, 2(%r12,%r10)
	movzbl	2(%r12), %eax
	movb	%al, 1(%r12)
	movzbl	1(%r12,%r10), %eax
	movb	%al, 3(%r12,%r10)
	movq	160(%rsp), %r14
	movzbl	2(%r14), %eax
	movb	%al, (%r14)
	movzbl	1(%r14,%r10), %eax
	movb	%al, 2(%r14,%r10)
	movzbl	2(%r14), %eax
	movb	%al, 1(%r14)
	movzbl	1(%r14,%r10), %eax
	movb	%al, 3(%r14,%r10)
	movq	176(%rsp), %r11
	movzbl	2(%r11), %eax
	movb	%al, (%r11)
	movzbl	1(%r11,%r10), %eax
	movb	%al, 2(%r11,%r10)
	movzbl	2(%r11), %eax
	movb	%al, 1(%r11)
	movzbl	1(%r11,%r10), %eax
	movb	%al, 3(%r11,%r10)
	movq	192(%rsp), %rbx
	movzbl	2(%rbx), %ebp
	movb	%bpl, (%rbx)
	movzbl	1(%rbx,%r10), %eax
	movb	%al, 2(%rbx,%r10)
	movzbl	2(%rbx), %eax
	movb	%al, -112(%rsp)
	movb	%al, 1(%rbx)
	movzbl	1(%rbx,%r10), %eax
	movb	%al, 3(%rbx,%r10)
	movq	208(%rsp), %r9
	movzbl	2(%r9), %eax
	movb	%al, (%r9)
	movzbl	1(%r9,%r10), %eax
	movb	%al, 2(%r9,%r10)
	movzbl	2(%r9), %eax
	movb	%al, 1(%r9)
	movzbl	1(%r9,%r10), %eax
	movb	%al, 3(%r9,%r10)
	testq	%r10, %r10
	je	.LBB0_35
	movq	128(%rsp), %rcx
	movzbl	3(%rbx), %r8d
	cmpq	$16, %r10
	jae	.LBB0_17
	xorl	%r15d, %r15d
	movzbl	-112(%rsp), %eax
	jmp	.LBB0_21
.LBB0_17:
	movabsq	$281474976710640, %r15
	andq	%r10, %r15
	movzbl	%r8b, %eax
	movd	%eax, %xmm4
	pslldq	$15, %xmm4
	movzbl	-112(%rsp), %eax
	movd	%eax, %xmm5
	pslldq	$15, %xmm5
	movzbl	%bpl, %eax
	movd	%eax, %xmm7
	pslldq	$15, %xmm7
	xorl	%r8d, %r8d
	movdqa	%xmm5, %xmm11
	.p2align	4
.LBB0_18:
	movdqa	%xmm4, %xmm0
	movdqu	(%r12,%r8), %xmm1
	movdqu	1(%r12,%r8), %xmm2
	movdqu	2(%r12,%r8), %xmm3
	movdqu	3(%r12,%r8), %xmm4
	movdqa	%xmm1, %xmm6
	pminub	%xmm2, %xmm6
	pmaxub	%xmm2, %xmm1
	movdqa	%xmm3, %xmm2
	pminub	%xmm4, %xmm2
	pmaxub	%xmm4, %xmm3
	movdqa	%xmm6, %xmm4
	pminub	%xmm2, %xmm4
	pmaxub	%xmm6, %xmm2
	movdqa	%xmm1, %xmm6
	pminub	%xmm3, %xmm6
	pmaxub	%xmm2, %xmm6
	pmaxub	%xmm1, %xmm3
	movdqu	4(%r12,%r8), %xmm1
	pmaxub	%xmm4, %xmm1
	pmaxub	%xmm6, %xmm1
	movdqa	%xmm3, %xmm6
	pminub	%xmm1, %xmm6
	pmaxub	%xmm3, %xmm1
	movdqa	%xmm1, -112(%rsp)
	movdqu	(%r14,%r8), %xmm3
	movdqu	1(%r14,%r8), %xmm4
	movdqu	2(%r14,%r8), %xmm1
	movdqu	3(%r14,%r8), %xmm8
	movdqa	%xmm3, %xmm9
	pminub	%xmm4, %xmm9
	pmaxub	%xmm4, %xmm3
	movdqa	%xmm1, %xmm4
	pminub	%xmm8, %xmm4
	pmaxub	%xmm8, %xmm1
	movdqa	%xmm9, %xmm8
	pminub	%xmm4, %xmm8
	pmaxub	%xmm9, %xmm4
	movdqa	%xmm3, %xmm9
	pminub	%xmm1, %xmm9
	pmaxub	%xmm3, %xmm1
	movdqa	%xmm9, %xmm10
	pminub	%xmm4, %xmm10
	pmaxub	%xmm4, %xmm9
	movdqu	4(%r14,%r8), %xmm2
	pmaxub	%xmm8, %xmm2
	movdqa	%xmm9, %xmm3
	pminub	%xmm2, %xmm3
	pmaxub	%xmm10, %xmm3
	pmaxub	%xmm9, %xmm2
	movdqa	%xmm1, %xmm10
	pminub	%xmm2, %xmm10
	pmaxub	%xmm1, %xmm2
	movdqa	%xmm2, -48(%rsp)
	movdqu	(%r11,%r8), %xmm1
	movdqu	1(%r11,%r8), %xmm8
	movdqu	2(%r11,%r8), %xmm13
	movdqu	3(%r11,%r8), %xmm9
	movdqa	%xmm1, %xmm12
	pminub	%xmm8, %xmm12
	pmaxub	%xmm8, %xmm1
	movdqa	%xmm13, %xmm8
	pminub	%xmm9, %xmm8
	pmaxub	%xmm9, %xmm13
	movdqa	%xmm12, %xmm9
	pminub	%xmm8, %xmm9
	pmaxub	%xmm12, %xmm8
	movdqa	%xmm1, %xmm14
	pminub	%xmm13, %xmm14
	pmaxub	%xmm1, %xmm13
	movdqa	%xmm14, %xmm1
	pminub	%xmm8, %xmm1
	pmaxub	%xmm8, %xmm14
	movdqu	4(%r11,%r8), %xmm12
	pmaxub	%xmm9, %xmm12
	movdqa	%xmm14, %xmm9
	pminub	%xmm12, %xmm9
	pmaxub	%xmm14, %xmm12
	pminub	%xmm13, %xmm12
	movdqa	%xmm1, %xmm13
	pminub	%xmm9, %xmm13
	pmaxub	%xmm1, %xmm9
	movdqu	4(%rbx,%r8), %xmm4
	movdqa	%xmm4, %xmm8
	pslldq	$1, %xmm8
	psrldq	$15, %xmm0
	por	%xmm8, %xmm0
	movdqa	%xmm0, %xmm8
	pslldq	$1, %xmm8
	psrldq	$15, %xmm5
	por	%xmm8, %xmm5
	movdqa	%xmm5, -80(%rsp)
	movdqa	%xmm5, %xmm14
	movdqa	%xmm5, %xmm15
	pslldq	$1, %xmm5
	psrldq	$15, %xmm11
	movdqa	%xmm11, %xmm8
	por	%xmm5, %xmm8
	movdqa	%xmm8, %xmm5
	pslldq	$1, %xmm5
	psrldq	$15, %xmm7
	por	%xmm5, %xmm7
	movdqa	%xmm7, %xmm5
	pminub	%xmm8, %xmm5
	pmaxub	%xmm8, %xmm7
	movdqa	%xmm0, -96(%rsp)
	pminub	%xmm0, %xmm14
	pmaxub	%xmm0, %xmm15
	pminub	%xmm7, %xmm15
	movdqa	%xmm5, %xmm7
	pminub	%xmm14, %xmm7
	pmaxub	%xmm5, %xmm14
	movdqa	%xmm15, %xmm5
	pminub	%xmm14, %xmm5
	pmaxub	%xmm15, %xmm14
	movdqa	%xmm7, %xmm11
	pmaxub	%xmm4, %xmm7
	pminub	%xmm14, %xmm7
	movdqa	%xmm5, %xmm15
	pminub	%xmm7, %xmm15
	pmaxub	%xmm5, %xmm7
	movdqu	(%r9,%r8), %xmm5
	movdqu	1(%r9,%r8), %xmm14
	movdqa	%xmm5, %xmm2
	pminub	%xmm14, %xmm2
	pmaxub	%xmm14, %xmm5
	movdqu	2(%r9,%r8), %xmm1
	movdqu	3(%r9,%r8), %xmm14
	movdqa	%xmm1, %xmm0
	pminub	%xmm14, %xmm0
	pmaxub	%xmm14, %xmm1
	pminub	%xmm5, %xmm1
	movdqa	%xmm2, %xmm14
	pminub	%xmm0, %xmm14
	pmaxub	%xmm2, %xmm0
	movdqa	%xmm1, %xmm2
	pminub	%xmm0, %xmm2
	pmaxub	%xmm1, %xmm0
	movdqu	4(%r9,%r8), %xmm1
	movdqa	%xmm14, %xmm5
	pminub	%xmm1, %xmm5
	pmaxub	%xmm1, %xmm14
	pminub	%xmm0, %xmm14
	pminub	%xmm2, %xmm14
	pminub	%xmm4, %xmm11
	movdqa	%xmm11, %xmm0
	pminub	%xmm13, %xmm0
	pmaxub	%xmm13, %xmm11
	movdqa	%xmm6, %xmm1
	pminub	%xmm3, %xmm1
	pmaxub	%xmm0, %xmm1
	pmaxub	%xmm6, %xmm3
	movdqa	%xmm5, %xmm0
	pminub	%xmm15, %xmm0
	pmaxub	%xmm15, %xmm5
	movdqa	%xmm9, %xmm6
	pminub	%xmm10, %xmm6
	pmaxub	%xmm10, %xmm9
	pminub	%xmm5, %xmm9
	movdqa	-112(%rsp), %xmm2
	movdqa	%xmm2, %xmm5
	pminub	%xmm7, %xmm5
	pmaxub	%xmm2, %xmm7
	movdqa	%xmm14, %xmm2
	pminub	%xmm12, %xmm2
	pmaxub	%xmm12, %xmm14
	pminub	%xmm7, %xmm14
	movdqa	%xmm11, %xmm7
	pminub	%xmm3, %xmm7
	pmaxub	%xmm1, %xmm7
	pmaxub	%xmm11, %xmm3
	movdqa	%xmm0, %xmm10
	pminub	%xmm6, %xmm10
	pmaxub	%xmm7, %xmm10
	pmaxub	%xmm0, %xmm6
	movdqa	%xmm5, %xmm7
	pminub	%xmm2, %xmm7
	pmaxub	%xmm5, %xmm2
	movdqa	%xmm9, %xmm11
	pminub	%xmm6, %xmm11
	pmaxub	%xmm9, %xmm6
	movdqa	%xmm14, %xmm9
	pminub	%xmm2, %xmm9
	pmaxub	%xmm14, %xmm2
	pminub	-48(%rsp), %xmm2
	movdqa	%xmm3, %xmm0
	pminub	%xmm11, %xmm0
	pmaxub	%xmm3, %xmm11
	pmaxub	%xmm10, %xmm7
	pmaxub	%xmm0, %xmm7
	pminub	%xmm10, %xmm0
	movdqa	%xmm11, %xmm1
	pminub	%xmm6, %xmm1
	pmaxub	%xmm6, %xmm11
	movdqa	%xmm9, %xmm3
	pminub	%xmm2, %xmm3
	pminub	%xmm1, %xmm3
	pmaxub	%xmm0, %xmm3
	pmaxub	%xmm9, %xmm2
	pminub	%xmm11, %xmm2
	pminub	%xmm2, %xmm7
	pmaxub	%xmm3, %xmm7
	movdqu	%xmm7, (%rcx,%r8)
	movdqa	-80(%rsp), %xmm11
	addq	$16, %r8
	movdqa	-96(%rsp), %xmm5
	movdqa	%xmm8, %xmm7
	cmpq	%r8, %r15
	jne	.LBB0_18
	movdqa	%xmm4, -32(%rsp)
	cmpq	%r15, %r10
	jne	.LBB0_20
.LBB0_35:
	addq	$40, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB0_20:
	movzbl	-17(%rsp), %r8d
	movzbl	-18(%rsp), %eax
	movb	%al, -112(%rsp)
	movzbl	-20(%rsp), %ebp
	movzbl	-19(%rsp), %eax
.LBB0_21:
	movb	%al, -96(%rsp)
	addq	$4, %r9
	addq	$4, %r11
	addq	$4, %r14
	addq	$4, %rbx
	addq	$4, %r12
	movq	%r15, -80(%rsp)
	jmp	.LBB0_22
	.p2align	4
.LBB0_34:
	cmpb	%dil, %r8b
	cmovbl	%r8d, %edi
	cmpb	%r9b, %r15b
	cmovbl	%r15d, %r9d
	cmpb	%dil, %sil
	cmoval	%esi, %edi
	cmpb	%al, %r9b
	cmovael	%eax, %r9d
	cmpb	%r9b, %dil
	cmoval	%edi, %r9d
	movq	-8(%rsp), %rcx
	movq	-80(%rsp), %r15
	movb	%r9b, (%rcx,%r15)
	incq	%rcx
	movq	32(%rsp), %r9
	incq	%r9
	incq	%r11
	incq	%r14
	movq	24(%rsp), %rbx
	incq	%rbx
	incq	%r12
	decq	%r10
	movzbl	-48(%rsp), %ebp
	cmpq	%r10, %r15
	movl	-52(%rsp), %r8d
	je	.LBB0_35
.LBB0_22:
	movq	%rcx, -8(%rsp)
	movzbl	-4(%r12,%r15), %eax
	movzbl	-3(%r12,%r15), %ecx
	cmpb	%cl, %al
	movl	%ecx, %edx
	cmoval	%eax, %ecx
	cmovbl	%eax, %edx
	movzbl	-2(%r12,%r15), %esi
	movzbl	-1(%r12,%r15), %eax
	cmpb	%al, %sil
	movl	%eax, %edi
	cmovbl	%esi, %edi
	cmoval	%esi, %eax
	cmpb	%dil, %dl
	movl	%edi, %r13d
	cmovbl	%edx, %r13d
	cmoval	%edx, %edi
	cmpb	%al, %cl
	movl	%eax, %edx
	cmovbl	%ecx, %edx
	cmoval	%ecx, %eax
	movzbl	-96(%rsp), %ecx
	movb	%cl, -48(%rsp)
	cmpb	%dil, %dl
	cmovbel	%edi, %edx
	movzbl	-112(%rsp), %ecx
	movb	%cl, -96(%rsp)
	movb	%r8b, -112(%rsp)
	movzbl	(%r12,%r15), %ecx
	cmpb	%cl, %r13b
	ja	.LBB0_24
	movl	%ecx, %r13d
.LBB0_24:
	movq	%r10, -120(%rsp)
	cmpb	%r13b, %dl
	cmoval	%edx, %r13d
	cmpb	%r13b, %al
	movl	%r13d, %ecx
	cmovbl	%eax, %ecx
	movl	%ecx, -60(%rsp)
	cmoval	%eax, %r13d
	movzbl	-4(%r14,%r15), %eax
	movzbl	-3(%r14,%r15), %ecx
	cmpb	%cl, %al
	movl	%ecx, %edx
	cmoval	%eax, %ecx
	cmovbl	%eax, %edx
	movzbl	-2(%r14,%r15), %esi
	movzbl	-1(%r14,%r15), %eax
	cmpb	%al, %sil
	movl	%eax, %edi
	cmovbl	%esi, %edi
	cmoval	%esi, %eax
	cmpb	%dil, %dl
	movl	%edi, %r10d
	cmovbl	%edx, %r10d
	cmoval	%edx, %edi
	cmpb	%al, %cl
	movl	%eax, %edx
	cmovbl	%ecx, %edx
	cmoval	%ecx, %eax
	cmpb	%dil, %dl
	movl	%edi, %ecx
	cmovbl	%edx, %ecx
	cmovbel	%edi, %edx
	movzbl	(%r14,%r15), %esi
	cmpb	%sil, %r10b
	ja	.LBB0_26
	movl	%esi, %r10d
.LBB0_26:
	movq	%r12, (%rsp)
	cmpb	%r10b, %dl
	movl	%r10d, %r8d
	cmovbl	%edx, %r8d
	cmoval	%edx, %r10d
	cmpb	%r8b, %cl
	cmoval	%ecx, %r8d
	cmpb	%r10b, %al
	movl	%r10d, %r15d
	cmovbl	%eax, %r15d
	cmoval	%eax, %r10d
	movl	%r10d, -56(%rsp)
	movq	-80(%rsp), %r12
	movzbl	-4(%r11,%r12), %ecx
	movzbl	-3(%r11,%r12), %eax
	cmpb	%al, %cl
	movl	%eax, %esi
	cmoval	%ecx, %eax
	cmovbl	%ecx, %esi
	movzbl	-2(%r11,%r12), %edx
	movzbl	-1(%r11,%r12), %ecx
	cmpb	%cl, %dl
	movl	%ecx, %r10d
	cmovbl	%edx, %r10d
	cmoval	%edx, %ecx
	cmpb	%r10b, %sil
	movl	%r10d, %edx
	cmovbl	%esi, %edx
	cmoval	%esi, %r10d
	cmpb	%cl, %al
	movl	%ecx, %edi
	cmovbl	%eax, %edi
	cmoval	%eax, %ecx
	cmpb	%r10b, %dil
	movl	%r10d, %eax
	cmovbl	%edi, %eax
	cmovbel	%r10d, %edi
	movzbl	(%r11,%r12), %esi
	cmpb	%sil, %dl
	ja	.LBB0_28
	movl	%esi, %edx
.LBB0_28:
	movq	%r14, 8(%rsp)
	movq	%r11, 16(%rsp)
	cmpb	%dl, %dil
	movl	%edx, %esi
	cmovbl	%edi, %esi
	cmoval	%edi, %edx
	cmpb	%sil, %al
	movl	%esi, %edi
	cmovbl	%eax, %edi
	movl	%edi, -64(%rsp)
	cmoval	%eax, %esi
	cmpb	%dl, %cl
	jb	.LBB0_30
	movl	%edx, %ecx
.LBB0_30:
	movzbl	%bpl, %eax
	movzbl	-48(%rsp), %edi
	cmpb	%dil, %al
	movl	%edi, %r10d
	cmoval	%eax, %edi
	cmovbl	%eax, %r10d
	movzbl	-96(%rsp), %edx
	movzbl	-112(%rsp), %eax
	cmpb	%al, %dl
	movl	%eax, %r11d
	cmovbl	%edx, %r11d
	cmoval	%edx, %eax
	cmpb	%r11b, %r10b
	movl	%r11d, %edx
	cmovbl	%r10d, %edx
	cmoval	%r10d, %r11d
	cmpb	%al, %dil
	cmovbl	%edi, %eax
	cmpb	%r11b, %al
	movl	%r11d, %edi
	cmovbl	%eax, %edi
	cmovbel	%r11d, %eax
	movq	%rbx, 24(%rsp)
	movq	-80(%rsp), %r12
	movzbl	(%rbx,%r12), %r10d
	cmpb	%r10b, %dl
	movl	%r10d, %r14d
	cmovbl	%edx, %r14d
	movl	%r10d, -52(%rsp)
	cmovbel	%r10d, %edx
	cmpb	%dl, %al
	cmovbl	%eax, %edx
	cmpb	%dl, %dil
	movl	%edx, %r10d
	cmovbl	%edi, %r10d
	cmoval	%edi, %edx
	movzbl	-4(%r9,%r12), %eax
	movzbl	-3(%r9,%r12), %edi
	cmpb	%dil, %al
	movl	%edi, %r11d
	cmoval	%eax, %edi
	cmovbl	%eax, %r11d
	movq	%r9, %rbx
	movzbl	-2(%r9,%r12), %r9d
	movzbl	-1(%rbx,%r12), %eax
	cmpb	%al, %r9b
	movl	%eax, %ebp
	cmovbl	%r9d, %ebp
	cmoval	%r9d, %eax
	cmpb	%bpl, %r11b
	movl	%ebp, %r9d
	cmovbl	%r11d, %r9d
	cmoval	%r11d, %ebp
	cmpb	%al, %dil
	cmovbl	%edi, %eax
	cmpb	%bpl, %al
	movl	%ebp, %edi
	cmovbl	%eax, %edi
	cmovbel	%ebp, %eax
	movq	%rbx, 32(%rsp)
	movzbl	(%rbx,%r12), %ebp
	cmpb	%bpl, %r9b
	movl	%ebp, %r11d
	cmovbl	%r9d, %r11d
	cmovbel	%ebp, %r9d
	cmpb	%r9b, %al
	cmovbl	%eax, %r9d
	cmpb	%r9b, %dil
	cmovbl	%edi, %r9d
	movl	-64(%rsp), %edi
	cmpb	%dil, %r14b
	movl	%edi, %eax
	cmovbl	%r14d, %eax
	cmovbel	%edi, %r14d
	movl	-60(%rsp), %edi
	cmpb	%r8b, %dil
	movl	%r8d, %r12d
	cmovbl	%edi, %r12d
	cmoval	%edi, %r8d
	cmpb	%r10b, %r11b
	movl	%r10d, %ebx
	cmovbl	%r11d, %ebx
	cmovbel	%r10d, %r11d
	cmpb	%r15b, %sil
	movl	%r15d, %r10d
	cmovbl	%esi, %r10d
	cmoval	%esi, %r15d
	cmpb	%dl, %r13b
	movl	%edx, %edi
	cmovbl	%r13d, %edi
	cmoval	%r13d, %edx
	cmpb	%cl, %r9b
	movl	%ecx, %esi
	cmovbl	%r9d, %esi
	cmovbel	%ecx, %r9d
	cmpb	%r12b, %al
	cmoval	%eax, %r12d
	cmpb	%r8b, %r14b
	movl	%r8d, %eax
	cmovbl	%r14d, %eax
	cmoval	%r14d, %r8d
	cmpb	%r10b, %bl
	movl	%r10d, %r14d
	cmovbl	%ebx, %r14d
	cmoval	%ebx, %r10d
	cmpb	%r15b, %r11b
	cmovbl	%r11d, %r15d
	cmpb	%sil, %dil
	movl	%esi, %ecx
	cmovbl	%edi, %ecx
	cmoval	%edi, %esi
	cmpb	%r9b, %dl
	cmovbl	%edx, %r9d
	cmpb	%r12b, %al
	cmovbel	%r12d, %eax
	cmpb	%r10b, %r15b
	movl	%r10d, %r11d
	cmovbl	%r15d, %r11d
	cmovbel	%r10d, %r15d
	cmpb	%sil, %r9b
	movl	%esi, %edx
	cmovbl	%r9d, %edx
	cmovbel	%esi, %r9d
	cmpb	%r14b, %al
	cmovbel	%r14d, %eax
	cmpb	%r11b, %r8b
	movl	%r11d, %edi
	cmovbl	%r8d, %edi
	cmoval	%r8d, %r11d
	movl	-56(%rsp), %esi
	cmpb	%sil, %r9b
	jb	.LBB0_32
	movl	%esi, %r9d
.LBB0_32:
	cmpb	%al, %dil
	movl	%eax, %esi
	cmovbl	%edi, %esi
	cmoval	%edi, %eax
	cmpb	%r15b, %r11b
	movl	%r15d, %r8d
	cmovbl	%r11d, %r8d
	cmoval	%r11d, %r15d
	cmpb	%r9b, %dl
	movl	%r9d, %edi
	cmovbl	%edx, %edi
	cmoval	%edx, %r9d
	cmpb	%cl, %al
	movq	-120(%rsp), %r10
	movq	16(%rsp), %r11
	movq	8(%rsp), %r14
	movq	(%rsp), %r12
	ja	.LBB0_34
	movl	%ecx, %eax
	jmp	.LBB0_34
.Lfunc_end0:
	.size	ouro_median5_any, .Lfunc_end0-ouro_median5_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
