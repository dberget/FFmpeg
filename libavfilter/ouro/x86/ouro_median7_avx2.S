/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.text.unlikely.,"ax",@progbits
	.globl	ouro_median7_avx2
	.p2align	4
	.type	ouro_median7_avx2,@function
ouro_median7_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$1624, %rsp
	movq	%rsi, 160(%rsp)
	testq	%rsi, %rsi
	je	.LBB0_14
	movq	%r8, %r14
	movq	%rdx, %r15
	movq	%rdi, %r12
	movq	1728(%rsp), %r13
	movq	1712(%rsp), %rbp
	movq	1696(%rsp), %rbx
	movq	1680(%rsp), %r10
	movq	160(%rsp), %r11
	cmpq	$4, %r11
	jae	.LBB0_3
	xorl	%r11d, %r11d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710624, %rax
	cmpq	$32, %r11
	jae	.LBB0_5
	xorl	%r11d, %r11d
	jmp	.LBB0_9
.LBB0_5:
	andq	%rax, %r11
	xorl	%eax, %eax
	movq	1824(%rsp), %rsi
	movq	1808(%rsp), %rdi
	movq	1792(%rsp), %r8
	movq	1776(%rsp), %r9
	movq	%r10, %rcx
	movq	1760(%rsp), %r10
.LBB0_6:
	vmovdqu	(%r12,%rax), %ymm0
	vmovdqu	(%r15,%rax), %ymm1
	vpminub	%ymm1, %ymm0, %ymm2
	vpmaxub	%ymm1, %ymm0, %ymm0
	vmovdqu	(%r14,%rax), %ymm1
	vmovdqu	(%rcx,%rax), %ymm3
	vpminub	%ymm3, %ymm1, %ymm4
	vpmaxub	%ymm3, %ymm1, %ymm1
	vmovdqu	(%rbx,%rax), %ymm3
	vmovdqu	(%rbp,%rax), %ymm5
	vpminub	%ymm5, %ymm3, %ymm6
	vpmaxub	%ymm5, %ymm3, %ymm3
	vpminub	%ymm4, %ymm2, %ymm5
	vpmaxub	%ymm4, %ymm2, %ymm2
	vpminub	%ymm1, %ymm0, %ymm4
	vpmaxub	%ymm1, %ymm0, %ymm0
	vmovdqu	(%r13,%rax), %ymm1
	vpminub	%ymm1, %ymm6, %ymm7
	vpmaxub	%ymm1, %ymm6, %ymm1
	vpminub	%ymm2, %ymm4, %ymm6
	vpmaxub	%ymm2, %ymm4, %ymm2
	vpminub	%ymm1, %ymm3, %ymm4
	vpmaxub	%ymm1, %ymm3, %ymm1
	vpminub	%ymm7, %ymm5, %ymm3
	vpmaxub	%ymm7, %ymm5, %ymm5
	vpminub	%ymm4, %ymm6, %ymm7
	vpmaxub	%ymm4, %ymm6, %ymm4
	vpminub	%ymm1, %ymm2, %ymm6
	vpmaxub	%ymm1, %ymm2, %ymm1
	vpminub	%ymm5, %ymm6, %ymm2
	vpmaxub	%ymm5, %ymm6, %ymm5
	vpminub	%ymm4, %ymm0, %ymm6
	vpmaxub	%ymm4, %ymm0, %ymm0
	vpminub	%ymm2, %ymm7, %ymm4
	vpmaxub	%ymm2, %ymm7, %ymm2
	vpminub	%ymm5, %ymm6, %ymm7
	vpmaxub	%ymm5, %ymm6, %ymm5
	vpminub	%ymm1, %ymm0, %ymm6
	vpmaxub	%ymm1, %ymm0, %ymm0
	vmovdqu	%ymm3, 3(%r10,%rax)
	vmovdqu	%ymm4, 3(%r9,%rax)
	vmovdqu	%ymm2, 3(%r8,%rax)
	vmovdqu	%ymm7, 3(%rdi,%rax)
	vmovdqu	%ymm5, 3(%rsi,%rax)
	movq	1840(%rsp), %rdx
	vmovdqu	%ymm6, 3(%rdx,%rax)
	movq	1856(%rsp), %rdx
	vmovdqu	%ymm0, 3(%rdx,%rax)
	addq	$32, %rax
	cmpq	%rax, %r11
	jne	.LBB0_6
	cmpq	%r11, 160(%rsp)
	movabsq	$281474976710624, %rax
	je	.LBB0_14
	movq	%rcx, %r10
	testb	$28, 160(%rsp)
	je	.LBB0_12
.LBB0_9:
	addq	$28, %rax
	andq	160(%rsp), %rax
	movq	%rax, 112(%rsp)
	movq	1760(%rsp), %rax
	addq	$3, %rax
	movq	%rax, 176(%rsp)
	movq	1776(%rsp), %rax
	leaq	3(%rax), %rax
	movq	%rax, 208(%rsp)
	movq	1792(%rsp), %rax
	movq	%rbx, %r9
	leaq	3(%rax), %rax
	movq	%rax, 288(%rsp)
	movq	1808(%rsp), %rax
	leaq	3(%rax), %rax
	movq	%rax, 272(%rsp)
	movq	1824(%rsp), %rax
	leaq	3(%rax), %rax
	movq	%rax, 320(%rsp)
	movq	1840(%rsp), %rax
	leaq	3(%rax), %rax
	movq	%rax, 304(%rsp)
	movq	1856(%rsp), %rax
	leaq	3(%rax), %rax
	movq	%rax, 256(%rsp)
	movq	%r12, 336(%rsp)
	movq	%r12, %rsi
	movq	%r15, 352(%rsp)
	movq	%r15, %rdi
	movq	%r14, 368(%rsp)
	movq	%r14, %rdx
	movq	%rbp, %rcx
	movq	%r13, %r8
	movq	112(%rsp), %rax
.LBB0_10:
	movq	%r10, 96(%rsp)
	vmovd	(%rsi,%r11), %xmm0
	vmovd	(%rdi,%r11), %xmm1
	vpminub	%xmm1, %xmm0, %xmm2
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovd	(%rdx,%r11), %xmm1
	vmovd	(%r10,%r11), %xmm3
	vpminub	%xmm3, %xmm1, %xmm4
	vpmaxub	%xmm3, %xmm1, %xmm1
	vmovd	(%r9,%r11), %xmm3
	vmovd	(%rcx,%r11), %xmm5
	vpminub	%xmm5, %xmm3, %xmm6
	vpmaxub	%xmm5, %xmm3, %xmm3
	vpminub	%xmm4, %xmm2, %xmm5
	vpmaxub	%xmm4, %xmm2, %xmm2
	vpminub	%xmm1, %xmm0, %xmm4
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovd	(%r8,%r11), %xmm1
	vpminub	%xmm1, %xmm6, %xmm7
	vpmaxub	%xmm1, %xmm6, %xmm1
	vpminub	%xmm2, %xmm4, %xmm6
	vpmaxub	%xmm2, %xmm4, %xmm2
	vpminub	%xmm1, %xmm3, %xmm4
	vpmaxub	%xmm1, %xmm3, %xmm1
	vpminub	%xmm7, %xmm5, %xmm3
	vpmaxub	%xmm7, %xmm5, %xmm5
	vpminub	%xmm4, %xmm6, %xmm7
	vpmaxub	%xmm4, %xmm6, %xmm4
	vpminub	%xmm1, %xmm2, %xmm6
	vpmaxub	%xmm1, %xmm2, %xmm1
	vpminub	%xmm5, %xmm6, %xmm2
	vpmaxub	%xmm5, %xmm6, %xmm5
	vpminub	%xmm4, %xmm0, %xmm6
	vpmaxub	%xmm4, %xmm0, %xmm0
	vpminub	%xmm2, %xmm7, %xmm4
	vpmaxub	%xmm2, %xmm7, %xmm2
	vpminub	%xmm5, %xmm6, %xmm7
	vpmaxub	%xmm5, %xmm6, %xmm5
	vpminub	%xmm1, %xmm0, %xmm6
	vpmaxub	%xmm1, %xmm0, %xmm0
	movq	%rsi, %r14
	movq	176(%rsp), %rsi
	vmovd	%xmm3, (%rsi,%r11)
	movq	208(%rsp), %rbx
	vmovd	%xmm4, (%rbx,%r11)
	movq	288(%rsp), %r15
	vmovd	%xmm2, (%r15,%r11)
	movq	272(%rsp), %r12
	vmovd	%xmm7, (%r12,%r11)
	movq	320(%rsp), %r13
	vmovd	%xmm5, (%r13,%r11)
	movq	304(%rsp), %rbp
	vmovd	%xmm6, (%rbp,%r11)
	movq	%rdx, %r10
	movq	%rdi, %rdx
	movq	256(%rsp), %rdi
	vmovd	%xmm0, (%rdi,%r11)
	addq	$4, %rsi
	movq	%rsi, 176(%rsp)
	movq	%r14, %rsi
	addq	$4, %rbx
	movq	%rbx, 208(%rsp)
	addq	$4, %r15
	movq	%r15, 288(%rsp)
	addq	$4, %r12
	movq	%r12, 272(%rsp)
	addq	$4, %r13
	movq	%r13, 320(%rsp)
	addq	$4, %rbp
	movq	%rbp, 304(%rsp)
	addq	$4, %rdi
	movq	%rdi, 256(%rsp)
	movq	%rdx, %rdi
	movq	%r10, %rdx
	movq	96(%rsp), %r10
	addq	$-4, %rax
	addq	$4, %r8
	addq	$4, %rcx
	addq	$4, %r9
	addq	$4, %r10
	addq	$4, %rdx
	addq	$4, %rdi
	addq	$4, %rsi
	cmpq	%rax, %r11
	jne	.LBB0_10
	movq	112(%rsp), %rax
	movq	%rax, %r11
	cmpq	%rax, 160(%rsp)
	movq	368(%rsp), %r14
	movq	352(%rsp), %r15
	movq	336(%rsp), %r12
	movq	1728(%rsp), %r13
	movq	1712(%rsp), %rbp
	movq	1696(%rsp), %rbx
	movq	1680(%rsp), %r10
	je	.LBB0_14
.LBB0_12:
	movq	1856(%rsp), %rax
	leaq	3(%rax), %rcx
	movq	1840(%rsp), %rax
	leaq	3(%rax), %rdx
	movq	1824(%rsp), %rax
	leaq	3(%rax), %r8
	movq	1808(%rsp), %rax
	leaq	3(%rax), %r9
	movq	1792(%rsp), %rax
	addq	$3, %rax
	movq	%rax, 176(%rsp)
	movq	1776(%rsp), %rax
	addq	$3, %rax
	movq	%rax, 208(%rsp)
	movq	1760(%rsp), %rax
	addq	$3, %rax
	movq	%rax, 288(%rsp)
	movq	160(%rsp), %rdi
.LBB0_13:
	movq	%r12, 336(%rsp)
	movq	%rdi, 112(%rsp)
	movq	%r9, 96(%rsp)
	movq	%r8, 256(%rsp)
	movq	%rdx, 304(%rsp)
	movq	%rcx, 320(%rsp)
	movq	%r10, 272(%rsp)
	movq	%r15, 352(%rsp)
	movq	%r14, 368(%rsp)
	movzbl	(%r12,%r11), %ecx
	movzbl	(%r15,%r11), %r8d
	cmpb	%r8b, %cl
	movl	%r8d, %r9d
	cmovbl	%ecx, %r9d
	cmoval	%ecx, %r8d
	movzbl	(%r14,%r11), %ecx
	movzbl	(%r10,%r11), %edx
	cmpb	%dl, %cl
	movl	%edx, %edi
	cmoval	%ecx, %edx
	cmovbl	%ecx, %edi
	movzbl	(%rbx,%r11), %r10d
	movzbl	(%rbp,%r11), %r14d
	cmpb	%r14b, %r10b
	movl	%r14d, %ecx
	cmovbl	%r10d, %ecx
	cmoval	%r10d, %r14d
	cmpb	%dil, %r9b
	movl	%edi, %r15d
	cmovbl	%r9d, %r15d
	cmoval	%r9d, %edi
	cmpb	%dl, %r8b
	movl	%edx, %r9d
	cmovbl	%r8d, %r9d
	cmoval	%r8d, %edx
	movzbl	(%r13,%r11), %r8d
	cmpb	%r8b, %cl
	movl	%r8d, %r10d
	cmovbl	%ecx, %r10d
	cmovbel	%r8d, %ecx
	cmpb	%dil, %r9b
	movq	%rbx, %rax
	movl	%edi, %r12d
	cmovbl	%r9d, %r12d
	cmovbel	%edi, %r9d
	cmpb	%cl, %r14b
	movl	%ecx, %edi
	cmovbl	%r14d, %edi
	cmoval	%r14d, %ecx
	cmpb	%r10b, %r15b
	movl	%r10d, %r8d
	cmovbl	%r15d, %r8d
	cmoval	%r15d, %r10d
	cmpb	%dil, %r12b
	movl	%edi, %r14d
	cmovbl	%r12d, %r14d
	cmoval	%r12d, %edi
	movq	%rax, %rbx
	cmpb	%cl, %r9b
	movl	%ecx, %r15d
	cmovbl	%r9d, %r15d
	cmoval	%r9d, %ecx
	cmpb	%r10b, %r15b
	movl	%r10d, %r9d
	cmovbl	%r15d, %r9d
	cmovbel	%r10d, %r15d
	cmpb	%dil, %dl
	movl	%edi, %r10d
	cmovbl	%edx, %r10d
	cmoval	%edx, %edi
	cmpb	%r9b, %r14b
	movl	%r9d, %edx
	cmovbl	%r14d, %edx
	cmoval	%r14d, %r9d
	cmpb	%r15b, %r10b
	movl	%r15d, %r14d
	cmovbl	%r10d, %r14d
	cmovbel	%r15d, %r10d
	cmpb	%cl, %dil
	movl	%ecx, %r15d
	cmovbl	%edi, %r15d
	cmovbel	%ecx, %edi
	movq	320(%rsp), %rcx
	movq	288(%rsp), %r12
	movb	%r8b, (%r12,%r11)
	movq	256(%rsp), %r8
	movq	208(%rsp), %rsi
	movb	%dl, (%rsi,%r11)
	movq	304(%rsp), %rdx
	movq	176(%rsp), %rax
	movb	%r9b, (%rax,%r11)
	movq	96(%rsp), %r9
	movb	%r14b, (%r9,%r11)
	movq	368(%rsp), %r14
	movb	%r10b, (%r8,%r11)
	movq	272(%rsp), %r10
	movb	%r15b, (%rdx,%r11)
	movq	352(%rsp), %r15
	movb	%dil, (%rcx,%r11)
	movq	112(%rsp), %rdi
	decq	%rdi
	incq	%rcx
	incq	%rdx
	incq	%r8
	incq	%r9
	incq	%rax
	movq	%rax, 176(%rsp)
	incq	%rsi
	movq	%rsi, 208(%rsp)
	incq	%r12
	movq	%r12, 288(%rsp)
	movq	336(%rsp), %r12
	incq	%r13
	incq	%rbp
	incq	%rbx
	incq	%r10
	incq	%r14
	incq	%r15
	incq	%r12
	cmpq	%rdi, %r11
	jne	.LBB0_13
.LBB0_14:
	movq	1760(%rsp), %r11
	movb	3(%r11), %al
	movb	%al, (%r11)
	movq	160(%rsp), %rdx
	movb	2(%r11,%rdx), %al
	movb	%al, 3(%r11,%rdx)
	movb	3(%r11), %cl
	movb	%cl, 1(%r11)
	movb	%al, 4(%r11,%rdx)
	movb	%cl, 2(%r11)
	movb	2(%r11,%rdx), %al
	movb	%al, 5(%r11,%rdx)
	movq	1776(%rsp), %rdi
	movb	3(%rdi), %al
	movb	%al, (%rdi)
	movb	2(%rdi,%rdx), %al
	movb	%al, 3(%rdi,%rdx)
	movb	3(%rdi), %cl
	movb	%cl, 1(%rdi)
	movb	%al, 4(%rdi,%rdx)
	movb	%cl, 2(%rdi)
	movb	2(%rdi,%rdx), %al
	movb	%al, 5(%rdi,%rdx)
	movq	1792(%rsp), %rbp
	movb	3(%rbp), %al
	movb	%al, (%rbp)
	movb	2(%rbp,%rdx), %al
	movb	%al, 3(%rbp,%rdx)
	movb	3(%rbp), %cl
	movb	%cl, 1(%rbp)
	movb	%al, 4(%rbp,%rdx)
	movb	%cl, 2(%rbp)
	movb	2(%rbp,%rdx), %al
	movb	%al, 5(%rbp,%rdx)
	movq	1808(%rsp), %r13
	movb	3(%r13), %al
	movb	%al, (%r13)
	movb	2(%r13,%rdx), %al
	movb	%al, 3(%r13,%rdx)
	movb	3(%r13), %cl
	movb	%cl, 1(%r13)
	movb	%al, 4(%r13,%rdx)
	movb	%cl, 2(%r13)
	movb	2(%r13,%rdx), %al
	movb	%al, 5(%r13,%rdx)
	movq	1824(%rsp), %r12
	movb	3(%r12), %al
	movb	%al, (%r12)
	movb	2(%r12,%rdx), %al
	movb	%al, 3(%r12,%rdx)
	movb	3(%r12), %cl
	movb	%cl, 1(%r12)
	movb	%al, 4(%r12,%rdx)
	movb	%cl, 2(%r12)
	movb	2(%r12,%rdx), %al
	movb	%al, 5(%r12,%rdx)
	movq	1840(%rsp), %r15
	movb	3(%r15), %al
	movb	%al, (%r15)
	movb	2(%r15,%rdx), %al
	movb	%al, 3(%r15,%rdx)
	movb	3(%r15), %cl
	movb	%cl, 1(%r15)
	movb	%al, 4(%r15,%rdx)
	movb	%cl, 2(%r15)
	movb	2(%r15,%rdx), %al
	movb	%al, 5(%r15,%rdx)
	movq	1856(%rsp), %rbx
	movb	3(%rbx), %al
	movb	%al, (%rbx)
	movb	2(%rbx,%rdx), %al
	movb	%al, 3(%rbx,%rdx)
	movb	3(%rbx), %cl
	movb	%cl, 1(%rbx)
	movb	%al, 4(%rbx,%rdx)
	movb	%cl, 2(%rbx)
	movb	2(%rbx,%rdx), %al
	movb	%al, 5(%rbx,%rdx)
	testq	%rdx, %rdx
	je	.LBB0_303
	movq	1864(%rsp), %r8
	movq	1848(%rsp), %rsi
	movq	1832(%rsp), %r9
	movq	1816(%rsp), %r10
	movq	1744(%rsp), %rcx
	addq	$15, %rdx
	movq	%rdx, %r14
	shrq	$4, %r14
	movabsq	$562949953421296, %rax
	andq	%rdx, %rax
	cmpq	1752(%rsp), %rax
	ja	.LBB0_25
	orq	$6, %rax
	cmpq	1768(%rsp), %rax
	ja	.LBB0_25
	cmpq	1784(%rsp), %rax
	ja	.LBB0_25
	cmpq	1800(%rsp), %rax
	ja	.LBB0_25
	cmpq	%r10, %rax
	ja	.LBB0_25
	cmpq	%r9, %rax
	ja	.LBB0_25
	cmpq	%rsi, %rax
	ja	.LBB0_25
	cmpq	%r8, %rax
	ja	.LBB0_25
	xorl	%eax, %eax
.LBB0_24:
	vmovdqu	(%r11,%rax), %xmm0
	vmovdqu	1(%r11,%rax), %xmm1
	vmovdqu	2(%r11,%rax), %xmm2
	vmovdqu	3(%r11,%rax), %xmm3
	vpminub	%xmm1, %xmm0, %xmm4
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpminub	%xmm3, %xmm2, %xmm1
	vpmaxub	%xmm3, %xmm2, %xmm2
	vmovdqu	4(%r11,%rax), %xmm3
	vmovdqu	5(%r11,%rax), %xmm5
	vpminub	%xmm5, %xmm3, %xmm6
	vpmaxub	%xmm5, %xmm3, %xmm3
	vpminub	%xmm1, %xmm4, %xmm5
	vpmaxub	%xmm1, %xmm4, %xmm1
	vpminub	%xmm2, %xmm0, %xmm4
	vpmaxub	%xmm2, %xmm0, %xmm0
	vmovdqu	6(%r11,%rax), %xmm2
	vpminub	%xmm2, %xmm6, %xmm7
	vpmaxub	%xmm7, %xmm5, %xmm5
	vpmaxub	%xmm2, %xmm6, %xmm2
	vpminub	%xmm1, %xmm4, %xmm6
	vpmaxub	%xmm1, %xmm4, %xmm1
	vpminub	%xmm2, %xmm3, %xmm4
	vpmaxub	%xmm4, %xmm6, %xmm4
	vpmaxub	%xmm2, %xmm3, %xmm2
	vpminub	%xmm2, %xmm1, %xmm3
	vpmaxub	%xmm5, %xmm3, %xmm3
	vpmaxub	%xmm2, %xmm1, %xmm1
	vpminub	%xmm4, %xmm0, %xmm2
	vpmaxub	%xmm3, %xmm2, %xmm14
	vpmaxub	%xmm4, %xmm0, %xmm0
	vpminub	%xmm1, %xmm0, %xmm2
	vmovdqa	%xmm2, 432(%rsp)
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, 96(%rsp)
	vmovdqu	(%rdi,%rax), %xmm0
	vmovdqu	1(%rdi,%rax), %xmm1
	vmovdqu	2(%rdi,%rax), %xmm2
	vmovdqu	3(%rdi,%rax), %xmm3
	vpminub	%xmm1, %xmm0, %xmm4
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpminub	%xmm3, %xmm2, %xmm1
	vpmaxub	%xmm3, %xmm2, %xmm2
	vmovdqu	4(%rdi,%rax), %xmm3
	vmovdqu	5(%rdi,%rax), %xmm5
	vpminub	%xmm5, %xmm3, %xmm6
	vpmaxub	%xmm5, %xmm3, %xmm3
	vpminub	%xmm1, %xmm4, %xmm5
	vpmaxub	%xmm1, %xmm4, %xmm1
	vpminub	%xmm2, %xmm0, %xmm4
	vpmaxub	%xmm2, %xmm0, %xmm0
	vmovdqu	6(%rdi,%rax), %xmm2
	vpminub	%xmm2, %xmm6, %xmm7
	vpmaxub	%xmm7, %xmm5, %xmm5
	vpmaxub	%xmm2, %xmm6, %xmm2
	vpminub	%xmm1, %xmm4, %xmm6
	vpmaxub	%xmm1, %xmm4, %xmm1
	vpminub	%xmm2, %xmm3, %xmm4
	vpmaxub	%xmm4, %xmm6, %xmm4
	vpmaxub	%xmm2, %xmm3, %xmm2
	vpminub	%xmm2, %xmm1, %xmm3
	vpmaxub	%xmm5, %xmm3, %xmm3
	vpmaxub	%xmm2, %xmm1, %xmm1
	vpminub	%xmm4, %xmm0, %xmm2
	vpmaxub	%xmm4, %xmm0, %xmm0
	vpminub	%xmm3, %xmm2, %xmm4
	vmovdqa	%xmm4, 352(%rsp)
	vpmaxub	%xmm3, %xmm2, %xmm2
	vmovdqa	%xmm2, 368(%rsp)
	vpminub	%xmm1, %xmm0, %xmm2
	vmovdqa	%xmm2, 288(%rsp)
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, 208(%rsp)
	vmovdqu	(%rbp,%rax), %xmm0
	vmovdqu	1(%rbp,%rax), %xmm1
	vmovdqu	2(%rbp,%rax), %xmm2
	vmovdqu	3(%rbp,%rax), %xmm3
	vpminub	%xmm1, %xmm0, %xmm4
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpminub	%xmm3, %xmm2, %xmm1
	vpmaxub	%xmm3, %xmm2, %xmm2
	vmovdqu	4(%rbp,%rax), %xmm3
	vmovdqu	5(%rbp,%rax), %xmm5
	vpminub	%xmm5, %xmm3, %xmm6
	vpmaxub	%xmm5, %xmm3, %xmm3
	vpminub	%xmm1, %xmm4, %xmm5
	vpmaxub	%xmm1, %xmm4, %xmm1
	vpminub	%xmm2, %xmm0, %xmm4
	vpmaxub	%xmm2, %xmm0, %xmm0
	vmovdqu	6(%rbp,%rax), %xmm2
	vpminub	%xmm2, %xmm6, %xmm7
	vpmaxub	%xmm7, %xmm5, %xmm5
	vpmaxub	%xmm2, %xmm6, %xmm2
	vpminub	%xmm1, %xmm4, %xmm6
	vpmaxub	%xmm1, %xmm4, %xmm1
	vpminub	%xmm2, %xmm3, %xmm4
	vpmaxub	%xmm2, %xmm3, %xmm2
	vpminub	%xmm4, %xmm6, %xmm3
	vpmaxub	%xmm4, %xmm6, %xmm4
	vpminub	%xmm2, %xmm1, %xmm6
	vpmaxub	%xmm2, %xmm1, %xmm1
	vpminub	%xmm5, %xmm6, %xmm2
	vpmaxub	%xmm2, %xmm3, %xmm2
	vmovdqa	%xmm2, 320(%rsp)
	vpmaxub	%xmm5, %xmm6, %xmm2
	vpminub	%xmm4, %xmm0, %xmm3
	vpmaxub	%xmm4, %xmm0, %xmm0
	vpminub	%xmm2, %xmm3, %xmm4
	vmovdqa	%xmm4, 304(%rsp)
	vpmaxub	%xmm2, %xmm3, %xmm2
	vmovdqa	%xmm2, 272(%rsp)
	vpminub	%xmm1, %xmm0, %xmm2
	vmovdqa	%xmm2, 336(%rsp)
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, 176(%rsp)
	vmovdqu	(%r13,%rax), %xmm0
	vmovdqu	1(%r13,%rax), %xmm1
	vmovdqu	2(%r13,%rax), %xmm2
	vpminub	%xmm1, %xmm0, %xmm3
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovdqu	3(%r13,%rax), %xmm1
	vpminub	%xmm1, %xmm2, %xmm4
	vpmaxub	%xmm1, %xmm2, %xmm1
	vmovdqu	4(%r13,%rax), %xmm2
	vmovdqu	5(%r13,%rax), %xmm5
	vpminub	%xmm5, %xmm2, %xmm6
	vpmaxub	%xmm5, %xmm2, %xmm2
	vpminub	%xmm4, %xmm3, %xmm5
	vpmaxub	%xmm4, %xmm3, %xmm3
	vpminub	%xmm1, %xmm0, %xmm4
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovdqu	6(%r13,%rax), %xmm1
	vpminub	%xmm1, %xmm6, %xmm7
	vpmaxub	%xmm7, %xmm5, %xmm5
	vpmaxub	%xmm1, %xmm6, %xmm1
	vpminub	%xmm3, %xmm4, %xmm6
	vpmaxub	%xmm3, %xmm4, %xmm3
	vpminub	%xmm1, %xmm2, %xmm4
	vpmaxub	%xmm1, %xmm2, %xmm1
	vpminub	%xmm4, %xmm6, %xmm2
	vpmaxub	%xmm4, %xmm6, %xmm4
	vpminub	%xmm1, %xmm3, %xmm6
	vpmaxub	%xmm1, %xmm3, %xmm1
	vpminub	%xmm5, %xmm6, %xmm3
	vpmaxub	%xmm5, %xmm6, %xmm5
	vpminub	%xmm4, %xmm0, %xmm6
	vpmaxub	%xmm4, %xmm0, %xmm0
	vpminub	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, 256(%rsp)
	vpminub	%xmm3, %xmm2, %xmm10
	vpmaxub	%xmm3, %xmm2, %xmm11
	vpminub	%xmm5, %xmm6, %xmm0
	vmovdqa	%xmm0, 160(%rsp)
	vpmaxub	%xmm5, %xmm6, %xmm0
	vmovdqa	%xmm0, 112(%rsp)
	vmovdqu	(%r12,%rax), %xmm0
	vmovdqu	1(%r12,%rax), %xmm1
	vpminub	%xmm1, %xmm0, %xmm2
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovdqu	2(%r12,%rax), %xmm1
	vmovdqu	3(%r12,%rax), %xmm3
	vpminub	%xmm3, %xmm1, %xmm4
	vpmaxub	%xmm3, %xmm1, %xmm1
	vmovdqu	4(%r12,%rax), %xmm3
	vmovdqu	5(%r12,%rax), %xmm5
	vpminub	%xmm5, %xmm3, %xmm6
	vpmaxub	%xmm5, %xmm3, %xmm3
	vpminub	%xmm4, %xmm2, %xmm7
	vpmaxub	%xmm4, %xmm2, %xmm2
	vpminub	%xmm1, %xmm0, %xmm4
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovdqu	6(%r12,%rax), %xmm1
	vpminub	%xmm1, %xmm6, %xmm8
	vpmaxub	%xmm1, %xmm6, %xmm1
	vpminub	%xmm2, %xmm4, %xmm6
	vpmaxub	%xmm2, %xmm4, %xmm2
	vpminub	%xmm1, %xmm3, %xmm4
	vpmaxub	%xmm1, %xmm3, %xmm1
	vpminub	%xmm1, %xmm2, %xmm1
	vpminub	%xmm7, %xmm8, %xmm12
	vpmaxub	%xmm7, %xmm8, %xmm2
	vpminub	%xmm4, %xmm6, %xmm3
	vpmaxub	%xmm4, %xmm6, %xmm4
	vpminub	%xmm4, %xmm0, %xmm0
	vpminub	%xmm2, %xmm1, %xmm6
	vpmaxub	%xmm2, %xmm1, %xmm1
	vpminub	%xmm6, %xmm3, %xmm13
	vpmaxub	%xmm6, %xmm3, %xmm2
	vmovdqa	%xmm2, 384(%rsp)
	vpminub	%xmm1, %xmm0, %xmm2
	vmovdqa	%xmm2, 816(%rsp)
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, 400(%rsp)
	vmovdqu	(%r15,%rax), %xmm0
	vmovdqu	1(%r15,%rax), %xmm1
	vpminub	%xmm1, %xmm0, %xmm5
	vpmaxub	%xmm1, %xmm0, %xmm6
	vmovdqu	2(%r15,%rax), %xmm1
	vmovdqu	3(%r15,%rax), %xmm3
	vpminub	%xmm3, %xmm1, %xmm2
	vpmaxub	%xmm3, %xmm1, %xmm1
	vmovdqu	4(%r15,%rax), %xmm3
	vmovdqu	5(%r15,%rax), %xmm0
	vpminub	%xmm0, %xmm3, %xmm4
	vpmaxub	%xmm0, %xmm3, %xmm3
	vpminub	%xmm2, %xmm5, %xmm7
	vpmaxub	%xmm2, %xmm5, %xmm2
	vpminub	%xmm1, %xmm6, %xmm5
	vpmaxub	%xmm1, %xmm6, %xmm1
	vmovdqu	6(%r15,%rax), %xmm6
	vpminub	%xmm6, %xmm4, %xmm0
	vpmaxub	%xmm6, %xmm4, %xmm4
	vpminub	%xmm2, %xmm5, %xmm6
	vpmaxub	%xmm2, %xmm5, %xmm2
	vpminub	%xmm4, %xmm3, %xmm5
	vpmaxub	%xmm4, %xmm3, %xmm3
	vpminub	%xmm3, %xmm2, %xmm2
	vpminub	%xmm0, %xmm7, %xmm4
	vpmaxub	%xmm0, %xmm7, %xmm0
	vpminub	%xmm5, %xmm6, %xmm7
	vpmaxub	%xmm5, %xmm6, %xmm3
	vpminub	%xmm3, %xmm1, %xmm1
	vpminub	%xmm0, %xmm2, %xmm5
	vpmaxub	%xmm0, %xmm2, %xmm0
	vpminub	%xmm0, %xmm1, %xmm0
	vmovdqa	%xmm0, 416(%rsp)
	vpminub	%xmm5, %xmm7, %xmm15
	vpmaxub	%xmm5, %xmm7, %xmm8
	vmovdqu	(%rbx,%rax), %xmm0
	vmovdqu	1(%rbx,%rax), %xmm5
	vpminub	%xmm5, %xmm0, %xmm6
	vpmaxub	%xmm5, %xmm0, %xmm0
	vmovdqu	2(%rbx,%rax), %xmm5
	vmovdqu	3(%rbx,%rax), %xmm7
	vpminub	%xmm7, %xmm5, %xmm1
	vpmaxub	%xmm7, %xmm5, %xmm5
	vpminub	%xmm5, %xmm0, %xmm3
	vmovdqu	4(%rbx,%rax), %xmm5
	vmovdqu	5(%rbx,%rax), %xmm7
	vpminub	%xmm7, %xmm5, %xmm0
	vpmaxub	%xmm7, %xmm5, %xmm5
	vpminub	%xmm1, %xmm6, %xmm7
	vpmaxub	%xmm1, %xmm6, %xmm1
	vmovdqu	6(%rbx,%rax), %xmm6
	vpminub	%xmm6, %xmm0, %xmm2
	vpmaxub	%xmm6, %xmm0, %xmm0
	vpminub	%xmm1, %xmm3, %xmm6
	vpmaxub	%xmm1, %xmm3, %xmm1
	vpminub	%xmm0, %xmm5, %xmm3
	vpminub	%xmm3, %xmm6, %xmm3
	vpmaxub	%xmm0, %xmm5, %xmm0
	vpminub	%xmm0, %xmm1, %xmm0
	vpminub	%xmm2, %xmm7, %xmm1
	vpmaxub	%xmm2, %xmm7, %xmm2
	vpminub	%xmm2, %xmm0, %xmm0
	vpminub	%xmm0, %xmm3, %xmm2
	vpmaxub	%xmm0, %xmm3, %xmm3
	vpminub	%xmm14, %xmm12, %xmm9
	vpmaxub	%xmm14, %xmm12, %xmm0
	vmovdqa	%xmm0, 448(%rsp)
	vmovdqa	352(%rsp), %xmm0
	vpminub	%xmm0, %xmm10, %xmm7
	vpmaxub	%xmm0, %xmm10, %xmm12
	vmovdqa	320(%rsp), %xmm0
	vpminub	%xmm4, %xmm0, %xmm5
	vmovdqa	%xmm5, 480(%rsp)
	vpmaxub	%xmm4, %xmm0, %xmm6
	vmovdqa	432(%rsp), %xmm0
	vpminub	%xmm0, %xmm13, %xmm4
	vpmaxub	%xmm0, %xmm13, %xmm0
	vmovdqa	%xmm0, 576(%rsp)
	vmovdqa	304(%rsp), %xmm0
	vpminub	%xmm0, %xmm11, %xmm5
	vmovdqa	%xmm5, 560(%rsp)
	vpmaxub	%xmm0, %xmm11, %xmm0
	vmovdqa	%xmm0, 432(%rsp)
	vmovdqa	368(%rsp), %xmm0
	vpminub	%xmm1, %xmm0, %xmm11
	vpmaxub	%xmm1, %xmm0, %xmm14
	vmovdqa	384(%rsp), %xmm0
	vpminub	%xmm0, %xmm15, %xmm1
	vmovdqa	%xmm1, (%rsp)
	vpmaxub	%xmm0, %xmm15, %xmm0
	vmovdqa	%xmm0, 368(%rsp)
	vmovdqa	272(%rsp), %xmm0
	vmovdqa	160(%rsp), %xmm10
	vpminub	%xmm0, %xmm10, %xmm1
	vpmaxub	%xmm0, %xmm10, %xmm0
	vmovdqa	%xmm0, 272(%rsp)
	vmovdqa	288(%rsp), %xmm0
	vmovdqa	96(%rsp), %xmm5
	vpminub	%xmm5, %xmm0, %xmm10
	vmovdqa	%xmm10, 384(%rsp)
	vpmaxub	%xmm5, %xmm0, %xmm0
	vmovdqa	%xmm0, 160(%rsp)
	vmovdqa	816(%rsp), %xmm0
	vpminub	%xmm0, %xmm8, %xmm13
	vpmaxub	%xmm0, %xmm8, %xmm0
	vmovdqa	%xmm0, 464(%rsp)
	vmovdqa	112(%rsp), %xmm10
	vpminub	%xmm2, %xmm10, %xmm0
	vmovdqa	%xmm0, 816(%rsp)
	vpmaxub	%xmm2, %xmm10, %xmm0
	vmovdqa	%xmm0, 112(%rsp)
	vmovdqa	208(%rsp), %xmm0
	vmovdqa	336(%rsp), %xmm2
	vpminub	%xmm0, %xmm2, %xmm10
	vpmaxub	%xmm0, %xmm2, %xmm0
	vmovdqa	%xmm0, 592(%rsp)
	vmovdqa	416(%rsp), %xmm0
	vmovdqa	400(%rsp), %xmm2
	vpminub	%xmm0, %xmm2, %xmm5
	vmovdqa	%xmm5, 288(%rsp)
	vpmaxub	%xmm0, %xmm2, %xmm0
	vmovdqa	256(%rsp), %xmm2
	vpminub	%xmm3, %xmm2, %xmm15
	vpmaxub	%xmm3, %xmm2, %xmm3
	vpminub	%xmm3, %xmm0, %xmm0
	vmovdqa	%xmm0, 352(%rsp)
	vpminub	%xmm7, %xmm9, %xmm3
	vpmaxub	%xmm7, %xmm9, %xmm9
	vmovdqa	448(%rsp), %xmm0
	vpminub	%xmm0, %xmm12, %xmm8
	vpmaxub	%xmm0, %xmm12, %xmm0
	vmovdqa	%xmm0, 208(%rsp)
	vmovdqa	480(%rsp), %xmm2
	vpminub	%xmm4, %xmm2, %xmm7
	vpmaxub	%xmm7, %xmm3, %xmm0
	vmovdqa	%xmm0, 320(%rsp)
	vpmaxub	%xmm4, %xmm2, %xmm12
	vmovdqa	576(%rsp), %xmm0
	vpminub	%xmm0, %xmm6, %xmm7
	vpmaxub	%xmm0, %xmm6, %xmm0
	vmovdqa	%xmm0, 256(%rsp)
	vmovdqa	560(%rsp), %xmm2
	vpminub	%xmm2, %xmm11, %xmm0
	vmovdqa	%xmm0, 304(%rsp)
	vpmaxub	%xmm2, %xmm11, %xmm6
	vmovdqa	432(%rsp), %xmm0
	vpminub	%xmm0, %xmm14, %xmm5
	vpmaxub	%xmm0, %xmm14, %xmm0
	vmovdqa	%xmm0, 336(%rsp)
	vmovdqa	(%rsp), %xmm0
	vpminub	%xmm1, %xmm0, %xmm2
	vmovdqa	%xmm2, 432(%rsp)
	vpmaxub	%xmm1, %xmm0, %xmm14
	vmovdqa	368(%rsp), %xmm0
	vmovdqa	272(%rsp), %xmm1
	vpminub	%xmm1, %xmm0, %xmm4
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, 96(%rsp)
	vmovdqa	384(%rsp), %xmm1
	vpminub	%xmm1, %xmm13, %xmm0
	vmovdqa	%xmm0, 272(%rsp)
	vpmaxub	%xmm1, %xmm13, %xmm11
	vmovdqa	160(%rsp), %xmm0
	vmovdqa	464(%rsp), %xmm1
	vpminub	%xmm1, %xmm0, %xmm13
	vpmaxub	%xmm1, %xmm0, %xmm3
	vmovdqa	816(%rsp), %xmm1
	vpminub	%xmm1, %xmm10, %xmm0
	vmovdqa	%xmm0, 160(%rsp)
	vpmaxub	%xmm1, %xmm10, %xmm2
	vmovdqa	112(%rsp), %xmm10
	vmovdqa	592(%rsp), %xmm0
	vpminub	%xmm0, %xmm10, %xmm1
	vpmaxub	%xmm0, %xmm10, %xmm10
	vpminub	%xmm3, %xmm10, %xmm3
	vmovdqa	%xmm3, 368(%rsp)
	vmovdqa	288(%rsp), %xmm10
	vpminub	%xmm15, %xmm10, %xmm3
	vmovdqa	%xmm3, 112(%rsp)
	vpmaxub	%xmm15, %xmm10, %xmm3
	vpminub	%xmm9, %xmm8, %xmm15
	vpmaxub	%xmm9, %xmm8, %xmm8
	vpminub	%xmm7, %xmm12, %xmm9
	vpmaxub	%xmm9, %xmm15, %xmm0
	vmovdqa	%xmm0, 816(%rsp)
	vpmaxub	%xmm7, %xmm12, %xmm7
	vpminub	%xmm6, %xmm5, %xmm12
	vpmaxub	%xmm6, %xmm5, %xmm5
	vpminub	%xmm4, %xmm14, %xmm6
	vpmaxub	%xmm4, %xmm14, %xmm4
	vpminub	%xmm11, %xmm13, %xmm10
	vpmaxub	%xmm11, %xmm13, %xmm15
	vpminub	%xmm2, %xmm1, %xmm13
	vpmaxub	%xmm2, %xmm1, %xmm2
	vmovdqa	352(%rsp), %xmm1
	vpminub	%xmm3, %xmm1, %xmm0
	vmovdqa	%xmm0, 288(%rsp)
	vpmaxub	%xmm3, %xmm1, %xmm0
	vmovdqa	%xmm0, 384(%rsp)
	vpminub	%xmm7, %xmm8, %xmm9
	vpmaxub	320(%rsp), %xmm9, %xmm0
	vmovdqa	%xmm0, 416(%rsp)
	vpmaxub	%xmm7, %xmm8, %xmm0
	vmovdqa	%xmm0, 320(%rsp)
	vmovdqa	208(%rsp), %xmm0
	vmovdqa	256(%rsp), %xmm1
	vpminub	%xmm1, %xmm0, %xmm7
	vpmaxub	%xmm1, %xmm0, %xmm3
	vmovdqa	304(%rsp), %xmm1
	vmovdqa	432(%rsp), %xmm8
	vpminub	%xmm1, %xmm8, %xmm0
	vmovdqa	%xmm0, 352(%rsp)
	vpmaxub	%xmm1, %xmm8, %xmm14
	vpminub	%xmm6, %xmm12, %xmm9
	vpmaxub	%xmm6, %xmm12, %xmm6
	vpminub	%xmm4, %xmm5, %xmm1
	vpmaxub	%xmm4, %xmm5, %xmm0
	vmovdqa	%xmm0, 304(%rsp)
	vmovdqa	336(%rsp), %xmm0
	vmovdqa	96(%rsp), %xmm4
	vpminub	%xmm4, %xmm0, %xmm5
	vpmaxub	%xmm4, %xmm0, %xmm4
	vpminub	%xmm4, %xmm3, %xmm0
	vmovdqa	%xmm0, 336(%rsp)
	vmovdqa	272(%rsp), %xmm3
	vmovdqa	160(%rsp), %xmm4
	vpminub	%xmm4, %xmm3, %xmm0
	vmovdqa	%xmm0, 208(%rsp)
	vpmaxub	%xmm4, %xmm3, %xmm0
	vpminub	%xmm13, %xmm10, %xmm3
	vpmaxub	%xmm13, %xmm10, %xmm13
	vpminub	%xmm2, %xmm15, %xmm11
	vpmaxub	%xmm2, %xmm15, %xmm8
	vmovdqa	176(%rsp), %xmm2
	vmovdqa	112(%rsp), %xmm10
	vpminub	%xmm2, %xmm10, %xmm4
	vmovdqa	%xmm4, 272(%rsp)
	vpmaxub	%xmm2, %xmm10, %xmm4
	vpminub	384(%rsp), %xmm4, %xmm4
	vmovdqa	816(%rsp), %xmm2
	vpminub	%xmm2, %xmm7, %xmm10
	vpmaxub	416(%rsp), %xmm10, %xmm10
	vpmaxub	%xmm2, %xmm7, %xmm7
	vpminub	%xmm1, %xmm14, %xmm15
	vpmaxub	%xmm1, %xmm14, %xmm1
	vpminub	%xmm6, %xmm5, %xmm14
	vpmaxub	%xmm6, %xmm5, %xmm5
	vpminub	%xmm0, %xmm11, %xmm6
	vpmaxub	%xmm0, %xmm11, %xmm11
	vmovdqa	368(%rsp), %xmm2
	vpminub	%xmm2, %xmm13, %xmm0
	vpmaxub	%xmm2, %xmm13, %xmm13
	vmovdqa	320(%rsp), %xmm12
	vpminub	%xmm7, %xmm12, %xmm2
	vpmaxub	%xmm7, %xmm12, %xmm7
	vpminub	%xmm15, %xmm9, %xmm12
	vpmaxub	%xmm2, %xmm12, %xmm12
	vpmaxub	%xmm15, %xmm9, %xmm9
	vpminub	%xmm1, %xmm14, %xmm15
	vpmaxub	%xmm1, %xmm14, %xmm1
	vmovdqa	304(%rsp), %xmm2
	vpminub	%xmm2, %xmm5, %xmm14
	vpmaxub	%xmm2, %xmm5, %xmm2
	vmovdqa	%xmm2, 176(%rsp)
	vpminub	%xmm6, %xmm3, %xmm5
	vpmaxub	%xmm6, %xmm3, %xmm3
	vpminub	%xmm0, %xmm11, %xmm6
	vpmaxub	%xmm0, %xmm11, %xmm2
	vpminub	%xmm8, %xmm13, %xmm11
	vpmaxub	%xmm8, %xmm13, %xmm8
	vmovdqa	288(%rsp), %xmm0
	vpminub	%xmm4, %xmm0, %xmm13
	vpminub	%xmm13, %xmm11, %xmm11
	vpmaxub	%xmm4, %xmm0, %xmm4
	vpminub	%xmm4, %xmm8, %xmm4
	vpminub	%xmm1, %xmm10, %xmm8
	vpmaxub	352(%rsp), %xmm8, %xmm8
	vpmaxub	%xmm1, %xmm10, %xmm10
	vpminub	%xmm7, %xmm9, %xmm1
	vpmaxub	%xmm1, %xmm8, %xmm1
	vpmaxub	%xmm7, %xmm9, %xmm7
	vmovdqa	336(%rsp), %xmm0
	vpminub	%xmm0, %xmm15, %xmm8
	vpmaxub	%xmm0, %xmm15, %xmm9
	vmovdqa	272(%rsp), %xmm0
	vpminub	%xmm0, %xmm2, %xmm13
	vpmaxub	%xmm0, %xmm2, %xmm0
	vpminub	%xmm0, %xmm4, %xmm0
	vpminub	%xmm12, %xmm8, %xmm4
	vpmaxub	%xmm12, %xmm8, %xmm8
	vpminub	%xmm7, %xmm10, %xmm12
	vpmaxub	%xmm7, %xmm10, %xmm7
	vpminub	%xmm14, %xmm9, %xmm10
	vpmaxub	%xmm14, %xmm9, %xmm9
	vpminub	%xmm3, %xmm13, %xmm14
	vpmaxub	%xmm3, %xmm13, %xmm3
	vpminub	%xmm6, %xmm11, %xmm13
	vpmaxub	%xmm6, %xmm11, %xmm6
	vpminub	%xmm12, %xmm8, %xmm11
	vpmaxub	%xmm5, %xmm11, %xmm5
	vpmaxub	%xmm12, %xmm8, %xmm8
	vpmaxub	%xmm14, %xmm8, %xmm8
	vpminub	%xmm7, %xmm10, %xmm11
	vpmaxub	%xmm7, %xmm10, %xmm7
	vmovdqa	176(%rsp), %xmm2
	vpminub	%xmm2, %xmm9, %xmm10
	vpmaxub	%xmm2, %xmm9, %xmm2
	vpminub	%xmm3, %xmm13, %xmm9
	vpminub	%xmm9, %xmm11, %xmm9
	vpminub	%xmm1, %xmm4, %xmm11
	vpmaxub	%xmm9, %xmm11, %xmm9
	vpmaxub	%xmm3, %xmm13, %xmm3
	vpminub	%xmm3, %xmm7, %xmm3
	vpminub	%xmm0, %xmm6, %xmm7
	vpminub	%xmm7, %xmm10, %xmm7
	vpminub	%xmm5, %xmm7, %xmm5
	vpmaxub	%xmm5, %xmm9, %xmm5
	vpmaxub	%xmm0, %xmm6, %xmm0
	vpminub	%xmm0, %xmm2, %xmm0
	vpminub	%xmm0, %xmm8, %xmm0
	vpmaxub	208(%rsp), %xmm4, %xmm2
	vpmaxub	%xmm1, %xmm2, %xmm1
	vpmaxub	%xmm1, %xmm3, %xmm1
	vpminub	%xmm1, %xmm0, %xmm0
	vpmaxub	%xmm0, %xmm5, %xmm0
	vmovdqu	%xmm0, (%rcx,%rax)
	addq	$16, %rax
	decq	%r14
	jne	.LBB0_24
.LBB0_303:
	addq	$1624, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.LBB0_25:
	xorl	%edx, %edx
	movq	1768(%rsp), %rax
	subq	$15, %rax
	cmovbq	%rdx, %rax
	movq	%rax, 288(%rsp)
	movq	1784(%rsp), %rax
	subq	$15, %rax
	cmovbq	%rdx, %rax
	movq	%rax, 368(%rsp)
	movq	1800(%rsp), %rax
	subq	$15, %rax
	cmovbq	%rdx, %rax
	movq	%rax, 352(%rsp)
	movq	%r10, %rax
	subq	$15, %rax
	cmovbq	%rdx, %rax
	movq	%rax, 336(%rsp)
	movq	%r9, %rax
	subq	$15, %rax
	cmovbq	%rdx, %rax
	movq	%rax, 272(%rsp)
	movq	%rsi, %rax
	subq	$15, %rax
	cmovbq	%rdx, %rax
	movq	%rax, 320(%rsp)
	movq	%r8, %rax
	subq	$15, %rax
	cmovbq	%rdx, %rax
	movq	%rax, 304(%rsp)
	movq	1752(%rsp), %rax
	xorl	%edx, %edx
	subq	$15, %rax
	movl	$0, %r8d
	movq	%r8, 816(%rsp)
	cmovbq	%rdx, %rax
	movq	%rax, 984(%rsp)
.LBB0_26:
	movq	816(%rsp), %rdx
	shlq	$4, %rdx
	movq	%rdx, 176(%rsp)
	cmpq	288(%rsp), %rdx
	jae	.LBB0_28
	movq	176(%rsp), %rax
	vmovdqu	(%r11,%rax), %xmm0
.LBB0_29:
	movq	176(%rsp), %rax
	orq	$1, %rax
	cmpq	288(%rsp), %rax
	movq	%rax, 256(%rsp)
	jae	.LBB0_31
	vmovdqu	(%r11,%rax), %xmm1
.LBB0_32:
	movq	176(%rsp), %rdx
	cmpq	288(%rsp), %rdx
	jae	.LBB0_34
	movq	176(%rsp), %rdx
	vmovdqu	(%r11,%rdx), %xmm2
.LBB0_35:
	cmpq	288(%rsp), %rax
	jae	.LBB0_37
	vmovdqu	(%r11,%rax), %xmm3
.LBB0_38:
	movq	176(%rsp), %rdx
	orq	$2, %rdx
	cmpq	288(%rsp), %rdx
	movq	%rdx, 160(%rsp)
	jae	.LBB0_40
	vmovdqu	(%r11,%rdx), %xmm4
.LBB0_41:
	movq	176(%rsp), %rax
	orq	$3, %rax
	cmpq	288(%rsp), %rax
	movq	%rax, 112(%rsp)
	jae	.LBB0_43
	vmovdqu	(%r11,%rax), %xmm5
	vmovdqa	%xmm5, 384(%rsp)
.LBB0_44:
	cmpq	288(%rsp), %rdx
	jae	.LBB0_46
	vmovdqu	(%r11,%rdx), %xmm6
	vmovdqa	%xmm6, 416(%rsp)
.LBB0_47:
	cmpq	288(%rsp), %rax
	jae	.LBB0_49
	vmovdqu	(%r11,%rax), %xmm7
	vmovdqa	%xmm7, 400(%rsp)
.LBB0_50:
	movq	176(%rsp), %rax
	orq	$4, %rax
	cmpq	288(%rsp), %rax
	movq	%rax, 96(%rsp)
	jae	.LBB0_52
	vmovups	(%r11,%rax), %xmm8
	vmovaps	%xmm8, 448(%rsp)
.LBB0_53:
	movq	176(%rsp), %rax
	orq	$5, %rax
	movq	%rax, 208(%rsp)
	cmpq	288(%rsp), %rax
	jae	.LBB0_55
	movq	208(%rsp), %rax
	vmovups	(%r11,%rax), %xmm9
	vmovaps	%xmm9, 592(%rsp)
.LBB0_56:
	movq	96(%rsp), %r8
	cmpq	288(%rsp), %r8
	jae	.LBB0_58
	vmovups	(%r11,%r8), %xmm9
	vmovaps	%xmm9, 464(%rsp)
.LBB0_59:
	movq	208(%rsp), %rax
	cmpq	288(%rsp), %rax
	jae	.LBB0_61
	movq	208(%rsp), %rax
	vmovups	(%r11,%rax), %xmm9
	vmovaps	%xmm9, 576(%rsp)
.LBB0_62:
	movq	176(%rsp), %rax
	orq	$6, %rax
	cmpq	288(%rsp), %rax
	movq	%rax, 432(%rsp)
	jae	.LBB0_64
	vmovdqu	(%r11,%rax), %xmm9
.LBB0_65:
	movq	176(%rsp), %rax
	cmpq	368(%rsp), %rax
	movq	112(%rsp), %rax
	jae	.LBB0_67
	movq	176(%rsp), %rdx
	vmovups	(%rdi,%rdx), %xmm12
	vmovaps	%xmm12, 752(%rsp)
.LBB0_68:
	movq	256(%rsp), %rdx
	cmpq	368(%rsp), %rdx
	jae	.LBB0_70
	vmovups	(%rdi,%rdx), %xmm14
	vmovaps	%xmm14, 736(%rsp)
.LBB0_71:
	movq	176(%rsp), %rdx
	cmpq	368(%rsp), %rdx
	jae	.LBB0_73
	movq	176(%rsp), %rdx
	vmovups	(%rdi,%rdx), %xmm15
	vmovaps	%xmm15, 720(%rsp)
.LBB0_74:
	movq	256(%rsp), %rdx
	cmpq	368(%rsp), %rdx
	jae	.LBB0_76
	vmovups	(%rdi,%rdx), %xmm15
	vmovaps	%xmm15, 544(%rsp)
.LBB0_77:
	movq	160(%rsp), %rdx
	cmpq	368(%rsp), %rdx
	jae	.LBB0_79
	vmovups	(%rdi,%rdx), %xmm12
	vmovaps	%xmm12, 528(%rsp)
.LBB0_80:
	cmpq	368(%rsp), %rax
	jae	.LBB0_82
	vmovups	(%rdi,%rax), %xmm14
	vmovaps	%xmm14, 512(%rsp)
.LBB0_83:
	cmpq	368(%rsp), %rdx
	jae	.LBB0_85
	vmovups	(%rdi,%rdx), %xmm12
	vmovaps	%xmm12, 496(%rsp)
.LBB0_86:
	cmpq	368(%rsp), %rax
	jae	.LBB0_88
	vmovups	(%rdi,%rax), %xmm12
	vmovaps	%xmm12, 704(%rsp)
.LBB0_89:
	cmpq	368(%rsp), %r8
	jae	.LBB0_91
	vmovups	(%rdi,%r8), %xmm12
	vmovaps	%xmm12, 688(%rsp)
.LBB0_92:
	movq	208(%rsp), %rax
	cmpq	368(%rsp), %rax
	jae	.LBB0_94
	movq	208(%rsp), %rax
	vmovups	(%rdi,%rax), %xmm15
	vmovaps	%xmm15, 656(%rsp)
.LBB0_95:
	cmpq	368(%rsp), %r8
	jae	.LBB0_97
	vmovups	(%rdi,%r8), %xmm15
	vmovaps	%xmm15, 672(%rsp)
.LBB0_98:
	movq	208(%rsp), %rax
	cmpq	368(%rsp), %rax
	jae	.LBB0_100
	movq	208(%rsp), %rax
	vmovups	(%rdi,%rax), %xmm15
	vmovaps	%xmm15, 800(%rsp)
.LBB0_101:
	movq	432(%rsp), %rdx
	cmpq	368(%rsp), %rdx
	movq	112(%rsp), %rax
	jae	.LBB0_103
	vmovups	(%rdi,%rdx), %xmm15
	vmovaps	%xmm15, 480(%rsp)
.LBB0_104:
	movq	176(%rsp), %rdx
	cmpq	352(%rsp), %rdx
	movq	96(%rsp), %r8
	jae	.LBB0_106
	movq	176(%rsp), %rdx
	vmovups	(%rbp,%rdx), %xmm10
	vmovaps	%xmm10, 640(%rsp)
.LBB0_107:
	movq	256(%rsp), %rdx
	cmpq	352(%rsp), %rdx
	jae	.LBB0_109
	vmovups	(%rbp,%rdx), %xmm13
	vmovaps	%xmm13, 624(%rsp)
.LBB0_110:
	movq	176(%rsp), %rdx
	cmpq	352(%rsp), %rdx
	jae	.LBB0_112
	movq	176(%rsp), %rdx
	vmovups	(%rbp,%rdx), %xmm10
	vmovaps	%xmm10, 608(%rsp)
.LBB0_113:
	movq	256(%rsp), %rdx
	cmpq	352(%rsp), %rdx
	jae	.LBB0_115
	vmovups	(%rbp,%rdx), %xmm14
	vmovaps	%xmm14, 784(%rsp)
.LBB0_116:
	movq	160(%rsp), %rdx
	cmpq	352(%rsp), %rdx
	jae	.LBB0_118
	vmovups	(%rbp,%rdx), %xmm10
	vmovaps	%xmm10, 768(%rsp)
.LBB0_119:
	cmpq	352(%rsp), %rax
	jae	.LBB0_121
	vmovups	(%rbp,%rax), %xmm12
	vmovaps	%xmm12, 928(%rsp)
.LBB0_122:
	cmpq	352(%rsp), %rdx
	jae	.LBB0_124
	vmovups	(%rbp,%rdx), %xmm10
	vmovaps	%xmm10, 912(%rsp)
.LBB0_125:
	cmpq	352(%rsp), %rax
	jae	.LBB0_127
	vmovups	(%rbp,%rax), %xmm11
	vmovaps	%xmm11, 960(%rsp)
.LBB0_128:
	cmpq	352(%rsp), %r8
	jae	.LBB0_130
	vmovups	(%rbp,%r8), %xmm10
	vmovaps	%xmm10, 896(%rsp)
.LBB0_131:
	movq	208(%rsp), %rax
	cmpq	352(%rsp), %rax
	jae	.LBB0_133
	movq	208(%rsp), %rax
	vmovups	(%rbp,%rax), %xmm10
	vmovaps	%xmm10, 880(%rsp)
.LBB0_134:
	cmpq	352(%rsp), %r8
	jae	.LBB0_136
	vmovups	(%rbp,%r8), %xmm8
	vmovaps	%xmm8, 864(%rsp)
.LBB0_137:
	movq	208(%rsp), %rax
	cmpq	352(%rsp), %rax
	jae	.LBB0_139
	movq	208(%rsp), %rax
	vmovups	(%rbp,%rax), %xmm15
	vmovaps	%xmm15, 832(%rsp)
.LBB0_140:
	movq	432(%rsp), %rdx
	cmpq	352(%rsp), %rdx
	movq	112(%rsp), %rax
	jae	.LBB0_142
	vmovups	(%rbp,%rdx), %xmm15
	vmovaps	%xmm15, 560(%rsp)
.LBB0_143:
	movq	176(%rsp), %rdx
	cmpq	336(%rsp), %rdx
	movq	96(%rsp), %r8
	jae	.LBB0_145
	movq	176(%rsp), %rdx
	vmovdqu	(%r13,%rdx), %xmm7
	vmovdqa	%xmm7, 848(%rsp)
.LBB0_146:
	movq	256(%rsp), %rdx
	cmpq	336(%rsp), %rdx
	jae	.LBB0_148
	vmovups	(%r13,%rdx), %xmm13
	vmovaps	%xmm13, 944(%rsp)
.LBB0_149:
	movq	176(%rsp), %rdx
	cmpq	336(%rsp), %rdx
	jae	.LBB0_151
	movq	176(%rsp), %rdx
	vmovdqu	(%r13,%rdx), %xmm6
	vmovdqa	%xmm6, 1600(%rsp)
.LBB0_152:
	movq	256(%rsp), %rdx
	cmpq	336(%rsp), %rdx
	jae	.LBB0_154
	vmovups	(%r13,%rdx), %xmm14
	vmovaps	%xmm14, 1584(%rsp)
.LBB0_155:
	movq	160(%rsp), %rdx
	cmpq	336(%rsp), %rdx
	jae	.LBB0_157
	vmovdqu	(%r13,%rdx), %xmm5
	vmovdqa	%xmm5, 1568(%rsp)
.LBB0_158:
	cmpq	336(%rsp), %rax
	jae	.LBB0_160
	vmovups	(%r13,%rax), %xmm12
	vmovaps	%xmm12, 1552(%rsp)
.LBB0_161:
	cmpq	336(%rsp), %rdx
	jae	.LBB0_163
	vmovdqu	(%r13,%rdx), %xmm5
	vmovdqa	%xmm5, 1536(%rsp)
.LBB0_164:
	cmpq	336(%rsp), %rax
	jae	.LBB0_166
	vmovups	(%r13,%rax), %xmm11
	vmovaps	%xmm11, 1520(%rsp)
.LBB0_167:
	cmpq	336(%rsp), %r8
	jae	.LBB0_169
	vmovdqu	(%r13,%r8), %xmm5
	vmovdqa	%xmm5, 1504(%rsp)
.LBB0_170:
	movq	208(%rsp), %rax
	cmpq	336(%rsp), %rax
	jae	.LBB0_172
	movq	208(%rsp), %rax
	vmovups	(%r13,%rax), %xmm8
	vmovaps	%xmm8, 1488(%rsp)
.LBB0_173:
	cmpq	336(%rsp), %r8
	jae	.LBB0_175
	vmovdqu	(%r13,%r8), %xmm5
	vmovdqa	%xmm5, 1472(%rsp)
.LBB0_176:
	movq	208(%rsp), %rax
	cmpq	336(%rsp), %rax
	jae	.LBB0_178
	movq	208(%rsp), %rax
	vmovups	(%r13,%rax), %xmm10
	vmovaps	%xmm10, 1440(%rsp)
.LBB0_179:
	movq	432(%rsp), %rdx
	cmpq	336(%rsp), %rdx
	movq	112(%rsp), %rax
	jae	.LBB0_181
	vmovups	(%r13,%rdx), %xmm10
	vmovaps	%xmm10, 1424(%rsp)
.LBB0_182:
	movq	176(%rsp), %rdx
	cmpq	272(%rsp), %rdx
	movq	96(%rsp), %r8
	jae	.LBB0_184
	movq	176(%rsp), %rdx
	vmovups	(%r12,%rdx), %xmm10
	vmovaps	%xmm10, 1456(%rsp)
.LBB0_185:
	movq	256(%rsp), %rdx
	cmpq	272(%rsp), %rdx
	jae	.LBB0_187
	vmovdqu	(%r12,%rdx), %xmm10
.LBB0_188:
	movq	176(%rsp), %rdx
	cmpq	272(%rsp), %rdx
	jae	.LBB0_190
	movq	176(%rsp), %rdx
	vmovdqu	(%r12,%rdx), %xmm7
	vmovdqa	%xmm7, 1408(%rsp)
.LBB0_191:
	movq	256(%rsp), %rdx
	cmpq	272(%rsp), %rdx
	jae	.LBB0_193
	vmovdqu	(%r12,%rdx), %xmm7
.LBB0_194:
	movq	160(%rsp), %rdx
	cmpq	272(%rsp), %rdx
	jae	.LBB0_196
	vmovups	(%r12,%rdx), %xmm15
	vmovaps	%xmm15, 1392(%rsp)
.LBB0_197:
	cmpq	272(%rsp), %rax
	jae	.LBB0_199
	vmovdqu	(%r12,%rax), %xmm15
.LBB0_200:
	cmpq	272(%rsp), %rdx
	jae	.LBB0_202
	vmovdqu	(%r12,%rdx), %xmm6
	vmovdqa	%xmm6, 1376(%rsp)
.LBB0_203:
	cmpq	272(%rsp), %rax
	jae	.LBB0_205
	vmovdqu	(%r12,%rax), %xmm6
.LBB0_206:
	cmpq	272(%rsp), %r8
	jae	.LBB0_208
	vmovups	(%r12,%r8), %xmm13
	vmovaps	%xmm13, 1360(%rsp)
.LBB0_209:
	movq	208(%rsp), %rax
	cmpq	272(%rsp), %rax
	jae	.LBB0_211
	movq	208(%rsp), %rax
	vmovdqu	(%r12,%rax), %xmm13
.LBB0_212:
	cmpq	272(%rsp), %r8
	jae	.LBB0_214
	vmovdqu	(%r12,%r8), %xmm5
	vmovdqa	%xmm5, 1328(%rsp)
.LBB0_215:
	movq	208(%rsp), %rax
	cmpq	272(%rsp), %rax
	jae	.LBB0_217
	movq	208(%rsp), %rax
	vmovdqu	(%r12,%rax), %xmm5
	vmovdqa	%xmm5, 1296(%rsp)
.LBB0_218:
	movq	432(%rsp), %rdx
	cmpq	272(%rsp), %rdx
	movq	112(%rsp), %rax
	jae	.LBB0_220
	vmovdqu	(%r12,%rdx), %xmm5
	vmovdqa	%xmm5, 1264(%rsp)
.LBB0_221:
	movq	176(%rsp), %rdx
	cmpq	320(%rsp), %rdx
	movq	96(%rsp), %r8
	jae	.LBB0_223
	movq	176(%rsp), %rdx
	vmovdqu	(%r15,%rdx), %xmm5
	vmovdqa	%xmm5, 1344(%rsp)
.LBB0_224:
	movq	256(%rsp), %rdx
	cmpq	320(%rsp), %rdx
	jae	.LBB0_226
	vmovdqu	(%r15,%rdx), %xmm5
	vmovdqa	%xmm5, 1312(%rsp)
.LBB0_227:
	movq	176(%rsp), %rdx
	cmpq	320(%rsp), %rdx
	jae	.LBB0_229
	movq	176(%rsp), %rdx
	vmovdqu	(%r15,%rdx), %xmm5
	vmovdqa	%xmm5, 1280(%rsp)
.LBB0_230:
	movq	256(%rsp), %rdx
	cmpq	320(%rsp), %rdx
	jae	.LBB0_232
	vmovdqu	(%r15,%rdx), %xmm5
	vmovdqa	%xmm5, 1248(%rsp)
.LBB0_233:
	movq	160(%rsp), %rdx
	cmpq	320(%rsp), %rdx
	jae	.LBB0_235
	vmovdqu	(%r15,%rdx), %xmm5
	vmovdqa	%xmm5, 1232(%rsp)
.LBB0_236:
	cmpq	320(%rsp), %rax
	jae	.LBB0_238
	vmovdqu	(%r15,%rax), %xmm5
	vmovdqa	%xmm5, 1216(%rsp)
.LBB0_239:
	cmpq	320(%rsp), %rdx
	jae	.LBB0_241
	vmovdqu	(%r15,%rdx), %xmm5
	vmovdqa	%xmm5, 1200(%rsp)
.LBB0_242:
	cmpq	320(%rsp), %rax
	jae	.LBB0_244
	vmovdqu	(%r15,%rax), %xmm5
	vmovdqa	%xmm5, 1184(%rsp)
.LBB0_245:
	cmpq	320(%rsp), %r8
	jae	.LBB0_247
	vmovdqu	(%r15,%r8), %xmm5
	vmovdqa	%xmm5, 1168(%rsp)
.LBB0_248:
	movq	208(%rsp), %rax
	cmpq	320(%rsp), %rax
	jae	.LBB0_250
	movq	208(%rsp), %rax
	vmovdqu	(%r15,%rax), %xmm5
	vmovdqa	%xmm5, 1152(%rsp)
.LBB0_251:
	cmpq	320(%rsp), %r8
	jae	.LBB0_253
	vmovdqu	(%r15,%r8), %xmm5
	vmovdqa	%xmm5, 1120(%rsp)
.LBB0_254:
	movq	208(%rsp), %rax
	cmpq	320(%rsp), %rax
	jae	.LBB0_256
	movq	208(%rsp), %rax
	vmovdqu	(%r15,%rax), %xmm5
	vmovdqa	%xmm5, 1088(%rsp)
.LBB0_257:
	movq	432(%rsp), %rdx
	cmpq	320(%rsp), %rdx
	movq	112(%rsp), %rax
	jae	.LBB0_259
	vmovdqu	(%r15,%rdx), %xmm5
	vmovdqa	%xmm5, 1056(%rsp)
.LBB0_260:
	movq	176(%rsp), %rdx
	cmpq	304(%rsp), %rdx
	movq	96(%rsp), %r8
	jae	.LBB0_262
	movq	176(%rsp), %rdx
	vmovdqu	(%rbx,%rdx), %xmm5
	vmovdqa	%xmm5, 1136(%rsp)
.LBB0_263:
	movq	256(%rsp), %rdx
	cmpq	304(%rsp), %rdx
	jae	.LBB0_265
	vmovdqu	(%rbx,%rdx), %xmm5
	vmovdqa	%xmm5, 1104(%rsp)
.LBB0_266:
	movq	176(%rsp), %rdx
	cmpq	304(%rsp), %rdx
	jae	.LBB0_268
	movq	176(%rsp), %rdx
	vmovdqu	(%rbx,%rdx), %xmm5
	vmovdqa	%xmm5, 1072(%rsp)
.LBB0_269:
	movq	256(%rsp), %rdx
	cmpq	304(%rsp), %rdx
	jae	.LBB0_271
	vmovdqu	(%rbx,%rdx), %xmm5
	vmovdqa	%xmm5, 1040(%rsp)
.LBB0_272:
	movq	160(%rsp), %rdx
	cmpq	304(%rsp), %rdx
	jae	.LBB0_274
	vmovdqu	(%rbx,%rdx), %xmm5
	vmovdqa	%xmm5, 1024(%rsp)
.LBB0_275:
	cmpq	304(%rsp), %rax
	jae	.LBB0_277
	vmovdqu	(%rbx,%rax), %xmm5
	vmovdqa	%xmm5, 1008(%rsp)
.LBB0_278:
	cmpq	304(%rsp), %rdx
	jae	.LBB0_280
	vmovdqu	(%rbx,%rdx), %xmm5
	vmovdqa	%xmm5, 992(%rsp)
.LBB0_281:
	vpminub	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, 112(%rsp)
	vpmaxub	%xmm3, %xmm2, %xmm5
	vpminub	384(%rsp), %xmm4, %xmm0
	vmovdqa	%xmm0, 384(%rsp)
	vmovdqa	416(%rsp), %xmm0
	vpmaxub	400(%rsp), %xmm0, %xmm2
	vmovdqa	448(%rsp), %xmm0
	vpminub	592(%rsp), %xmm0, %xmm0
	vmovdqa	%xmm0, 400(%rsp)
	vmovdqa	752(%rsp), %xmm0
	vpminub	736(%rsp), %xmm0, %xmm0
	vmovdqa	%xmm0, 256(%rsp)
	vmovdqa	720(%rsp), %xmm0
	vpmaxub	544(%rsp), %xmm0, %xmm4
	vmovdqa	528(%rsp), %xmm0
	vpminub	512(%rsp), %xmm0, %xmm0
	vmovdqa	%xmm0, 160(%rsp)
	vmovdqa	496(%rsp), %xmm0
	vpmaxub	704(%rsp), %xmm0, %xmm3
	vmovdqa	688(%rsp), %xmm0
	vpminub	656(%rsp), %xmm0, %xmm0
	vmovdqa	%xmm0, 416(%rsp)
	cmpq	304(%rsp), %rax
	vmovdqa	%xmm3, 448(%rsp)
	vmovdqa	%xmm2, (%rsp)
	jae	.LBB0_283
	vmovdqu	(%rbx,%rax), %xmm0
.LBB0_284:
	vmovdqa	%xmm0, 592(%rsp)
	vmovdqa	480(%rsp), %xmm0
	vmovdqa	464(%rsp), %xmm1
	vpmaxub	576(%rsp), %xmm1, %xmm1
	vmovdqa	%xmm1, 752(%rsp)
	vmovdqa	384(%rsp), %xmm1
	vpmaxub	112(%rsp), %xmm1, %xmm1
	vmovdqa	%xmm1, 496(%rsp)
	vmovdqa	800(%rsp), %xmm1
	vpmaxub	672(%rsp), %xmm1, %xmm1
	vmovdqa	%xmm1, 464(%rsp)
	vpminub	%xmm2, %xmm5, %xmm1
	vmovdqa	%xmm1, 704(%rsp)
	vmovdqa	640(%rsp), %xmm1
	vpminub	624(%rsp), %xmm1, %xmm8
	vpmaxub	400(%rsp), %xmm9, %xmm1
	vmovdqa	%xmm1, 688(%rsp)
	vmovdqa	608(%rsp), %xmm1
	vpmaxub	784(%rsp), %xmm1, %xmm2
	vmovdqa	160(%rsp), %xmm1
	vpmaxub	256(%rsp), %xmm1, %xmm1
	vmovdqa	%xmm1, 640(%rsp)
	vmovdqa	768(%rsp), %xmm1
	vpminub	928(%rsp), %xmm1, %xmm12
	vpminub	%xmm3, %xmm4, %xmm1
	vmovdqa	%xmm1, 624(%rsp)
	vmovdqa	912(%rsp), %xmm1
	vpmaxub	960(%rsp), %xmm1, %xmm3
	vpmaxub	416(%rsp), %xmm0, %xmm1
	vmovdqa	%xmm1, 608(%rsp)
	vmovdqa	896(%rsp), %xmm1
	vpminub	880(%rsp), %xmm1, %xmm11
	vmovdqa	864(%rsp), %xmm1
	vpmaxub	832(%rsp), %xmm1, %xmm1
	vmovdqa	%xmm1, 656(%rsp)
	vmovdqa	%xmm12, 672(%rsp)
	vpmaxub	%xmm12, %xmm8, %xmm1
	vmovdqa	%xmm1, 784(%rsp)
	vmovdqa	%xmm11, %xmm12
	vmovdqa	%xmm2, 736(%rsp)
	vmovdqa	%xmm3, 720(%rsp)
	vpminub	%xmm3, %xmm2, %xmm1
	vmovdqa	%xmm1, 768(%rsp)
	vmovdqa	560(%rsp), %xmm1
	vpmaxub	%xmm1, %xmm11, %xmm11
	cmpq	304(%rsp), %r8
	jae	.LBB0_286
	vmovdqu	(%rbx,%r8), %xmm2
	vmovdqa	%xmm2, 576(%rsp)
.LBB0_287:
	vmovdqa	384(%rsp), %xmm2
	vpminub	112(%rsp), %xmm2, %xmm2
	vmovdqa	%xmm2, 544(%rsp)
	vpminub	400(%rsp), %xmm9, %xmm2
	vmovdqa	%xmm2, 528(%rsp)
	vmovdqa	496(%rsp), %xmm3
	vmovdqa	704(%rsp), %xmm9
	vpminub	%xmm3, %xmm9, %xmm2
	vmovdqa	%xmm2, 512(%rsp)
	vpmaxub	%xmm3, %xmm9, %xmm9
	vmovdqa	752(%rsp), %xmm3
	vmovdqa	688(%rsp), %xmm14
	vpminub	%xmm3, %xmm14, %xmm2
	vmovdqa	%xmm2, 704(%rsp)
	vpmaxub	%xmm3, %xmm14, %xmm2
	vmovdqa	%xmm2, 112(%rsp)
	vmovdqa	160(%rsp), %xmm2
	vpminub	256(%rsp), %xmm2, %xmm2
	vmovdqa	%xmm2, 496(%rsp)
	vpminub	416(%rsp), %xmm0, %xmm0
	vmovdqa	%xmm0, 688(%rsp)
	vmovdqa	640(%rsp), %xmm2
	vmovdqa	624(%rsp), %xmm3
	vpminub	%xmm2, %xmm3, %xmm0
	vmovdqa	%xmm0, 800(%rsp)
	vpmaxub	%xmm2, %xmm3, %xmm0
	vmovdqa	%xmm0, 160(%rsp)
	vmovdqa	464(%rsp), %xmm2
	vmovdqa	608(%rsp), %xmm3
	vpminub	%xmm3, %xmm2, %xmm0
	vmovdqa	%xmm0, 624(%rsp)
	vpmaxub	%xmm3, %xmm2, %xmm0
	vmovdqa	%xmm0, 400(%rsp)
	vpminub	672(%rsp), %xmm8, %xmm0
	vmovdqa	%xmm0, 640(%rsp)
	vpminub	%xmm1, %xmm12, %xmm0
	vmovdqa	%xmm0, 608(%rsp)
	vmovdqa	784(%rsp), %xmm1
	vmovdqa	768(%rsp), %xmm2
	vpminub	%xmm1, %xmm2, %xmm0
	vmovdqa	%xmm0, 384(%rsp)
	vpmaxub	%xmm1, %xmm2, %xmm0
	vmovdqa	%xmm0, 416(%rsp)
	vmovdqa	656(%rsp), %xmm1
	vpminub	%xmm1, %xmm11, %xmm0
	vmovdqa	%xmm0, 560(%rsp)
	vpmaxub	%xmm1, %xmm11, %xmm0
	vmovdqa	%xmm0, 480(%rsp)
	vmovdqa	848(%rsp), %xmm0
	vpminub	944(%rsp), %xmm0, %xmm0
	vmovdqa	1600(%rsp), %xmm1
	vpmaxub	1584(%rsp), %xmm1, %xmm8
	vmovdqa	1568(%rsp), %xmm1
	vpminub	1552(%rsp), %xmm1, %xmm1
	vmovdqa	1536(%rsp), %xmm2
	vpmaxub	1520(%rsp), %xmm2, %xmm12
	vmovdqa	1504(%rsp), %xmm2
	vpminub	1488(%rsp), %xmm2, %xmm2
	vmovdqa	1472(%rsp), %xmm3
	vpmaxub	1440(%rsp), %xmm3, %xmm3
	vpminub	%xmm1, %xmm0, %xmm14
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovdqa	1424(%rsp), %xmm1
	vpminub	%xmm1, %xmm2, %xmm11
	vmovdqa	%xmm11, 768(%rsp)
	vpmaxub	%xmm1, %xmm2, %xmm1
	vmovdqa	%xmm12, 784(%rsp)
	vpminub	%xmm12, %xmm8, %xmm2
	vpminub	%xmm0, %xmm2, %xmm11
	vpmaxub	%xmm0, %xmm2, %xmm12
	vpminub	%xmm1, %xmm3, %xmm0
	vmovdqa	%xmm0, 256(%rsp)
	vpmaxub	%xmm1, %xmm3, %xmm0
	vmovdqa	%xmm0, 464(%rsp)
	movq	208(%rsp), %rax
	cmpq	304(%rsp), %rax
	jae	.LBB0_289
	movq	208(%rsp), %rax
	vmovdqu	(%rbx,%rax), %xmm0
.LBB0_290:
	vmovdqa	%xmm0, 752(%rsp)
	vmovdqa	(%rsp), %xmm0
	vmovdqa	448(%rsp), %xmm1
	vpmaxub	%xmm0, %xmm5, %xmm0
	vmovdqa	%xmm0, 448(%rsp)
	vmovdqa	528(%rsp), %xmm0
	vpmaxub	544(%rsp), %xmm0, %xmm0
	vmovdqa	%xmm0, 672(%rsp)
	vmovdqa	704(%rsp), %xmm0
	vpmaxub	512(%rsp), %xmm0, %xmm0
	vmovdqa	%xmm0, 704(%rsp)
	vpmaxub	%xmm1, %xmm4, %xmm0
	vmovdqa	%xmm0, 544(%rsp)
	vmovdqa	688(%rsp), %xmm0
	vpmaxub	496(%rsp), %xmm0, %xmm0
	vmovdqa	%xmm0, 656(%rsp)
	vmovdqa	624(%rsp), %xmm0
	vpmaxub	800(%rsp), %xmm0, %xmm0
	vmovdqa	%xmm0, 688(%rsp)
	vmovdqa	720(%rsp), %xmm0
	vpmaxub	736(%rsp), %xmm0, %xmm0
	vmovdqa	%xmm0, 528(%rsp)
	vmovdqa	608(%rsp), %xmm0
	vpmaxub	640(%rsp), %xmm0, %xmm0
	vmovdqa	%xmm0, 496(%rsp)
	vpmaxub	784(%rsp), %xmm8, %xmm0
	vmovdqa	%xmm0, (%rsp)
	vpmaxub	768(%rsp), %xmm14, %xmm0
	vmovdqa	%xmm0, 512(%rsp)
	vpminub	1456(%rsp), %xmm10, %xmm0
	vpmaxub	1408(%rsp), %xmm7, %xmm1
	vpminub	1392(%rsp), %xmm15, %xmm2
	vpmaxub	1376(%rsp), %xmm6, %xmm3
	vpminub	1360(%rsp), %xmm13, %xmm4
	vmovdqa	1296(%rsp), %xmm5
	vpmaxub	1328(%rsp), %xmm5, %xmm5
	vpminub	%xmm2, %xmm0, %xmm6
	vpmaxub	%xmm2, %xmm0, %xmm0
	vpminub	%xmm3, %xmm1, %xmm2
	vpmaxub	%xmm3, %xmm1, %xmm1
	vmovdqa	%xmm1, 624(%rsp)
	vmovdqa	1264(%rsp), %xmm1
	vpminub	%xmm1, %xmm4, %xmm7
	vpmaxub	%xmm1, %xmm4, %xmm1
	vpminub	%xmm0, %xmm2, %xmm8
	vpmaxub	%xmm0, %xmm2, %xmm0
	vpminub	%xmm1, %xmm5, %xmm15
	vpmaxub	%xmm1, %xmm5, %xmm1
	vpminub	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, 768(%rsp)
	vmovdqa	112(%rsp), %xmm0
	vpminub	%xmm0, %xmm9, %xmm1
	vmovdqa	%xmm1, 736(%rsp)
	vmovdqa	160(%rsp), %xmm1
	vmovdqa	400(%rsp), %xmm4
	vpminub	%xmm4, %xmm1, %xmm2
	vmovdqa	%xmm2, 720(%rsp)
	vmovdqa	384(%rsp), %xmm2
	vmovdqa	560(%rsp), %xmm5
	vpmaxub	%xmm5, %xmm2, %xmm3
	vmovdqa	%xmm3, 912(%rsp)
	vmovdqa	416(%rsp), %xmm3
	vmovdqa	480(%rsp), %xmm10
	vpminub	%xmm3, %xmm10, %xmm13
	vmovdqa	%xmm13, 960(%rsp)
	vpmaxub	256(%rsp), %xmm11, %xmm13
	vmovdqa	%xmm13, 640(%rsp)
	vmovdqa	464(%rsp), %xmm13
	vpminub	%xmm13, %xmm12, %xmm14
	vmovdqa	%xmm14, 800(%rsp)
	vpmaxub	%xmm7, %xmm6, %xmm14
	vmovdqa	%xmm14, 928(%rsp)
	vmovdqa	%xmm8, 608(%rsp)
	vmovdqa	%xmm15, 784(%rsp)
	vpmaxub	%xmm15, %xmm8, %xmm14
	cmpq	304(%rsp), %r8
	jae	.LBB0_292
	vmovdqu	(%rbx,%r8), %xmm8
	vmovdqa	%xmm8, 96(%rsp)
.LBB0_293:
	vpmaxub	%xmm0, %xmm9, %xmm9
	vmovdqa	736(%rsp), %xmm0
	vpmaxub	672(%rsp), %xmm0, %xmm0
	vmovdqa	%xmm0, 160(%rsp)
	vmovdqa	448(%rsp), %xmm8
	vmovdqa	704(%rsp), %xmm15
	vpminub	%xmm15, %xmm8, %xmm0
	vmovdqa	%xmm0, 736(%rsp)
	vpmaxub	%xmm15, %xmm8, %xmm0
	vmovdqa	%xmm0, 416(%rsp)
	vpmaxub	%xmm4, %xmm1, %xmm0
	vmovdqa	%xmm0, 112(%rsp)
	vmovdqa	720(%rsp), %xmm0
	vpmaxub	656(%rsp), %xmm0, %xmm0
	vmovdqa	%xmm0, 400(%rsp)
	vmovdqa	544(%rsp), %xmm1
	vmovdqa	688(%rsp), %xmm4
	vpminub	%xmm4, %xmm1, %xmm0
	vmovdqa	%xmm0, 720(%rsp)
	vpmaxub	%xmm4, %xmm1, %xmm0
	vmovdqa	%xmm0, 560(%rsp)
	vpminub	%xmm5, %xmm2, %xmm0
	vmovdqa	%xmm0, 448(%rsp)
	vpmaxub	%xmm3, %xmm10, %xmm0
	vmovdqa	%xmm0, 384(%rsp)
	vmovdqa	496(%rsp), %xmm1
	vmovdqa	960(%rsp), %xmm2
	vpminub	%xmm1, %xmm2, %xmm0
	vmovdqa	%xmm0, 688(%rsp)
	vpmaxub	%xmm1, %xmm2, %xmm0
	vmovdqa	%xmm0, 544(%rsp)
	vmovdqa	528(%rsp), %xmm0
	vmovdqa	912(%rsp), %xmm2
	vpminub	%xmm2, %xmm0, %xmm1
	vmovdqa	%xmm1, 672(%rsp)
	vpmaxub	%xmm2, %xmm0, %xmm0
	vmovdqa	%xmm0, 528(%rsp)
	vpminub	256(%rsp), %xmm11, %xmm0
	vmovdqa	%xmm0, 480(%rsp)
	vpmaxub	%xmm13, %xmm12, %xmm12
	vmovdqa	512(%rsp), %xmm1
	vmovdqa	800(%rsp), %xmm2
	vpminub	%xmm1, %xmm2, %xmm0
	vmovdqa	%xmm0, 656(%rsp)
	vpmaxub	%xmm1, %xmm2, %xmm0
	vmovdqa	%xmm0, 512(%rsp)
	vmovdqa	(%rsp), %xmm0
	vmovdqa	640(%rsp), %xmm2
	vpminub	%xmm2, %xmm0, %xmm1
	vmovdqa	%xmm1, 800(%rsp)
	vpmaxub	%xmm2, %xmm0, %xmm0
	vmovdqa	%xmm0, 640(%rsp)
	vmovdqa	784(%rsp), %xmm0
	vpminub	608(%rsp), %xmm0, %xmm0
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	768(%rsp), %xmm1
	vmovdqa	928(%rsp), %xmm2
	vpminub	%xmm2, %xmm1, %xmm0
	vmovdqa	%xmm0, 496(%rsp)
	vpmaxub	%xmm2, %xmm1, %xmm0
	vmovdqa	%xmm0, 464(%rsp)
	vpminub	624(%rsp), %xmm14, %xmm0
	vmovdqa	%xmm0, 704(%rsp)
	vmovdqa	1312(%rsp), %xmm0
	vpminub	1344(%rsp), %xmm0, %xmm0
	vmovdqa	1248(%rsp), %xmm1
	vpmaxub	1280(%rsp), %xmm1, %xmm1
	vmovdqa	1216(%rsp), %xmm2
	vpminub	1232(%rsp), %xmm2, %xmm2
	vmovdqa	1184(%rsp), %xmm3
	vpmaxub	1200(%rsp), %xmm3, %xmm3
	vmovdqa	1152(%rsp), %xmm4
	vpminub	1168(%rsp), %xmm4, %xmm4
	vmovdqa	1088(%rsp), %xmm5
	vpmaxub	1120(%rsp), %xmm5, %xmm5
	vpminub	%xmm2, %xmm0, %xmm8
	vpmaxub	%xmm2, %xmm0, %xmm0
	vpminub	%xmm3, %xmm1, %xmm2
	vpmaxub	%xmm3, %xmm1, %xmm1
	vmovdqa	1056(%rsp), %xmm3
	vpminub	%xmm3, %xmm4, %xmm10
	vpmaxub	%xmm3, %xmm4, %xmm3
	vpminub	%xmm0, %xmm2, %xmm4
	vpmaxub	%xmm0, %xmm2, %xmm0
	vpminub	%xmm3, %xmm5, %xmm2
	vpmaxub	%xmm3, %xmm5, %xmm3
	vpminub	%xmm3, %xmm0, %xmm0
	vmovdqa	%xmm8, %xmm3
	vpminub	%xmm2, %xmm4, %xmm5
	vmovdqa	%xmm5, 608(%rsp)
	vpmaxub	%xmm2, %xmm4, %xmm2
	vpminub	%xmm2, %xmm1, %xmm1
	vmovdqa	%xmm1, 784(%rsp)
	vmovdqa	%xmm10, 624(%rsp)
	vpmaxub	%xmm10, %xmm8, %xmm1
	vpminub	%xmm1, %xmm0, %xmm2
	vmovdqa	%xmm2, 768(%rsp)
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, 928(%rsp)
	movq	208(%rsp), %rax
	cmpq	304(%rsp), %rax
	jae	.LBB0_295
	movq	208(%rsp), %rax
	vmovdqu	(%rbx,%rax), %xmm0
.LBB0_296:
	vpmaxub	96(%rsp), %xmm0, %xmm4
	vmovdqa	736(%rsp), %xmm0
	vpmaxub	160(%rsp), %xmm0, %xmm5
	vmovdqa	416(%rsp), %xmm0
	vpminub	%xmm0, %xmm9, %xmm10
	vpmaxub	%xmm0, %xmm9, %xmm11
	vmovdqa	400(%rsp), %xmm0
	vmovdqa	720(%rsp), %xmm2
	vpminub	%xmm0, %xmm2, %xmm1
	vmovdqa	%xmm1, 736(%rsp)
	vpmaxub	%xmm0, %xmm2, %xmm9
	vmovdqa	112(%rsp), %xmm0
	vmovdqa	560(%rsp), %xmm1
	vpminub	%xmm0, %xmm1, %xmm13
	vpmaxub	%xmm0, %xmm1, %xmm0
	vmovdqa	%xmm0, 256(%rsp)
	vmovdqa	688(%rsp), %xmm0
	vpmaxub	448(%rsp), %xmm0, %xmm0
	vmovdqa	%xmm0, 448(%rsp)
	vmovdqa	544(%rsp), %xmm1
	vmovdqa	672(%rsp), %xmm2
	vpminub	%xmm1, %xmm2, %xmm0
	vmovdqa	%xmm0, 416(%rsp)
	vpmaxub	%xmm1, %xmm2, %xmm0
	vmovdqa	%xmm0, 160(%rsp)
	vmovdqa	384(%rsp), %xmm0
	vmovdqa	528(%rsp), %xmm1
	vpminub	%xmm0, %xmm1, %xmm2
	vmovdqa	%xmm2, 96(%rsp)
	vpmaxub	%xmm0, %xmm1, %xmm0
	vmovdqa	%xmm0, 208(%rsp)
	vmovdqa	480(%rsp), %xmm0
	vmovdqa	656(%rsp), %xmm1
	vpminub	%xmm1, %xmm0, %xmm2
	vmovdqa	%xmm2, 544(%rsp)
	vpmaxub	%xmm1, %xmm0, %xmm8
	vmovdqa	512(%rsp), %xmm1
	vmovdqa	800(%rsp), %xmm2
	vpminub	%xmm1, %xmm2, %xmm0
	vmovdqa	%xmm0, 400(%rsp)
	vpmaxub	%xmm1, %xmm2, %xmm0
	vmovdqa	%xmm0, 384(%rsp)
	vpminub	640(%rsp), %xmm12, %xmm0
	vmovdqa	%xmm0, 112(%rsp)
	vpminub	%xmm7, %xmm6, %xmm12
	vmovdqa	(%rsp), %xmm0
	vmovdqa	496(%rsp), %xmm1
	vpminub	%xmm1, %xmm0, %xmm2
	vmovdqa	%xmm2, 528(%rsp)
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, 720(%rsp)
	vmovdqa	464(%rsp), %xmm0
	vmovdqa	704(%rsp), %xmm1
	vpminub	%xmm0, %xmm1, %xmm2
	vmovdqa	%xmm2, (%rsp)
	vpmaxub	%xmm0, %xmm1, %xmm15
	vpminub	624(%rsp), %xmm3, %xmm0
	vmovdqa	%xmm0, 512(%rsp)
	vmovdqa	608(%rsp), %xmm1
	vmovdqa	768(%rsp), %xmm2
	vpminub	%xmm2, %xmm1, %xmm0
	vmovdqa	%xmm0, 464(%rsp)
	vpmaxub	%xmm2, %xmm1, %xmm0
	vmovdqa	%xmm0, 480(%rsp)
	vmovdqa	928(%rsp), %xmm0
	vpminub	784(%rsp), %xmm0, %xmm0
	vmovdqa	%xmm0, 560(%rsp)
	vmovdqa	1104(%rsp), %xmm0
	vpminub	1136(%rsp), %xmm0, %xmm0
	vmovdqa	1040(%rsp), %xmm1
	vpmaxub	1072(%rsp), %xmm1, %xmm1
	vmovdqa	1008(%rsp), %xmm2
	vpminub	1024(%rsp), %xmm2, %xmm2
	vmovdqa	592(%rsp), %xmm3
	vpmaxub	992(%rsp), %xmm3, %xmm3
	vpminub	%xmm3, %xmm1, %xmm3
	vmovdqa	752(%rsp), %xmm1
	vpminub	576(%rsp), %xmm1, %xmm6
	vpminub	%xmm2, %xmm0, %xmm7
	vpmaxub	%xmm2, %xmm0, %xmm14
	movq	432(%rsp), %rdx
	cmpq	304(%rsp), %rdx
	jae	.LBB0_298
	vmovdqu	(%rbx,%rdx), %xmm0
.LBB0_299:
	vpminub	%xmm0, %xmm6, %xmm1
	vpmaxub	%xmm0, %xmm6, %xmm0
	vpminub	%xmm3, %xmm14, %xmm2
	vpmaxub	%xmm3, %xmm14, %xmm3
	vmovdqa	%xmm4, %xmm6
	vpminub	%xmm0, %xmm4, %xmm4
	vpminub	%xmm4, %xmm2, %xmm2
	vpmaxub	%xmm0, %xmm6, %xmm0
	vpminub	%xmm0, %xmm3, %xmm0
	vpminub	%xmm1, %xmm7, %xmm3
	vpmaxub	%xmm1, %xmm7, %xmm1
	vpminub	%xmm1, %xmm0, %xmm0
	vpminub	%xmm0, %xmm2, %xmm1
	vpmaxub	%xmm0, %xmm2, %xmm2
	vmovdqa	%xmm12, %xmm0
	vpminub	%xmm5, %xmm12, %xmm12
	vpmaxub	%xmm5, %xmm0, %xmm14
	vmovdqa	736(%rsp), %xmm0
	vmovdqa	544(%rsp), %xmm4
	vpminub	%xmm0, %xmm4, %xmm5
	vpmaxub	%xmm0, %xmm4, %xmm4
	vmovdqa	448(%rsp), %xmm0
	vmovdqa	512(%rsp), %xmm6
	vpminub	%xmm6, %xmm0, %xmm7
	vpmaxub	%xmm6, %xmm0, %xmm0
	vmovdqa	%xmm0, 432(%rsp)
	vmovdqa	%xmm10, %xmm0
	vmovdqa	528(%rsp), %xmm6
	vpminub	%xmm6, %xmm10, %xmm10
	vpmaxub	%xmm0, %xmm6, %xmm0
	vmovdqa	%xmm0, 592(%rsp)
	vmovdqa	416(%rsp), %xmm0
	vpminub	%xmm0, %xmm8, %xmm6
	vmovdqa	%xmm6, 448(%rsp)
	vpmaxub	%xmm0, %xmm8, %xmm0
	vmovdqa	%xmm0, 576(%rsp)
	vpminub	%xmm3, %xmm9, %xmm6
	vpmaxub	%xmm3, %xmm9, %xmm3
	vmovdqa	720(%rsp), %xmm0
	vmovdqa	464(%rsp), %xmm8
	vpminub	%xmm0, %xmm8, %xmm9
	vmovdqa	%xmm9, 416(%rsp)
	vpmaxub	%xmm0, %xmm8, %xmm0
	vmovdqa	%xmm0, 736(%rsp)
	vmovdqa	160(%rsp), %xmm0
	vmovdqa	400(%rsp), %xmm8
	vpminub	%xmm0, %xmm8, %xmm9
	vpmaxub	%xmm0, %xmm8, %xmm0
	vmovdqa	%xmm0, 400(%rsp)
	vpminub	%xmm11, %xmm13, %xmm0
	vmovdqa	%xmm0, 160(%rsp)
	vpmaxub	%xmm11, %xmm13, %xmm0
	vmovdqa	%xmm0, 544(%rsp)
	vmovdqa	(%rsp), %xmm0
	vmovdqa	480(%rsp), %xmm8
	vpminub	%xmm0, %xmm8, %xmm13
	vpmaxub	%xmm0, %xmm8, %xmm0
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	384(%rsp), %xmm0
	vpminub	%xmm1, %xmm0, %xmm8
	vmovdqa	%xmm8, 752(%rsp)
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, 512(%rsp)
	vmovdqa	256(%rsp), %xmm0
	vmovdqa	96(%rsp), %xmm1
	vpminub	%xmm0, %xmm1, %xmm11
	vpmaxub	%xmm0, %xmm1, %xmm0
	vmovdqa	%xmm0, 720(%rsp)
	vmovdqa	560(%rsp), %xmm0
	vpminub	%xmm0, %xmm15, %xmm1
	vmovdqa	%xmm1, 496(%rsp)
	vpmaxub	%xmm0, %xmm15, %xmm0
	vmovdqa	112(%rsp), %xmm1
	vpminub	%xmm2, %xmm1, %xmm8
	vmovdqa	%xmm8, 528(%rsp)
	vpmaxub	%xmm2, %xmm1, %xmm2
	vpminub	%xmm2, %xmm0, %xmm0
	vmovdqa	%xmm0, 384(%rsp)
	vpminub	%xmm5, %xmm12, %xmm0
	vpmaxub	%xmm5, %xmm12, %xmm15
	vmovdqa	%xmm14, %xmm1
	vpminub	%xmm4, %xmm14, %xmm14
	vpmaxub	%xmm4, %xmm1, %xmm1
	vmovdqa	%xmm1, 96(%rsp)
	vpminub	%xmm7, %xmm10, %xmm5
	vpmaxub	%xmm5, %xmm0, %xmm0
	vmovdqa	%xmm0, 256(%rsp)
	vpmaxub	%xmm7, %xmm10, %xmm12
	vmovdqa	432(%rsp), %xmm0
	vmovdqa	592(%rsp), %xmm1
	vpminub	%xmm1, %xmm0, %xmm8
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, 592(%rsp)
	vmovdqa	448(%rsp), %xmm0
	vpminub	%xmm6, %xmm0, %xmm1
	vmovdqa	%xmm1, 464(%rsp)
	vpmaxub	%xmm6, %xmm0, %xmm7
	vmovdqa	576(%rsp), %xmm0
	vpminub	%xmm3, %xmm0, %xmm6
	vpmaxub	%xmm3, %xmm0, %xmm0
	vmovdqa	%xmm0, 432(%rsp)
	vmovdqa	416(%rsp), %xmm0
	vpminub	%xmm0, %xmm9, %xmm1
	vmovdqa	%xmm1, 576(%rsp)
	vpmaxub	%xmm0, %xmm9, %xmm9
	vmovdqa	736(%rsp), %xmm0
	vmovdqa	400(%rsp), %xmm1
	vpminub	%xmm1, %xmm0, %xmm5
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, 480(%rsp)
	vmovdqa	160(%rsp), %xmm0
	vpminub	%xmm0, %xmm13, %xmm1
	vmovdqa	%xmm1, 400(%rsp)
	vpmaxub	%xmm0, %xmm13, %xmm4
	vmovdqa	544(%rsp), %xmm0
	vmovdqa	(%rsp), %xmm1
	vpminub	%xmm1, %xmm0, %xmm3
	vpmaxub	%xmm1, %xmm0, %xmm10
	vmovdqa	752(%rsp), %xmm0
	vpminub	%xmm0, %xmm11, %xmm1
	vmovdqa	%xmm1, (%rsp)
	vpmaxub	%xmm0, %xmm11, %xmm2
	vmovdqa	512(%rsp), %xmm0
	vmovdqa	720(%rsp), %xmm1
	vpminub	%xmm1, %xmm0, %xmm13
	vpmaxub	%xmm1, %xmm0, %xmm11
	vpminub	%xmm11, %xmm10, %xmm0
	vmovdqa	%xmm0, 160(%rsp)
	vmovdqa	496(%rsp), %xmm0
	vmovdqa	528(%rsp), %xmm1
	vpminub	%xmm1, %xmm0, %xmm10
	vmovdqa	%xmm10, 560(%rsp)
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpminub	%xmm15, %xmm14, %xmm1
	vpmaxub	%xmm15, %xmm14, %xmm15
	vpminub	%xmm12, %xmm8, %xmm14
	vpmaxub	%xmm1, %xmm14, %xmm1
	vmovdqa	%xmm1, 416(%rsp)
	vpmaxub	%xmm12, %xmm8, %xmm8
	vpminub	%xmm7, %xmm6, %xmm12
	vpmaxub	%xmm7, %xmm6, %xmm6
	vpminub	%xmm5, %xmm9, %xmm7
	vpmaxub	%xmm5, %xmm9, %xmm5
	vpminub	%xmm4, %xmm3, %xmm10
	vpmaxub	%xmm4, %xmm3, %xmm14
	vpminub	%xmm2, %xmm13, %xmm4
	vpmaxub	%xmm2, %xmm13, %xmm11
	vmovdqa	384(%rsp), %xmm1
	vpminub	%xmm0, %xmm1, %xmm2
	vmovdqa	%xmm2, 112(%rsp)
	vpmaxub	%xmm0, %xmm1, %xmm13
	vpminub	%xmm8, %xmm15, %xmm9
	vpmaxub	256(%rsp), %xmm9, %xmm0
	vmovdqa	%xmm0, 384(%rsp)
	vpmaxub	%xmm8, %xmm15, %xmm0
	vmovdqa	%xmm0, 448(%rsp)
	vmovdqa	96(%rsp), %xmm0
	vmovdqa	592(%rsp), %xmm1
	vpminub	%xmm1, %xmm0, %xmm15
	vpmaxub	%xmm1, %xmm0, %xmm8
	vmovdqa	464(%rsp), %xmm1
	vmovdqa	576(%rsp), %xmm2
	vpminub	%xmm2, %xmm1, %xmm0
	vmovdqa	%xmm0, 96(%rsp)
	vpmaxub	%xmm2, %xmm1, %xmm3
	vpminub	%xmm7, %xmm12, %xmm9
	vpmaxub	%xmm7, %xmm12, %xmm12
	vpminub	%xmm5, %xmm6, %xmm2
	vpmaxub	%xmm5, %xmm6, %xmm0
	vmovdqa	%xmm0, 464(%rsp)
	vmovdqa	432(%rsp), %xmm0
	vmovdqa	480(%rsp), %xmm1
	vpminub	%xmm1, %xmm0, %xmm5
	vpmaxub	%xmm1, %xmm0, %xmm7
	vpminub	%xmm7, %xmm8, %xmm0
	vmovdqa	%xmm0, 432(%rsp)
	vmovdqa	400(%rsp), %xmm1
	vmovdqa	(%rsp), %xmm6
	vpminub	%xmm6, %xmm1, %xmm0
	vmovdqa	%xmm0, 256(%rsp)
	vpmaxub	%xmm6, %xmm1, %xmm1
	vpminub	%xmm4, %xmm10, %xmm6
	vpmaxub	%xmm4, %xmm10, %xmm4
	vpminub	%xmm11, %xmm14, %xmm10
	vpmaxub	%xmm11, %xmm14, %xmm11
	vmovdqa	208(%rsp), %xmm0
	vmovdqa	560(%rsp), %xmm7
	vpminub	%xmm0, %xmm7, %xmm8
	vmovdqa	%xmm8, 400(%rsp)
	vpmaxub	%xmm0, %xmm7, %xmm8
	vpminub	%xmm8, %xmm13, %xmm8
	vmovdqa	416(%rsp), %xmm0
	vpminub	%xmm0, %xmm15, %xmm7
	vpmaxub	384(%rsp), %xmm7, %xmm7
	vpmaxub	%xmm0, %xmm15, %xmm15
	vpminub	%xmm3, %xmm2, %xmm0
	vpmaxub	%xmm3, %xmm2, %xmm2
	vpminub	%xmm5, %xmm12, %xmm3
	vpmaxub	%xmm5, %xmm12, %xmm5
	vpminub	%xmm1, %xmm10, %xmm12
	vpmaxub	%xmm1, %xmm10, %xmm1
	vmovdqa	160(%rsp), %xmm13
	vpminub	%xmm4, %xmm13, %xmm10
	vpmaxub	%xmm4, %xmm13, %xmm4
	vmovdqa	448(%rsp), %xmm13
	vpminub	%xmm13, %xmm15, %xmm14
	vpmaxub	%xmm13, %xmm15, %xmm15
	vpminub	%xmm0, %xmm9, %xmm13
	vpmaxub	%xmm13, %xmm14, %xmm13
	vpmaxub	%xmm0, %xmm9, %xmm9
	vpminub	%xmm2, %xmm3, %xmm14
	vpmaxub	%xmm2, %xmm3, %xmm3
	vmovdqa	464(%rsp), %xmm0
	vpminub	%xmm0, %xmm5, %xmm2
	vpmaxub	%xmm0, %xmm5, %xmm0
	vmovdqa	%xmm0, 208(%rsp)
	vpminub	%xmm6, %xmm12, %xmm5
	vpmaxub	%xmm6, %xmm12, %xmm6
	vpminub	%xmm1, %xmm10, %xmm12
	vpmaxub	%xmm1, %xmm10, %xmm10
	vpminub	%xmm4, %xmm11, %xmm1
	vpmaxub	%xmm4, %xmm11, %xmm4
	vmovdqa	112(%rsp), %xmm0
	vpminub	%xmm0, %xmm8, %xmm11
	vpminub	%xmm1, %xmm11, %xmm11
	vpmaxub	%xmm0, %xmm8, %xmm1
	vpminub	%xmm1, %xmm4, %xmm4
	vpminub	%xmm3, %xmm7, %xmm1
	vpmaxub	96(%rsp), %xmm1, %xmm1
	vpmaxub	%xmm3, %xmm7, %xmm3
	vpminub	%xmm9, %xmm15, %xmm7
	vpmaxub	%xmm1, %xmm7, %xmm1
	vpmaxub	%xmm9, %xmm15, %xmm7
	vmovdqa	432(%rsp), %xmm0
	vpminub	%xmm0, %xmm14, %xmm8
	vpmaxub	%xmm0, %xmm14, %xmm9
	vmovdqa	400(%rsp), %xmm0
	vpminub	%xmm0, %xmm10, %xmm14
	vpmaxub	%xmm0, %xmm10, %xmm10
	vpminub	%xmm4, %xmm10, %xmm4
	vpminub	%xmm13, %xmm8, %xmm10
	vpmaxub	%xmm13, %xmm8, %xmm8
	vpminub	%xmm3, %xmm7, %xmm13
	vpmaxub	%xmm3, %xmm7, %xmm3
	vpminub	%xmm2, %xmm9, %xmm7
	vpmaxub	%xmm2, %xmm9, %xmm0
	vpminub	%xmm6, %xmm14, %xmm9
	vpmaxub	%xmm6, %xmm14, %xmm6
	vpminub	%xmm11, %xmm12, %xmm14
	vpmaxub	%xmm11, %xmm12, %xmm11
	vpminub	%xmm13, %xmm8, %xmm12
	vpmaxub	%xmm5, %xmm12, %xmm5
	vpmaxub	%xmm13, %xmm8, %xmm8
	vpmaxub	%xmm9, %xmm8, %xmm8
	vpminub	%xmm3, %xmm7, %xmm9
	vpmaxub	%xmm3, %xmm7, %xmm3
	vmovdqa	208(%rsp), %xmm2
	vpminub	%xmm2, %xmm0, %xmm7
	vpmaxub	%xmm2, %xmm0, %xmm0
	vpminub	%xmm6, %xmm14, %xmm2
	vpminub	%xmm2, %xmm9, %xmm2
	vpminub	%xmm1, %xmm10, %xmm9
	vpmaxub	%xmm2, %xmm9, %xmm2
	vpmaxub	%xmm6, %xmm14, %xmm6
	vpminub	%xmm6, %xmm3, %xmm3
	vpminub	%xmm4, %xmm11, %xmm6
	vpminub	%xmm6, %xmm7, %xmm6
	vpminub	%xmm5, %xmm6, %xmm5
	vpmaxub	%xmm5, %xmm2, %xmm2
	vpmaxub	%xmm4, %xmm11, %xmm4
	vpminub	%xmm4, %xmm0, %xmm0
	vpminub	%xmm0, %xmm8, %xmm0
	vpmaxub	256(%rsp), %xmm10, %xmm4
	vpmaxub	%xmm1, %xmm4, %xmm1
	vpmaxub	%xmm1, %xmm3, %xmm1
	vpminub	%xmm1, %xmm0, %xmm0
	vpmaxub	%xmm0, %xmm2, %xmm0
	movq	176(%rsp), %rax
	cmpq	984(%rsp), %rax
	jae	.LBB0_301
	movq	176(%rsp), %rax
	vmovdqu	%xmm0, (%rcx,%rax)
.LBB0_302:
	movq	816(%rsp), %r8
	incq	%r8
	movq	%r8, 816(%rsp)
	cmpq	%r14, %r8
	jne	.LBB0_26
	jmp	.LBB0_303
.LBB0_28:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	176(%rsp), %rdx
	vzeroupper
	callq	ouro.sixteen.i8
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	jmp	.LBB0_29
.LBB0_31:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	%rax, %rdx
	vmovdqa	%xmm0, (%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	movq	256(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, %xmm1
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_32
.LBB0_34:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	176(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	movq	256(%rsp), %rax
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, %xmm2
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_35
.LBB0_37:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	%rax, %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, %xmm3
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_38
.LBB0_40:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	160(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	160(%rsp), %rdx
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, %xmm4
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_41
.LBB0_43:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	%rax, %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	160(%rsp), %rdx
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 384(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_44
.LBB0_46:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	160(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 416(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_47
.LBB0_49:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	%rax, %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 400(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_50
.LBB0_52:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	%rax, %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 448(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_53
.LBB0_55:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	208(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 592(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_56
.LBB0_58:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	96(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 464(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_59
.LBB0_61:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	208(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 576(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_62
.LBB0_64:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	%rax, %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, %xmm9
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_65
.LBB0_67:
	movq	1784(%rsp), %rsi
	movq	176(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 752(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_68
.LBB0_70:
	movq	1784(%rsp), %rsi
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 736(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_71
.LBB0_73:
	movq	1784(%rsp), %rsi
	movq	176(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 720(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_74
.LBB0_76:
	movq	1784(%rsp), %rsi
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 544(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_77
.LBB0_79:
	movq	1784(%rsp), %rsi
	movq	160(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	160(%rsp), %rdx
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 528(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_80
.LBB0_82:
	movq	1784(%rsp), %rsi
	movq	%rax, %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	160(%rsp), %rdx
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 512(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_83
.LBB0_85:
	movq	1784(%rsp), %rsi
	movq	160(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 496(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_86
.LBB0_88:
	movq	1784(%rsp), %rsi
	movq	%rax, %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 704(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_89
.LBB0_91:
	movq	1784(%rsp), %rsi
	movq	96(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 688(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_92
.LBB0_94:
	movq	1784(%rsp), %rsi
	movq	208(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 656(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_95
.LBB0_97:
	movq	1784(%rsp), %rsi
	movq	96(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 672(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_98
.LBB0_100:
	movq	1784(%rsp), %rsi
	movq	208(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 800(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_101
.LBB0_103:
	movq	1784(%rsp), %rsi
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 480(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_104
.LBB0_106:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	176(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 640(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_107
.LBB0_109:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 624(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_110
.LBB0_112:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	176(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 608(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_113
.LBB0_115:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 784(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_116
.LBB0_118:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	160(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	160(%rsp), %rdx
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 768(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_119
.LBB0_121:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	%rax, %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	160(%rsp), %rdx
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 928(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_122
.LBB0_124:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	160(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 912(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_125
.LBB0_127:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	%rax, %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 960(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_128
.LBB0_130:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	96(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 896(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_131
.LBB0_133:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	208(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 880(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_134
.LBB0_136:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	96(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 864(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_137
.LBB0_139:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	208(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 832(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_140
.LBB0_142:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 560(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_143
.LBB0_145:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	176(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 848(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_146
.LBB0_148:
	movq	%r13, %rdi
	movq	%r10, %rsi
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 944(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_149
.LBB0_151:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	176(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1600(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_152
.LBB0_154:
	movq	%r13, %rdi
	movq	%r10, %rsi
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1584(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_155
.LBB0_157:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	160(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	160(%rsp), %rdx
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1568(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_158
.LBB0_160:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	%rax, %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	160(%rsp), %rdx
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1552(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_161
.LBB0_163:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	160(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1536(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_164
.LBB0_166:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	%rax, %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1520(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_167
.LBB0_169:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	96(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1504(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_170
.LBB0_172:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	208(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1488(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_173
.LBB0_175:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	96(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1472(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_176
.LBB0_178:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	208(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1440(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_179
.LBB0_181:
	movq	%r13, %rdi
	movq	%r10, %rsi
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1424(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_182
.LBB0_184:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	176(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1456(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_185
.LBB0_187:
	movq	%r12, %rdi
	movq	%r9, %rsi
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, %xmm10
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_188
.LBB0_190:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	176(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1408(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_191
.LBB0_193:
	movq	%r12, %rdi
	movq	%r9, %rsi
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, %xmm7
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_194
.LBB0_196:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	160(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	160(%rsp), %rdx
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1392(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_197
.LBB0_199:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	%rax, %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	160(%rsp), %rdx
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, %xmm15
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_200
.LBB0_202:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	160(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1376(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_203
.LBB0_205:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	%rax, %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, %xmm6
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_206
.LBB0_208:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	96(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1360(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_209
.LBB0_211:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	208(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, %xmm13
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_212
.LBB0_214:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	96(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1328(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_215
.LBB0_217:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	208(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1296(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_218
.LBB0_220:
	movq	%r12, %rdi
	movq	%r9, %rsi
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1264(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_221
.LBB0_223:
	movq	%r15, %rdi
	movq	176(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1344(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_224
.LBB0_226:
	movq	%r15, %rdi
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1312(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_227
.LBB0_229:
	movq	%r15, %rdi
	movq	176(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1280(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_230
.LBB0_232:
	movq	%r15, %rdi
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1248(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_233
.LBB0_235:
	movq	%r15, %rdi
	movq	160(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	160(%rsp), %rdx
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1232(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_236
.LBB0_238:
	movq	%r15, %rdi
	movq	%rax, %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	160(%rsp), %rdx
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1216(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_239
.LBB0_241:
	movq	%r15, %rdi
	movq	160(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1200(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_242
.LBB0_244:
	movq	%r15, %rdi
	movq	%rax, %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1184(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_245
.LBB0_247:
	movq	%r15, %rdi
	movq	96(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1168(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_248
.LBB0_250:
	movq	%r15, %rdi
	movq	208(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1152(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_251
.LBB0_253:
	movq	%r15, %rdi
	movq	96(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1120(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_254
.LBB0_256:
	movq	%r15, %rdi
	movq	208(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1088(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_257
.LBB0_259:
	movq	%r15, %rdi
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1056(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_260
.LBB0_262:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	176(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1136(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_263
.LBB0_265:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1104(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_266
.LBB0_268:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	176(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1072(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_269
.LBB0_271:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1040(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_272
.LBB0_274:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	160(%rsp), %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	160(%rsp), %rdx
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1024(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_275
.LBB0_277:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	%rax, %rdx
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	160(%rsp), %rdx
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 1008(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_278
.LBB0_280:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	vmovdqa	%xmm0, (%rsp)
	vmovdqa	%xmm1, 16(%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 48(%rsp)
	vmovdqa	%xmm4, 64(%rsp)
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	vmovdqa	64(%rsp), %xmm4
	movq	112(%rsp), %rax
	vmovdqa	48(%rsp), %xmm3
	vmovdqa	32(%rsp), %xmm2
	vmovdqa	16(%rsp), %xmm1
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 992(%rsp)
	vmovdqa	(%rsp), %xmm0
	jmp	.LBB0_281
.LBB0_283:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	%rax, %rdx
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vmovdqa	%xmm5, 16(%rsp)
	vmovdqa	%xmm4, 32(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	448(%rsp), %xmm3
	vmovdqa	(%rsp), %xmm2
	vmovdqa	32(%rsp), %xmm4
	vmovdqa	16(%rsp), %xmm5
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	80(%rsp), %xmm9
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	jmp	.LBB0_284
.LBB0_286:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	96(%rsp), %rdx
	vmovdqa	%xmm9, 80(%rsp)
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vmovdqa	%xmm5, 16(%rsp)
	vmovdqa	%xmm4, 32(%rsp)
	vmovdqa	%xmm8, 544(%rsp)
	vmovdqa	%xmm12, 528(%rsp)
	vmovdqa	%xmm11, 512(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	512(%rsp), %xmm11
	vmovdqa	528(%rsp), %xmm12
	vmovdqa	544(%rsp), %xmm8
	vmovdqa	32(%rsp), %xmm4
	vmovdqa	16(%rsp), %xmm5
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	vmovdqa	560(%rsp), %xmm1
	vmovdqa	80(%rsp), %xmm9
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 576(%rsp)
	vmovdqa	480(%rsp), %xmm0
	jmp	.LBB0_287
.LBB0_289:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	208(%rsp), %rdx
	vmovdqa	%xmm10, 128(%rsp)
	vmovdqa	%xmm7, 144(%rsp)
	vmovdqa	%xmm15, 192(%rsp)
	vmovdqa	%xmm6, 224(%rsp)
	vmovdqa	%xmm13, 240(%rsp)
	vmovdqa	%xmm5, 16(%rsp)
	vmovdqa	%xmm4, 32(%rsp)
	vmovdqa	%xmm9, 864(%rsp)
	vmovdqa	%xmm11, 848(%rsp)
	vmovdqa	%xmm12, 832(%rsp)
	vmovdqa	%xmm8, 672(%rsp)
	vmovdqa	%xmm14, 656(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	656(%rsp), %xmm14
	vmovdqa	672(%rsp), %xmm8
	vmovdqa	832(%rsp), %xmm12
	vmovdqa	848(%rsp), %xmm11
	vmovdqa	864(%rsp), %xmm9
	vmovdqa	32(%rsp), %xmm4
	vmovdqa	16(%rsp), %xmm5
	vmovdqa	240(%rsp), %xmm13
	vmovdqa	224(%rsp), %xmm6
	vmovdqa	192(%rsp), %xmm15
	vmovdqa	144(%rsp), %xmm7
	vmovdqa	128(%rsp), %xmm10
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	96(%rsp), %r8
	movq	1776(%rsp), %rdi
	jmp	.LBB0_290
.LBB0_292:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	%r8, %rdx
	vmovdqa	%xmm6, 896(%rsp)
	vmovdqa	%xmm7, 880(%rsp)
	vmovdqa	%xmm9, 864(%rsp)
	vmovdqa	%xmm11, 848(%rsp)
	vmovdqa	%xmm12, 832(%rsp)
	vmovdqa	%xmm14, 944(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	944(%rsp), %xmm14
	vmovdqa	464(%rsp), %xmm13
	vmovdqa	832(%rsp), %xmm12
	vmovdqa	848(%rsp), %xmm11
	vmovdqa	480(%rsp), %xmm10
	vmovdqa	560(%rsp), %xmm5
	vmovdqa	400(%rsp), %xmm4
	vmovdqa	416(%rsp), %xmm3
	vmovdqa	384(%rsp), %xmm2
	vmovdqa	160(%rsp), %xmm1
	vmovdqa	864(%rsp), %xmm9
	vmovdqa	880(%rsp), %xmm7
	vmovdqa	896(%rsp), %xmm6
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	vmovdqa	%xmm0, 96(%rsp)
	vmovdqa	112(%rsp), %xmm0
	jmp	.LBB0_293
.LBB0_295:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	208(%rsp), %rdx
	vmovdqa	%xmm6, 896(%rsp)
	vmovdqa	%xmm7, 880(%rsp)
	vmovdqa	%xmm9, 208(%rsp)
	vmovdqa	%xmm12, 256(%rsp)
	vmovdqa	%xmm3, 912(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	912(%rsp), %xmm3
	vmovdqa	256(%rsp), %xmm12
	vmovdqa	208(%rsp), %xmm9
	vmovdqa	880(%rsp), %xmm7
	vmovdqa	896(%rsp), %xmm6
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	jmp	.LBB0_296
.LBB0_298:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	vmovdqa	%xmm11, 432(%rsp)
	vmovdqa	%xmm13, 592(%rsp)
	vmovdqa	%xmm9, 576(%rsp)
	vmovdqa	%xmm10, 752(%rsp)
	vmovdqa	%xmm15, 496(%rsp)
	vmovdqa	%xmm5, 704(%rsp)
	vmovdqa	%xmm8, 688(%rsp)
	vmovdqa	%xmm4, 672(%rsp)
	vmovdqa	%xmm12, 656(%rsp)
	vmovdqa	%xmm7, 800(%rsp)
	vmovdqa	%xmm3, 640(%rsp)
	vmovdqa	%xmm6, 624(%rsp)
	vmovdqa	%xmm14, 608(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	608(%rsp), %xmm14
	vmovdqa	624(%rsp), %xmm6
	vmovdqa	640(%rsp), %xmm3
	vmovdqa	800(%rsp), %xmm7
	vmovdqa	656(%rsp), %xmm12
	vmovdqa	672(%rsp), %xmm4
	vmovdqa	688(%rsp), %xmm8
	vmovdqa	704(%rsp), %xmm5
	vmovdqa	496(%rsp), %xmm15
	vmovdqa	752(%rsp), %xmm10
	vmovdqa	576(%rsp), %xmm9
	vmovdqa	592(%rsp), %xmm13
	vmovdqa	432(%rsp), %xmm11
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	jmp	.LBB0_299
.LBB0_301:
	movq	%rcx, %rdi
	movq	1752(%rsp), %rsi
	movq	176(%rsp), %rdx
	vzeroupper
	callq	ouro.lay.sixteen.i8
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	jmp	.LBB0_302
.Lfunc_end0:
	.size	ouro_median7_avx2, .Lfunc_end0-ouro_median7_avx2
	.p2align	4
	.type	ouro.sixteen.i8,@function
ouro.sixteen.i8:
	vpxor	%xmm0, %xmm0, %xmm0
	cmpq	%rsi, %rdx
	jae	.LBB1_2
	movzbl	(%rdi,%rdx), %eax
	vmovd	%eax, %xmm0
.LBB1_2:
	leaq	1(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_4
	vpinsrb	$1, (%rdi,%rax), %xmm0, %xmm0
.LBB1_4:
	leaq	2(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_6
	vpinsrb	$2, (%rdi,%rax), %xmm0, %xmm0
.LBB1_6:
	leaq	3(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_8
	vpinsrb	$3, (%rdi,%rax), %xmm0, %xmm0
.LBB1_8:
	leaq	4(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_10
	vpinsrb	$4, (%rdi,%rax), %xmm0, %xmm0
.LBB1_10:
	leaq	5(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_12
	vpinsrb	$5, (%rdi,%rax), %xmm0, %xmm0
.LBB1_12:
	leaq	6(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_14
	vpinsrb	$6, (%rdi,%rax), %xmm0, %xmm0
.LBB1_14:
	leaq	7(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_16
	vpinsrb	$7, (%rdi,%rax), %xmm0, %xmm0
.LBB1_16:
	leaq	8(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_18
	vpinsrb	$8, (%rdi,%rax), %xmm0, %xmm0
.LBB1_18:
	leaq	9(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_20
	vpinsrb	$9, (%rdi,%rax), %xmm0, %xmm0
.LBB1_20:
	leaq	10(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_22
	vpinsrb	$10, (%rdi,%rax), %xmm0, %xmm0
.LBB1_22:
	leaq	11(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_24
	vpinsrb	$11, (%rdi,%rax), %xmm0, %xmm0
.LBB1_24:
	leaq	12(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_26
	vpinsrb	$12, (%rdi,%rax), %xmm0, %xmm0
.LBB1_26:
	leaq	13(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_28
	vpinsrb	$13, (%rdi,%rax), %xmm0, %xmm0
.LBB1_28:
	leaq	14(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_30
	vpinsrb	$14, (%rdi,%rax), %xmm0, %xmm0
.LBB1_30:
	addq	$15, %rdx
	cmpq	%rsi, %rdx
	jae	.LBB1_32
	vpinsrb	$15, (%rdi,%rdx), %xmm0, %xmm0
.LBB1_32:
	retq
.Lfunc_end1:
	.size	ouro.sixteen.i8, .Lfunc_end1-ouro.sixteen.i8
	.p2align	4
	.type	ouro.lay.sixteen.i8,@function
ouro.lay.sixteen.i8:
	cmpq	%rsi, %rdx
	jae	.LBB2_2
	vpextrb	$0, %xmm0, (%rdi,%rdx)
.LBB2_2:
	leaq	1(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_4
	vpextrb	$1, %xmm0, (%rdi,%rax)
.LBB2_4:
	leaq	2(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_6
	vpextrb	$2, %xmm0, (%rdi,%rax)
.LBB2_6:
	leaq	3(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_8
	vpextrb	$3, %xmm0, (%rdi,%rax)
.LBB2_8:
	leaq	4(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_10
	vpextrb	$4, %xmm0, (%rdi,%rax)
.LBB2_10:
	leaq	5(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_12
	vpextrb	$5, %xmm0, (%rdi,%rax)
.LBB2_12:
	leaq	6(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_14
	vpextrb	$6, %xmm0, (%rdi,%rax)
.LBB2_14:
	leaq	7(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_16
	vpextrb	$7, %xmm0, (%rdi,%rax)
.LBB2_16:
	leaq	8(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_18
	vpextrb	$8, %xmm0, (%rdi,%rax)
.LBB2_18:
	leaq	9(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_20
	vpextrb	$9, %xmm0, (%rdi,%rax)
.LBB2_20:
	leaq	10(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_22
	vpextrb	$10, %xmm0, (%rdi,%rax)
.LBB2_22:
	leaq	11(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_24
	vpextrb	$11, %xmm0, (%rdi,%rax)
.LBB2_24:
	leaq	12(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_26
	vpextrb	$12, %xmm0, (%rdi,%rax)
.LBB2_26:
	leaq	13(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_28
	vpextrb	$13, %xmm0, (%rdi,%rax)
.LBB2_28:
	leaq	14(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_30
	vpextrb	$14, %xmm0, (%rdi,%rax)
.LBB2_30:
	addq	$15, %rdx
	cmpq	%rsi, %rdx
	jae	.LBB2_32
	vpextrb	$15, %xmm0, (%rdi,%rdx)
.LBB2_32:
	retq
.Lfunc_end2:
	.size	ouro.lay.sixteen.i8, .Lfunc_end2-ouro.lay.sixteen.i8
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
