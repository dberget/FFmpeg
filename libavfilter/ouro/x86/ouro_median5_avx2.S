/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_median5_avx2
	.p2align	4
	.type	ouro_median5_avx2,@function
ouro_median5_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$88, %rsp
	movq	%rsi, -120(%rsp)
	testq	%rsi, %rsi
	je	.LBB0_14
	movq	%r8, %r14
	movq	%rdx, %r10
	movq	%rdi, %r11
	movq	160(%rsp), %rbx
	movq	144(%rsp), %r12
	movq	-120(%rsp), %rcx
	cmpq	$4, %rcx
	jae	.LBB0_3
	xorl	%r15d, %r15d
	movq	%rbx, %r9
	movq	%r12, %rdx
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710624, %r13
	cmpq	$32, %rcx
	jae	.LBB0_5
	xorl	%r15d, %r15d
	movq	%rbx, %r9
	movq	%r12, %rdx
	jmp	.LBB0_9
.LBB0_5:
	movq	%rcx, %r15
	andq	%r13, %r15
	xorl	%eax, %eax
	movq	256(%rsp), %rdx
	movq	240(%rsp), %rsi
	movq	224(%rsp), %rdi
	movq	208(%rsp), %r8
	movq	192(%rsp), %r9
	.p2align	4
.LBB0_6:
	vmovdqu	(%r11,%rax), %ymm0
	vmovdqu	(%r10,%rax), %ymm1
	vpminub	%ymm1, %ymm0, %ymm2
	vpmaxub	%ymm1, %ymm0, %ymm0
	vmovdqu	(%r14,%rax), %ymm1
	vmovdqu	(%r12,%rax), %ymm3
	vpminub	%ymm3, %ymm1, %ymm4
	vpmaxub	%ymm3, %ymm1, %ymm1
	vpminub	%ymm4, %ymm2, %ymm3
	vpmaxub	%ymm4, %ymm2, %ymm2
	vpminub	%ymm1, %ymm0, %ymm4
	vpmaxub	%ymm1, %ymm0, %ymm0
	vpminub	%ymm2, %ymm4, %ymm1
	vpmaxub	%ymm2, %ymm4, %ymm2
	vmovdqu	(%rbx,%rax), %ymm4
	vpminub	%ymm4, %ymm3, %ymm5
	vpmaxub	%ymm4, %ymm3, %ymm3
	vpminub	%ymm3, %ymm2, %ymm4
	vpmaxub	%ymm3, %ymm2, %ymm2
	vpminub	%ymm4, %ymm1, %ymm3
	vpmaxub	%ymm4, %ymm1, %ymm1
	vpminub	%ymm2, %ymm0, %ymm4
	vpmaxub	%ymm2, %ymm0, %ymm0
	vmovdqu	%ymm5, 2(%r9,%rax)
	vmovdqu	%ymm3, 2(%r8,%rax)
	vmovdqu	%ymm1, 2(%rdi,%rax)
	vmovdqu	%ymm4, 2(%rsi,%rax)
	vmovdqu	%ymm0, 2(%rdx,%rax)
	addq	$32, %rax
	cmpq	%rax, %r15
	jne	.LBB0_6
	cmpq	%r15, %rcx
	je	.LBB0_14
	movq	%rbx, %r9
	movq	%r12, %rdx
	testb	$28, -120(%rsp)
	je	.LBB0_12
.LBB0_9:
	addq	$28, %r13
	movq	%r9, %rbx
	movq	-120(%rsp), %r9
	andq	%r9, %r13
	movq	192(%rsp), %rax
	addq	$2, %rax
	movq	208(%rsp), %rcx
	leaq	2(%rcx), %rsi
	movq	224(%rsp), %rcx
	leaq	2(%rcx), %r12
	movq	240(%rsp), %rcx
	movq	%r13, %r9
	leaq	2(%rcx), %r13
	movq	256(%rsp), %rcx
	leaq	2(%rcx), %rbp
	movq	%r11, %rdi
	movq	%rdx, %rcx
	movq	%r10, %rdx
	movq	%r14, -96(%rsp)
	movq	%r14, %r8
	movq	%rcx, %r14
	movq	%r9, -64(%rsp)
	.p2align	4
.LBB0_10:
	vmovd	(%rdi,%r15), %xmm0
	vmovd	(%rdx,%r15), %xmm1
	vpminub	%xmm1, %xmm0, %xmm2
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovd	(%r8,%r15), %xmm1
	vmovd	(%r14,%r15), %xmm3
	vpminub	%xmm3, %xmm1, %xmm4
	vpmaxub	%xmm3, %xmm1, %xmm1
	vpminub	%xmm4, %xmm2, %xmm3
	vpmaxub	%xmm4, %xmm2, %xmm2
	vpminub	%xmm1, %xmm0, %xmm4
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpminub	%xmm2, %xmm4, %xmm1
	vpmaxub	%xmm2, %xmm4, %xmm2
	vmovd	(%rbx,%r15), %xmm4
	vpminub	%xmm4, %xmm3, %xmm5
	vpmaxub	%xmm4, %xmm3, %xmm3
	vpminub	%xmm3, %xmm2, %xmm4
	vpmaxub	%xmm3, %xmm2, %xmm2
	vpminub	%xmm4, %xmm1, %xmm3
	vpmaxub	%xmm4, %xmm1, %xmm1
	vpminub	%xmm2, %xmm0, %xmm4
	vpmaxub	%xmm2, %xmm0, %xmm0
	vmovd	%xmm5, (%rax,%r15)
	vmovd	%xmm3, (%rsi,%r15)
	vmovd	%xmm1, (%r12,%r15)
	vmovd	%xmm4, (%r13,%r15)
	vmovd	%xmm0, (%rbp,%r15)
	addq	$4, %rax
	addq	$4, %rsi
	addq	$4, %r12
	addq	$4, %r13
	addq	$4, %rbp
	addq	$-4, %r9
	addq	$4, %rbx
	addq	$4, %r14
	addq	$4, %r8
	addq	$4, %rdx
	addq	$4, %rdi
	cmpq	%r9, %r15
	jne	.LBB0_10
	movq	-64(%rsp), %rax
	movq	%rax, %r15
	cmpq	%rax, -120(%rsp)
	movq	-96(%rsp), %r14
	movq	160(%rsp), %r9
	movq	144(%rsp), %rdx
	je	.LBB0_14
.LBB0_12:
	movq	256(%rsp), %rax
	leaq	2(%rax), %rcx
	movq	240(%rsp), %rax
	leaq	2(%rax), %rsi
	movq	224(%rsp), %rax
	leaq	2(%rax), %r12
	movq	208(%rsp), %rax
	leaq	2(%rax), %r13
	movq	192(%rsp), %rax
	leaq	2(%rax), %rbp
	movq	-120(%rsp), %rax
	.p2align	4
.LBB0_13:
	movq	%rdx, -96(%rsp)
	movq	%r10, -32(%rsp)
	movq	%r11, -64(%rsp)
	movzbl	(%r11,%r15), %edx
	movzbl	(%r10,%r15), %r8d
	cmpb	%r8b, %dl
	movl	%r8d, %ebx
	cmoval	%edx, %r8d
	cmovbl	%edx, %ebx
	movzbl	(%r14,%r15), %edi
	movq	-96(%rsp), %rdx
	movzbl	(%rdx,%r15), %edx
	cmpb	%dl, %dil
	movq	%r14, %r11
	movl	%edx, %r14d
	cmovbl	%edi, %r14d
	cmoval	%edi, %edx
	cmpb	%r14b, %bl
	movl	%r14d, %edi
	cmovbl	%ebx, %edi
	cmoval	%ebx, %r14d
	cmpb	%dl, %r8b
	movl	%edx, %ebx
	cmovbl	%r8d, %ebx
	cmoval	%r8d, %edx
	cmpb	%r14b, %bl
	movl	%r14d, %r8d
	cmovbl	%ebx, %r8d
	cmovbel	%r14d, %ebx
	movzbl	(%r9,%r15), %r14d
	cmpb	%r14b, %dil
	movq	%r9, %r10
	movl	%r14d, %r9d
	cmovbl	%edi, %r9d
	cmovbel	%r14d, %edi
	cmpb	%dil, %bl
	movl	%edi, %r14d
	cmovbl	%ebx, %r14d
	cmoval	%ebx, %edi
	cmpb	%r14b, %r8b
	movl	%r14d, %ebx
	cmovbl	%r8d, %ebx
	cmoval	%r8d, %r14d
	cmpb	%dil, %dl
	movl	%edi, %r8d
	cmovbl	%edx, %r8d
	cmoval	%edx, %edi
	movq	-96(%rsp), %rdx
	movb	%r9b, (%rbp,%r15)
	movq	%r10, %r9
	movb	%bl, (%r13,%r15)
	movb	%r14b, (%r12,%r15)
	movq	%r11, %r14
	movq	-32(%rsp), %r10
	movq	-64(%rsp), %r11
	movb	%r8b, (%rsi,%r15)
	movb	%dil, (%rcx,%r15)
	decq	%rax
	incq	%rcx
	incq	%rsi
	incq	%r12
	incq	%r13
	incq	%rbp
	incq	%r9
	incq	%rdx
	incq	%r14
	incq	%r10
	incq	%r11
	cmpq	%rax, %r15
	jne	.LBB0_13
.LBB0_14:
	movq	192(%rsp), %r11
	movzbl	2(%r11), %eax
	movb	%al, (%r11)
	movq	-120(%rsp), %r8
	movzbl	1(%r11,%r8), %eax
	movb	%al, 2(%r11,%r8)
	movzbl	2(%r11), %eax
	movb	%al, 1(%r11)
	movzbl	1(%r11,%r8), %eax
	movb	%al, 3(%r11,%r8)
	movq	208(%rsp), %r9
	movzbl	2(%r9), %eax
	movb	%al, (%r9)
	movzbl	1(%r9,%r8), %eax
	movb	%al, 2(%r9,%r8)
	movzbl	2(%r9), %eax
	movb	%al, 1(%r9)
	movzbl	1(%r9,%r8), %eax
	movb	%al, 3(%r9,%r8)
	movq	224(%rsp), %r10
	movzbl	2(%r10), %eax
	movb	%al, (%r10)
	movzbl	1(%r10,%r8), %eax
	movb	%al, 2(%r10,%r8)
	movzbl	2(%r10), %eax
	movb	%al, 1(%r10)
	movzbl	1(%r10,%r8), %eax
	movb	%al, 3(%r10,%r8)
	movq	240(%rsp), %rbp
	movzbl	2(%rbp), %ebx
	movb	%bl, (%rbp)
	movzbl	1(%rbp,%r8), %eax
	movb	%al, 2(%rbp,%r8)
	movzbl	2(%rbp), %eax
	movl	%eax, -96(%rsp)
	movb	%al, 1(%rbp)
	movzbl	1(%rbp,%r8), %eax
	movb	%al, 3(%rbp,%r8)
	movq	256(%rsp), %r14
	movzbl	2(%r14), %eax
	movb	%al, (%r14)
	movzbl	1(%r14,%r8), %eax
	movb	%al, 2(%r14,%r8)
	movzbl	2(%r14), %eax
	movb	%al, 1(%r14)
	movzbl	1(%r14,%r8), %eax
	movb	%al, 3(%r14,%r8)
	testq	%r8, %r8
	je	.LBB0_35
	movq	176(%rsp), %rax
	movzbl	3(%rbp), %r12d
	cmpq	$32, %r8
	jae	.LBB0_17
	xorl	%r15d, %r15d
	movl	-96(%rsp), %ecx
	movl	%ecx, -32(%rsp)
	jmp	.LBB0_21
.LBB0_17:
	movabsq	$281474976710624, %r15
	andq	%r8, %r15
	vmovd	%r12d, %xmm0
	vpslldq	$15, %xmm0, %xmm0
	vinserti128	$1, %xmm0, %ymm0, %ymm10
	vmovd	-96(%rsp), %xmm1
	vpslldq	$15, %xmm1, %xmm1
	vinserti128	$1, %xmm1, %ymm0, %ymm7
	vmovd	%ebx, %xmm1
	vpslldq	$15, %xmm1, %xmm1
	vinserti128	$1, %xmm1, %ymm0, %ymm8
	xorl	%ecx, %ecx
	vmovdqa	%ymm7, %ymm9
	.p2align	4
.LBB0_18:
	vmovdqa	%ymm10, %ymm3
	vmovdqu	(%r11,%rcx), %ymm0
	vmovdqu	1(%r11,%rcx), %ymm1
	vmovdqu	2(%r11,%rcx), %ymm2
	vmovdqu	3(%r11,%rcx), %ymm4
	vpminub	%ymm1, %ymm0, %ymm5
	vpmaxub	%ymm1, %ymm0, %ymm0
	vpminub	%ymm4, %ymm2, %ymm1
	vpmaxub	%ymm4, %ymm2, %ymm2
	vpminub	%ymm1, %ymm5, %ymm4
	vpmaxub	%ymm1, %ymm5, %ymm1
	vpminub	%ymm2, %ymm0, %ymm5
	vpmaxub	%ymm1, %ymm5, %ymm1
	vpmaxub	%ymm2, %ymm0, %ymm0
	vpmaxub	4(%r11,%rcx), %ymm4, %ymm2
	vpmaxub	%ymm2, %ymm1, %ymm1
	vpminub	%ymm1, %ymm0, %ymm2
	vmovdqu	%ymm2, -32(%rsp)
	vpmaxub	%ymm1, %ymm0, %ymm0
	vmovdqu	%ymm0, -96(%rsp)
	vmovdqu	(%r9,%rcx), %ymm0
	vmovdqu	1(%r9,%rcx), %ymm2
	vmovdqu	2(%r9,%rcx), %ymm5
	vmovdqu	3(%r9,%rcx), %ymm6
	vpminub	%ymm2, %ymm0, %ymm10
	vpmaxub	%ymm2, %ymm0, %ymm0
	vpminub	%ymm6, %ymm5, %ymm2
	vpmaxub	%ymm6, %ymm5, %ymm5
	vpminub	%ymm2, %ymm10, %ymm6
	vpmaxub	%ymm2, %ymm10, %ymm2
	vpminub	%ymm5, %ymm0, %ymm10
	vpmaxub	%ymm5, %ymm0, %ymm0
	vpminub	%ymm2, %ymm10, %ymm5
	vpmaxub	4(%r9,%rcx), %ymm6, %ymm6
	vpmaxub	%ymm2, %ymm10, %ymm2
	vpminub	%ymm6, %ymm2, %ymm10
	vpmaxub	%ymm5, %ymm10, %ymm11
	vpmaxub	%ymm6, %ymm2, %ymm2
	vpminub	%ymm2, %ymm0, %ymm1
	vmovdqu	%ymm1, 48(%rsp)
	vpmaxub	%ymm2, %ymm0, %ymm0
	vmovdqu	%ymm0, -64(%rsp)
	vmovdqu	(%r10,%rcx), %ymm0
	vmovdqu	1(%r10,%rcx), %ymm5
	vmovdqu	2(%r10,%rcx), %ymm6
	vmovdqu	3(%r10,%rcx), %ymm12
	vpminub	%ymm5, %ymm0, %ymm13
	vpmaxub	%ymm5, %ymm0, %ymm0
	vpminub	%ymm6, %ymm12, %ymm5
	vpmaxub	%ymm6, %ymm12, %ymm6
	vpminub	%ymm5, %ymm13, %ymm12
	vpmaxub	%ymm5, %ymm13, %ymm5
	vpminub	%ymm6, %ymm0, %ymm13
	vpmaxub	%ymm6, %ymm0, %ymm0
	vpminub	%ymm5, %ymm13, %ymm6
	vpmaxub	%ymm5, %ymm13, %ymm5
	vpmaxub	4(%r10,%rcx), %ymm12, %ymm12
	vpminub	%ymm5, %ymm12, %ymm13
	vpmaxub	%ymm5, %ymm12, %ymm5
	vpminub	%ymm5, %ymm0, %ymm12
	vpminub	%ymm6, %ymm13, %ymm14
	vpmaxub	%ymm6, %ymm13, %ymm13
	vmovdqu	4(%rbp,%rcx), %ymm10
	vperm2i128	$33, %ymm10, %ymm3, %ymm3
	vpalignr	$15, %ymm3, %ymm10, %ymm3
	vperm2i128	$33, %ymm3, %ymm7, %ymm5
	vpalignr	$15, %ymm5, %ymm3, %ymm5
	vperm2i128	$33, %ymm5, %ymm9, %ymm6
	vpalignr	$15, %ymm6, %ymm5, %ymm6
	vperm2i128	$33, %ymm6, %ymm8, %ymm7
	vpalignr	$15, %ymm7, %ymm6, %ymm7
	vpminub	%ymm6, %ymm7, %ymm8
	vpmaxub	%ymm6, %ymm7, %ymm7
	vpminub	%ymm3, %ymm5, %ymm9
	vpmaxub	%ymm3, %ymm5, %ymm15
	vpminub	%ymm7, %ymm15, %ymm7
	vpminub	%ymm9, %ymm8, %ymm15
	vpmaxub	%ymm9, %ymm8, %ymm8
	vpminub	%ymm7, %ymm8, %ymm9
	vpmaxub	%ymm7, %ymm8, %ymm7
	vpmaxub	%ymm10, %ymm15, %ymm8
	vpminub	%ymm7, %ymm8, %ymm7
	vpminub	%ymm7, %ymm9, %ymm8
	vpmaxub	%ymm7, %ymm9, %ymm7
	vmovdqu	(%r14,%rcx), %ymm9
	vmovdqu	1(%r14,%rcx), %ymm0
	vpminub	%ymm0, %ymm9, %ymm1
	vpmaxub	%ymm0, %ymm9, %ymm0
	vmovdqu	2(%r14,%rcx), %ymm9
	vmovdqu	3(%r14,%rcx), %ymm2
	vpminub	%ymm2, %ymm9, %ymm4
	vpmaxub	%ymm2, %ymm9, %ymm2
	vpminub	%ymm2, %ymm0, %ymm0
	vpminub	%ymm4, %ymm1, %ymm2
	vpmaxub	%ymm4, %ymm1, %ymm1
	vpminub	%ymm1, %ymm0, %ymm4
	vpmaxub	%ymm1, %ymm0, %ymm0
	vmovdqu	4(%r14,%rcx), %ymm1
	vpminub	%ymm1, %ymm2, %ymm9
	vpmaxub	%ymm1, %ymm2, %ymm1
	vpminub	%ymm1, %ymm0, %ymm0
	vpminub	%ymm0, %ymm4, %ymm0
	vpminub	%ymm10, %ymm15, %ymm1
	vpminub	%ymm1, %ymm14, %ymm2
	vpmaxub	%ymm1, %ymm14, %ymm1
	vmovdqu	-32(%rsp), %ymm14
	vpminub	%ymm11, %ymm14, %ymm4
	vpmaxub	%ymm4, %ymm2, %ymm2
	vpmaxub	%ymm11, %ymm14, %ymm4
	vpminub	%ymm8, %ymm9, %ymm11
	vpmaxub	%ymm8, %ymm9, %ymm8
	vmovdqu	48(%rsp), %ymm14
	vpminub	%ymm14, %ymm13, %ymm9
	vpmaxub	%ymm14, %ymm13, %ymm13
	vpminub	%ymm13, %ymm8, %ymm8
	vmovdqu	-96(%rsp), %ymm14
	vpminub	%ymm7, %ymm14, %ymm13
	vpmaxub	%ymm7, %ymm14, %ymm7
	vpminub	%ymm0, %ymm12, %ymm14
	vpmaxub	%ymm0, %ymm12, %ymm0
	vpminub	%ymm0, %ymm7, %ymm0
	vpminub	%ymm4, %ymm1, %ymm7
	vpmaxub	%ymm2, %ymm7, %ymm2
	vpmaxub	%ymm4, %ymm1, %ymm1
	vpminub	%ymm9, %ymm11, %ymm4
	vpmaxub	%ymm4, %ymm2, %ymm2
	vpmaxub	%ymm9, %ymm11, %ymm4
	vpminub	%ymm14, %ymm13, %ymm7
	vpmaxub	%ymm14, %ymm13, %ymm9
	vpminub	%ymm4, %ymm8, %ymm11
	vpmaxub	%ymm4, %ymm8, %ymm4
	vpminub	%ymm0, %ymm9, %ymm8
	vpmaxub	%ymm0, %ymm9, %ymm0
	vpminub	-64(%rsp), %ymm0, %ymm0
	vpminub	%ymm1, %ymm11, %ymm9
	vpmaxub	%ymm1, %ymm11, %ymm1
	vpminub	%ymm4, %ymm1, %ymm11
	vpmaxub	%ymm4, %ymm1, %ymm1
	vpminub	%ymm0, %ymm8, %ymm4
	vpminub	%ymm4, %ymm11, %ymm4
	vpminub	%ymm2, %ymm9, %ymm11
	vpmaxub	%ymm4, %ymm11, %ymm4
	vpmaxub	%ymm0, %ymm8, %ymm0
	vpminub	%ymm0, %ymm1, %ymm0
	vpmaxub	%ymm7, %ymm2, %ymm1
	vpmaxub	%ymm1, %ymm9, %ymm1
	vpminub	%ymm1, %ymm0, %ymm0
	vpmaxub	%ymm0, %ymm4, %ymm0
	vmovdqu	%ymm0, (%rax,%rcx)
	addq	$32, %rcx
	vmovdqa	%ymm3, %ymm7
	vmovdqa	%ymm5, %ymm9
	vmovdqa	%ymm6, %ymm8
	cmpq	%rcx, %r15
	jne	.LBB0_18
	cmpq	%r15, %r8
	jne	.LBB0_20
.LBB0_35:
	addq	$88, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.LBB0_20:
	vextracti128	$1, %ymm10, %xmm0
	vpextrb	$15, %xmm0, %r12d
	vpextrb	$14, %xmm0, %ecx
	movl	%ecx, -96(%rsp)
	vpextrb	$13, %xmm0, %ecx
	movl	%ecx, -32(%rsp)
	vpextrb	$12, %xmm0, %ebx
.LBB0_21:
	addq	$4, %r14
	addq	$4, %r10
	addq	$4, %r9
	addq	$4, %rbp
	addq	$4, %r11
	movq	%r15, -64(%rsp)
	jmp	.LBB0_22
	.p2align	4
.LBB0_34:
	cmpb	%dil, %r9b
	cmovbl	%r9d, %edi
	cmpb	%r8b, %r15b
	cmovbl	%r15d, %r8d
	cmpb	%dil, %sil
	cmoval	%esi, %edi
	cmpb	%cl, %r8b
	cmovael	%ecx, %r8d
	cmpb	%r8b, %dil
	cmoval	%edi, %r8d
	movq	(%rsp), %rax
	movq	-64(%rsp), %r15
	movb	%r8b, (%rax,%r15)
	incq	%rax
	movq	40(%rsp), %r14
	incq	%r14
	movq	24(%rsp), %r10
	incq	%r10
	movq	16(%rsp), %r9
	incq	%r9
	movq	32(%rsp), %rbp
	incq	%rbp
	incq	%r11
	movq	-120(%rsp), %r8
	decq	%r8
	movzbl	48(%rsp), %ecx
	movl	%ecx, %ebx
	cmpq	%r8, %r15
	movl	-100(%rsp), %r12d
	je	.LBB0_35
.LBB0_22:
	movq	%rax, (%rsp)
	movzbl	-4(%r11,%r15), %eax
	movzbl	-3(%r11,%r15), %ecx
	cmpb	%cl, %al
	movl	%ecx, %edx
	cmoval	%eax, %ecx
	cmovbl	%eax, %edx
	movzbl	-2(%r11,%r15), %esi
	movzbl	-1(%r11,%r15), %eax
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
	movl	-32(%rsp), %esi
	movb	%sil, 48(%rsp)
	cmoval	%ecx, %eax
	cmpb	%dil, %dl
	cmovbel	%edi, %edx
	movl	-96(%rsp), %ecx
	movl	%ecx, -32(%rsp)
	movl	%r12d, %ecx
	movl	%ecx, -96(%rsp)
	movzbl	(%r11,%r15), %ecx
	cmpb	%cl, %r13b
	ja	.LBB0_24
	movl	%ecx, %r13d
.LBB0_24:
	movq	%r11, 8(%rsp)
	movq	%r8, -120(%rsp)
	cmpb	%r13b, %dl
	cmoval	%edx, %r13d
	cmpb	%r13b, %al
	movl	%r13d, %ecx
	cmovbl	%eax, %ecx
	movl	%ecx, -108(%rsp)
	cmoval	%eax, %r13d
	movzbl	-4(%r9,%r15), %eax
	movzbl	-3(%r9,%r15), %ecx
	cmpb	%cl, %al
	movl	%ecx, %edx
	cmoval	%eax, %ecx
	cmovbl	%eax, %edx
	movzbl	-2(%r9,%r15), %esi
	movzbl	-1(%r9,%r15), %eax
	cmpb	%al, %sil
	movl	%eax, %edi
	cmovbl	%esi, %edi
	cmoval	%esi, %eax
	cmpb	%dil, %dl
	movl	%edi, %r11d
	cmovbl	%edx, %r11d
	cmoval	%edx, %edi
	cmpb	%al, %cl
	movl	%eax, %edx
	cmovbl	%ecx, %edx
	cmoval	%ecx, %eax
	cmpb	%dil, %dl
	movl	%edi, %ecx
	cmovbl	%edx, %ecx
	cmovbel	%edi, %edx
	movq	%r9, 16(%rsp)
	movzbl	(%r9,%r15), %esi
	cmpb	%sil, %r11b
	ja	.LBB0_26
	movl	%esi, %r11d
.LBB0_26:
	cmpb	%r11b, %dl
	movl	%r11d, %r12d
	cmovbl	%edx, %r12d
	cmoval	%edx, %r11d
	cmpb	%r12b, %cl
	cmoval	%ecx, %r12d
	cmpb	%r11b, %al
	movl	%r11d, %r15d
	cmovbl	%eax, %r15d
	cmoval	%eax, %r11d
	movq	-64(%rsp), %r8
	movzbl	-4(%r10,%r8), %eax
	movzbl	-3(%r10,%r8), %edx
	cmpb	%dl, %al
	movl	%edx, %esi
	cmoval	%eax, %edx
	cmovbl	%eax, %esi
	movzbl	-2(%r10,%r8), %eax
	movzbl	-1(%r10,%r8), %ecx
	cmpb	%cl, %al
	movl	%ecx, %r9d
	cmovbl	%eax, %r9d
	cmoval	%eax, %ecx
	cmpb	%r9b, %sil
	movl	%r9d, %eax
	cmovbl	%esi, %eax
	cmoval	%esi, %r9d
	cmpb	%cl, %dl
	movl	%ecx, %edi
	cmovbl	%edx, %edi
	cmoval	%edx, %ecx
	cmpb	%r9b, %dil
	movl	%r9d, %edx
	cmovbl	%edi, %edx
	cmovbel	%r9d, %edi
	movzbl	(%r10,%r8), %esi
	cmpb	%sil, %al
	ja	.LBB0_28
	movl	%esi, %eax
.LBB0_28:
	movl	%r11d, -104(%rsp)
	movq	%r10, 24(%rsp)
	cmpb	%al, %dil
	movl	%eax, %esi
	cmovbl	%edi, %esi
	cmoval	%edi, %eax
	cmpb	%sil, %dl
	movl	%esi, %edi
	cmovbl	%edx, %edi
	movl	%edi, -112(%rsp)
	cmoval	%edx, %esi
	cmpb	%al, %cl
	jb	.LBB0_30
	movl	%eax, %ecx
.LBB0_30:
	movzbl	%bl, %edx
	movzbl	48(%rsp), %eax
	cmpb	%al, %dl
	movl	%eax, %edi
	cmoval	%edx, %eax
	cmovbl	%edx, %edi
	movzbl	-32(%rsp), %edx
	movzbl	-96(%rsp), %r9d
	cmpb	%r9b, %dl
	movl	%r9d, %r10d
	cmovbl	%edx, %r10d
	cmoval	%edx, %r9d
	cmpb	%r10b, %dil
	movl	%r10d, %edx
	cmovbl	%edi, %edx
	cmoval	%edi, %r10d
	cmpb	%r9b, %al
	cmovbl	%eax, %r9d
	cmpb	%r10b, %r9b
	movl	%r10d, %edi
	cmovbl	%r9d, %edi
	cmovbel	%r10d, %r9d
	movq	%rbp, 32(%rsp)
	movq	-64(%rsp), %r11
	movzbl	(%rbp,%r11), %r8d
	cmpb	%r8b, %dl
	movl	%r8d, %eax
	cmovbl	%edx, %eax
	movl	%r8d, -100(%rsp)
	cmovbel	%r8d, %edx
	cmpb	%dl, %r9b
	cmovbl	%r9d, %edx
	cmpb	%dl, %dil
	movl	%edx, %r9d
	cmovbl	%edi, %r9d
	cmoval	%edi, %edx
	movzbl	-4(%r14,%r11), %edi
	movzbl	-3(%r14,%r11), %r10d
	cmpb	%r10b, %dil
	movq	%r14, %rbp
	movl	%r10d, %r14d
	cmoval	%edi, %r10d
	cmovbl	%edi, %r14d
	movzbl	-2(%rbp,%r11), %r8d
	movzbl	-1(%rbp,%r11), %edi
	cmpb	%dil, %r8b
	movl	%edi, %ebx
	cmovbl	%r8d, %ebx
	cmoval	%r8d, %edi
	cmpb	%bl, %r14b
	movl	%ebx, %r8d
	cmovbl	%r14d, %r8d
	cmoval	%r14d, %ebx
	cmpb	%dil, %r10b
	cmovbl	%r10d, %edi
	cmpb	%bl, %dil
	movl	%ebx, %r14d
	cmovbl	%edi, %r14d
	cmovbel	%ebx, %edi
	movq	%rbp, 40(%rsp)
	movzbl	(%rbp,%r11), %ebx
	cmpb	%bl, %r8b
	movl	%ebx, %r10d
	cmovbl	%r8d, %r10d
	cmovbel	%ebx, %r8d
	cmpb	%r8b, %dil
	cmovbl	%edi, %r8d
	cmpb	%r8b, %r14b
	cmovbl	%r14d, %r8d
	movl	-112(%rsp), %edi
	cmpb	%dil, %al
	movl	%edi, %r14d
	cmovbl	%eax, %r14d
	cmovbel	%edi, %eax
	movl	-108(%rsp), %edi
	cmpb	%r12b, %dil
	movl	%r12d, %r11d
	cmovbl	%edi, %r11d
	cmoval	%edi, %r12d
	cmpb	%r9b, %r10b
	movl	%r9d, %ebp
	cmovbl	%r10d, %ebp
	cmovbel	%r9d, %r10d
	cmpb	%r15b, %sil
	movl	%r15d, %r9d
	cmovbl	%esi, %r9d
	cmoval	%esi, %r15d
	cmpb	%dl, %r13b
	movl	%edx, %edi
	cmovbl	%r13d, %edi
	cmoval	%r13d, %edx
	cmpb	%cl, %r8b
	movl	%ecx, %esi
	cmovbl	%r8d, %esi
	cmovbel	%ecx, %r8d
	cmpb	%r11b, %r14b
	cmoval	%r14d, %r11d
	cmpb	%r12b, %al
	movl	%r12d, %ecx
	cmovbl	%eax, %ecx
	cmoval	%eax, %r12d
	cmpb	%r9b, %bpl
	movl	%r9d, %r14d
	cmovbl	%ebp, %r14d
	cmoval	%ebp, %r9d
	cmpb	%r15b, %r10b
	cmovbl	%r10d, %r15d
	cmpb	%sil, %dil
	movl	%esi, %eax
	cmovbl	%edi, %eax
	cmoval	%edi, %esi
	cmpb	%r8b, %dl
	cmovbl	%edx, %r8d
	cmpb	%r11b, %cl
	cmovbel	%r11d, %ecx
	cmpb	%r9b, %r15b
	movl	%r9d, %r10d
	cmovbl	%r15d, %r10d
	cmovbel	%r9d, %r15d
	cmpb	%sil, %r8b
	movl	%esi, %edx
	cmovbl	%r8d, %edx
	cmovbel	%esi, %r8d
	cmpb	%r14b, %cl
	cmovbel	%r14d, %ecx
	cmpb	%r10b, %r12b
	movl	%r10d, %edi
	cmovbl	%r12d, %edi
	cmoval	%r12d, %r10d
	movl	-104(%rsp), %esi
	cmpb	%sil, %r8b
	jb	.LBB0_32
	movl	%esi, %r8d
.LBB0_32:
	cmpb	%cl, %dil
	movl	%ecx, %esi
	cmovbl	%edi, %esi
	cmoval	%edi, %ecx
	cmpb	%r15b, %r10b
	movl	%r15d, %r9d
	cmovbl	%r10d, %r9d
	cmoval	%r10d, %r15d
	cmpb	%r8b, %dl
	movl	%r8d, %edi
	cmovbl	%edx, %edi
	cmoval	%edx, %r8d
	cmpb	%al, %cl
	movq	8(%rsp), %r11
	ja	.LBB0_34
	movl	%eax, %ecx
	jmp	.LBB0_34
.Lfunc_end0:
	.size	ouro_median5_avx2, .Lfunc_end0-ouro_median5_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
