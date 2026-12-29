/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_miluma_avx2
	.p2align	4
	.type	ouro_miluma_avx2,@function
ouro_miluma_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$24, %rsp
	movq	%r8, -88(%rsp)
	movq	144(%rsp), %rax
	movslq	(%rax), %rcx
	movq	%rcx, 8(%rsp)
	testq	%rcx, %rcx
	jle	.LBB0_45
	movq	128(%rsp), %r11
	movq	112(%rsp), %rsi
	movq	96(%rsp), %r9
	movq	80(%rsp), %rcx
	movl	24(%rax), %r8d
	movl	$1024, %r15d
	subl	%r8d, %r15d
	movslq	20(%rax), %r10
	movq	%r10, (%rsp)
	movslq	16(%rax), %r10
	movq	%r10, -8(%rsp)
	movslq	12(%rax), %r10
	movq	%r10, -80(%rsp)
	movslq	8(%rax), %rbx
	movslq	4(%rax), %rbp
	movl	%ebp, %eax
	andl	$2147483520, %eax
	movq	%rax, -96(%rsp)
	movl	%ebp, %eax
	andl	$2147483640, %eax
	movq	%rax, -32(%rsp)
	movl	%ebp, %eax
	andl	$2147483584, %eax
	movq	%rax, -104(%rsp)
	vmovd	%r15d, %xmm0
	vpbroadcastd	%xmm0, %ymm0
	movl	%r8d, -124(%rsp)
	vmovd	%r8d, %xmm1
	vpbroadcastd	%xmm1, %ymm1
	movl	%ebp, %eax
	andl	$2147483646, %eax
	movq	%rax, -40(%rsp)
	vpxor	%xmm2, %xmm2, %xmm2
	vpcmpeqd	%xmm3, %xmm3, %xmm3
	vpxor	%xmm4, %xmm4, %xmm4
	vpcmpeqd	%ymm5, %ymm5, %ymm5
	movq	-88(%rsp), %r8
	leaq	1(%r8), %r12
	incq	%rcx
	leaq	1(%r11), %rax
	movq	%rax, -112(%rsp)
	leaq	96(%r11), %r13
	leaq	96(%r8), %r10
	leaq	96(%rdx), %r14
	leaq	(%rbx,%rbx), %rax
	movq	%rax, -16(%rsp)
	movq	%rbx, -72(%rsp)
	leaq	(,%rbx,4), %rax
	movq	%rax, -24(%rsp)
	movq	$0, -120(%rsp)
	jmp	.LBB0_2
	.p2align	4
.LBB0_44:
	movq	-120(%rsp), %rbx
	incq	%rbx
	movq	-72(%rsp), %rax
	movq	-56(%rsp), %r12
	addq	%rax, %r12
	movq	-64(%rsp), %rcx
	addq	-80(%rsp), %rcx
	addq	$32, -112(%rsp)
	movq	-48(%rsp), %r13
	addq	$32, %r13
	addq	%rax, %r10
	addq	$32, %r11
	addq	%rax, %r8
	movq	-16(%rsp), %rax
	addq	%rax, %r14
	addq	%rax, %rdx
	addq	(%rsp), %rsi
	addq	-8(%rsp), %r9
	addq	-24(%rsp), %rdi
	movq	%rbx, -120(%rsp)
	cmpq	8(%rsp), %rbx
	je	.LBB0_45
.LBB0_2:
	movq	%r13, -48(%rsp)
	movq	%rcx, -64(%rsp)
	movq	%r12, -56(%rsp)
	testl	%ebp, %ebp
	jle	.LBB0_44
	movq	%r9, 16(%rsp)
	xorl	%ebx, %ebx
	cmpl	$1, %ebp
	jne	.LBB0_23
.LBB0_4:
	testb	$1, %bpl
	movq	-32(%rsp), %rcx
	movq	16(%rsp), %r9
	movq	-48(%rsp), %r12
	je	.LBB0_9
	movslq	-120(%rsp), %r13
	movq	%r13, %rax
	imulq	-72(%rsp), %rax
	addq	-88(%rsp), %rax
	cmpb	$15, (%rax,%rbx)
	ja	.LBB0_6
	imulq	-80(%rsp), %r13
	addq	80(%rsp), %r13
	movzbl	(%r13,%rbx), %r13d
	jmp	.LBB0_8
	.p2align	4
.LBB0_23:
	movq	-40(%rsp), %rcx
	movq	-56(%rsp), %r12
	movq	-64(%rsp), %r13
	movq	%rsi, %r9
	jmp	.LBB0_24
	.p2align	4
.LBB0_29:
	movzbl	(%r13,%rbx), %eax
.LBB0_30:
	movq	-112(%rsp), %rsi
	movb	%al, (%rsi,%rbx)
	addq	$2, %rbx
	cmpq	%rbx, %rcx
	movq	%r9, %rsi
	je	.LBB0_4
.LBB0_24:
	cmpb	$15, -1(%r12,%rbx)
	ja	.LBB0_25
	movzbl	-1(%r13,%rbx), %eax
	movq	-112(%rsp), %rsi
	movb	%al, -1(%rsi,%rbx)
	cmpb	$15, (%r12,%rbx)
	jbe	.LBB0_29
	jmp	.LBB0_28
	.p2align	4
.LBB0_25:
	xorl	%eax, %eax
	movq	-112(%rsp), %rsi
	movb	%al, -1(%rsi,%rbx)
	cmpb	$15, (%r12,%rbx)
	jbe	.LBB0_29
.LBB0_28:
	xorl	%eax, %eax
	jmp	.LBB0_30
.LBB0_6:
	xorl	%r13d, %r13d
.LBB0_8:
	movq	-120(%rsp), %rax
	shlq	$5, %rax
	addq	128(%rsp), %rax
	movb	%r13b, (%rax,%rbx)
.LBB0_9:
	cmpl	$7, %ebp
	ja	.LBB0_12
	xorl	%ebx, %ebx
	jmp	.LBB0_11
	.p2align	4
.LBB0_12:
	cmpl	$128, %ebp
	jae	.LBB0_14
	xorl	%eax, %eax
	jmp	.LBB0_18
.LBB0_14:
	xorl	%ebx, %ebx
	movq	-96(%rsp), %rax
	.p2align	4
.LBB0_15:
	vpcmpeqb	-96(%r12,%rbx), %ymm4, %ymm6
	vpcmpeqb	-64(%r12,%rbx), %ymm4, %ymm7
	vpcmpeqb	-32(%r12,%rbx), %ymm4, %ymm8
	vpcmpeqb	(%r12,%rbx), %ymm4, %ymm9
	vpaddb	-96(%r10,%rbx), %ymm6, %ymm6
	vpsubb	%ymm5, %ymm6, %ymm6
	vpaddb	-64(%r10,%rbx), %ymm7, %ymm7
	vpsubb	%ymm5, %ymm7, %ymm7
	vpaddb	-32(%r10,%rbx), %ymm8, %ymm8
	vpaddb	(%r10,%rbx), %ymm9, %ymm9
	vpsubb	%ymm5, %ymm8, %ymm8
	vpsubb	%ymm5, %ymm9, %ymm9
	vmovdqu	%ymm6, -96(%r10,%rbx)
	vmovdqu	%ymm7, -64(%r10,%rbx)
	vmovdqu	%ymm8, -32(%r10,%rbx)
	vmovdqu	%ymm9, (%r10,%rbx)
	subq	$-128, %rbx
	cmpq	%rbx, %rax
	jne	.LBB0_15
	cmpq	%rbp, %rax
	je	.LBB0_20
	movq	-96(%rsp), %rax
	movq	%rax, %rbx
	testb	$120, %bpl
	je	.LBB0_11
	.p2align	4
.LBB0_18:
	vmovq	(%r8,%rax), %xmm6
	vmovq	(%r11,%rax), %xmm7
	vpcmpeqb	%xmm2, %xmm7, %xmm7
	vpaddb	%xmm7, %xmm6, %xmm6
	vpsubb	%xmm3, %xmm6, %xmm6
	vmovq	%xmm6, (%r8,%rax)
	addq	$8, %rax
	cmpq	%rax, %rcx
	jne	.LBB0_18
	movq	%rcx, %rbx
	cmpq	%rbp, %rcx
	je	.LBB0_20
	.p2align	4
.LBB0_11:
	cmpb	$1, (%r11,%rbx)
	sbbb	$-1, (%r8,%rbx)
	incq	%rbx
	cmpq	%rbx, %rbp
	jne	.LBB0_11
.LBB0_20:
	cmpl	$7, %ebp
	ja	.LBB0_31
	xorl	%ebx, %ebx
	jmp	.LBB0_22
	.p2align	4
.LBB0_31:
	xorl	%eax, %eax
	cmpl	$64, %ebp
	jb	.LBB0_36
	movq	-104(%rsp), %rbx
	.p2align	4
.LBB0_33:
	vpmovzxbw	(%r11,%rax), %ymm6
	vpmovzxbw	16(%r11,%rax), %ymm7
	vpmovzxbw	32(%r11,%rax), %ymm8
	vpmovzxbw	48(%r11,%rax), %ymm9
	vpaddw	-96(%r14,%rax,2), %ymm6, %ymm6
	vpaddw	-64(%r14,%rax,2), %ymm7, %ymm7
	vpaddw	-32(%r14,%rax,2), %ymm8, %ymm8
	vpaddw	(%r14,%rax,2), %ymm9, %ymm9
	vmovdqu	%ymm6, -96(%r14,%rax,2)
	vmovdqu	%ymm7, -64(%r14,%rax,2)
	vmovdqu	%ymm8, -32(%r14,%rax,2)
	vmovdqu	%ymm9, (%r14,%rax,2)
	addq	$64, %rax
	cmpq	%rax, %rbx
	jne	.LBB0_33
	cmpq	%rbp, %rbx
	je	.LBB0_38
	movq	-104(%rsp), %rax
	movq	%rax, %rbx
	testb	$56, %bpl
	je	.LBB0_22
	.p2align	4
.LBB0_36:
	vpmovzxbw	(%r11,%rax), %xmm6
	vpaddw	(%rdx,%rax,2), %xmm6, %xmm6
	vmovdqu	%xmm6, (%rdx,%rax,2)
	addq	$8, %rax
	cmpq	%rax, %rcx
	jne	.LBB0_36
	movq	%rcx, %rbx
	cmpq	%rbp, %rcx
	je	.LBB0_38
	.p2align	4
.LBB0_22:
	movzbl	(%r11,%rbx), %eax
	addw	%ax, (%rdx,%rbx,2)
	incq	%rbx
	cmpq	%rbx, %rbp
	jne	.LBB0_22
.LBB0_38:
	cmpl	$8, %ebp
	jae	.LBB0_40
	xorl	%ebx, %ebx
	movl	-124(%rsp), %r12d
	jmp	.LBB0_43
	.p2align	4
.LBB0_40:
	xorl	%eax, %eax
	.p2align	4
.LBB0_41:
	vpmovzxbd	(%r11,%rax), %ymm6
	vpmovzxbd	(%r9,%rax), %ymm7
	vpmulld	%ymm7, %ymm0, %ymm7
	vpmovzxbd	(%rsi,%rax), %ymm8
	vpmulld	%ymm8, %ymm1, %ymm8
	vpaddd	%ymm7, %ymm8, %ymm7
	vpmulld	%ymm6, %ymm7, %ymm6
	vpaddd	(%rdi,%rax,4), %ymm6, %ymm6
	vmovdqu	%ymm6, (%rdi,%rax,4)
	addq	$8, %rax
	cmpq	%rax, %rcx
	jne	.LBB0_41
	movq	%rcx, %rbx
	cmpq	%rbp, %rcx
	movl	-124(%rsp), %r12d
	je	.LBB0_44
	.p2align	4
.LBB0_43:
	movzbl	(%r11,%rbx), %eax
	movzbl	(%r9,%rbx), %ecx
	imull	%r15d, %ecx
	movl	%r15d, %r13d
	movzbl	(%rsi,%rbx), %r15d
	imull	%r12d, %r15d
	addl	%ecx, %r15d
	imull	%eax, %r15d
	addl	%r15d, (%rdi,%rbx,4)
	movl	%r13d, %r15d
	incq	%rbx
	cmpq	%rbx, %rbp
	jne	.LBB0_43
	jmp	.LBB0_44
.LBB0_45:
	addq	$24, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_miluma_avx2, .Lfunc_end0-ouro_miluma_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
