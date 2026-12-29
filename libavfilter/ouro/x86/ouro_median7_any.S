/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.text.unlikely.,"ax",@progbits
	.globl	ouro_median7_any
	.p2align	4
	.type	ouro_median7_any,@function
ouro_median7_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$1624, %rsp
	movq	%rsi, 272(%rsp)
	testq	%rsi, %rsi
	je	.LBB0_14
	movq	%r8, %r14
	movq	%rdx, %r15
	movq	%rdi, %r12
	movq	1728(%rsp), %r13
	movq	1712(%rsp), %rbp
	movq	1696(%rsp), %rbx
	movq	1680(%rsp), %r10
	movq	272(%rsp), %r11
	cmpq	$4, %r11
	jae	.LBB0_3
	xorl	%r11d, %r11d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %rax
	cmpq	$16, %r11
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
	movdqu	(%r12,%rax), %xmm2
	movdqu	(%r15,%rax), %xmm0
	movdqa	%xmm2, %xmm3
	pminub	%xmm0, %xmm3
	pmaxub	%xmm0, %xmm2
	movdqu	(%r14,%rax), %xmm1
	movdqu	(%rcx,%rax), %xmm0
	movdqa	%xmm1, %xmm4
	pminub	%xmm0, %xmm4
	pmaxub	%xmm0, %xmm1
	movdqu	(%rbx,%rax), %xmm5
	movdqu	(%rbp,%rax), %xmm6
	movdqa	%xmm5, %xmm0
	pminub	%xmm6, %xmm0
	pmaxub	%xmm6, %xmm5
	movdqa	%xmm3, %xmm6
	pminub	%xmm4, %xmm6
	pmaxub	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	pminub	%xmm1, %xmm3
	pmaxub	%xmm2, %xmm1
	movdqu	(%r13,%rax), %xmm2
	movdqa	%xmm0, %xmm7
	pminub	%xmm2, %xmm7
	pmaxub	%xmm2, %xmm0
	movdqa	%xmm3, %xmm8
	pminub	%xmm4, %xmm8
	pmaxub	%xmm4, %xmm3
	movdqa	%xmm5, %xmm2
	pminub	%xmm0, %xmm2
	pmaxub	%xmm5, %xmm0
	movdqa	%xmm6, %xmm4
	pminub	%xmm7, %xmm4
	pmaxub	%xmm6, %xmm7
	movdqa	%xmm8, %xmm5
	pminub	%xmm2, %xmm5
	pmaxub	%xmm8, %xmm2
	movdqa	%xmm3, %xmm6
	pminub	%xmm0, %xmm6
	pmaxub	%xmm3, %xmm0
	movdqa	%xmm6, %xmm3
	pminub	%xmm7, %xmm3
	pmaxub	%xmm7, %xmm6
	movdqa	%xmm1, %xmm7
	pminub	%xmm2, %xmm7
	pmaxub	%xmm1, %xmm2
	movdqa	%xmm5, %xmm1
	pminub	%xmm3, %xmm1
	pmaxub	%xmm5, %xmm3
	movdqa	%xmm7, %xmm5
	pminub	%xmm6, %xmm5
	pmaxub	%xmm6, %xmm7
	movdqa	%xmm2, %xmm6
	pminub	%xmm0, %xmm6
	pmaxub	%xmm0, %xmm2
	movdqu	%xmm4, 3(%r10,%rax)
	movdqu	%xmm1, 3(%r9,%rax)
	movdqu	%xmm3, 3(%r8,%rax)
	movdqu	%xmm5, 3(%rdi,%rax)
	movdqu	%xmm7, 3(%rsi,%rax)
	movq	1840(%rsp), %rdx
	movdqu	%xmm6, 3(%rdx,%rax)
	movq	1856(%rsp), %rdx
	movdqu	%xmm2, 3(%rdx,%rax)
	addq	$16, %rax
	cmpq	%rax, %r11
	jne	.LBB0_6
	cmpq	%r11, 272(%rsp)
	movabsq	$281474976710640, %rax
	je	.LBB0_14
	movq	%rcx, %r10
	testb	$12, 272(%rsp)
	je	.LBB0_12
.LBB0_9:
	addq	$12, %rax
	andq	272(%rsp), %rax
	movq	%rax, 256(%rsp)
	movq	1760(%rsp), %rax
	addq	$3, %rax
	movq	%rax, 208(%rsp)
	movq	1776(%rsp), %rax
	leaq	3(%rax), %rax
	movq	%rax, 304(%rsp)
	movq	1792(%rsp), %rax
	movq	%rbx, %r9
	leaq	3(%rax), %rax
	movq	%rax, 288(%rsp)
	movq	1808(%rsp), %rax
	leaq	3(%rax), %rax
	movq	%rax, 336(%rsp)
	movq	1824(%rsp), %rax
	leaq	3(%rax), %rax
	movq	%rax, 320(%rsp)
	movq	1840(%rsp), %rax
	leaq	3(%rax), %rax
	movq	%rax, 224(%rsp)
	movq	1856(%rsp), %rax
	leaq	3(%rax), %rax
	movq	%rax, 240(%rsp)
	movq	%r12, 400(%rsp)
	movq	%r12, %rsi
	movq	%r15, 352(%rsp)
	movq	%r15, %rdi
	movq	%r14, 368(%rsp)
	movq	%r14, %rdx
	movq	%rbp, %rcx
	movq	%r13, %r8
	movq	256(%rsp), %rax
.LBB0_10:
	movq	%rax, 192(%rsp)
	movd	(%rsi,%r11), %xmm2
	movd	(%rdi,%r11), %xmm0
	movdqa	%xmm2, %xmm3
	pminub	%xmm0, %xmm3
	pmaxub	%xmm0, %xmm2
	movd	(%rdx,%r11), %xmm1
	movd	(%r10,%r11), %xmm0
	movdqa	%xmm1, %xmm4
	pminub	%xmm0, %xmm4
	pmaxub	%xmm0, %xmm1
	movd	(%r9,%r11), %xmm5
	movd	(%rcx,%r11), %xmm6
	movdqa	%xmm5, %xmm0
	pminub	%xmm6, %xmm0
	pmaxub	%xmm6, %xmm5
	movdqa	%xmm3, %xmm6
	pminub	%xmm4, %xmm6
	pmaxub	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	pminub	%xmm1, %xmm3
	pmaxub	%xmm2, %xmm1
	movd	(%r8,%r11), %xmm2
	movdqa	%xmm0, %xmm7
	pminub	%xmm2, %xmm7
	pmaxub	%xmm2, %xmm0
	movdqa	%xmm3, %xmm8
	pminub	%xmm4, %xmm8
	pmaxub	%xmm4, %xmm3
	movdqa	%xmm5, %xmm2
	pminub	%xmm0, %xmm2
	pmaxub	%xmm5, %xmm0
	movdqa	%xmm6, %xmm4
	pminub	%xmm7, %xmm4
	pmaxub	%xmm6, %xmm7
	movdqa	%xmm8, %xmm5
	pminub	%xmm2, %xmm5
	pmaxub	%xmm8, %xmm2
	movdqa	%xmm3, %xmm6
	pminub	%xmm0, %xmm6
	pmaxub	%xmm3, %xmm0
	movdqa	%xmm6, %xmm3
	pminub	%xmm7, %xmm3
	pmaxub	%xmm7, %xmm6
	movdqa	%xmm1, %xmm7
	pminub	%xmm2, %xmm7
	pmaxub	%xmm1, %xmm2
	movdqa	%xmm5, %xmm1
	pminub	%xmm3, %xmm1
	pmaxub	%xmm5, %xmm3
	movdqa	%xmm7, %xmm5
	pminub	%xmm6, %xmm5
	pmaxub	%xmm6, %xmm7
	movdqa	%xmm2, %xmm6
	pminub	%xmm0, %xmm6
	pmaxub	%xmm0, %xmm2
	movq	%rsi, %r14
	movq	208(%rsp), %rsi
	movd	%xmm4, (%rsi,%r11)
	movq	304(%rsp), %rbx
	movd	%xmm1, (%rbx,%r11)
	movq	288(%rsp), %r15
	movd	%xmm3, (%r15,%r11)
	movq	336(%rsp), %r12
	movd	%xmm5, (%r12,%r11)
	movq	320(%rsp), %r13
	movd	%xmm7, (%r13,%r11)
	movq	224(%rsp), %rbp
	movd	%xmm6, (%rbp,%r11)
	movq	%r8, %rax
	movq	%rcx, %r8
	movq	%r9, %rcx
	movq	%r10, %r9
	movq	%rdx, %r10
	movq	%rdi, %rdx
	movq	240(%rsp), %rdi
	movd	%xmm2, (%rdi,%r11)
	addq	$4, %rsi
	movq	%rsi, 208(%rsp)
	movq	%r14, %rsi
	addq	$4, %rbx
	movq	%rbx, 304(%rsp)
	addq	$4, %r15
	movq	%r15, 288(%rsp)
	addq	$4, %r12
	movq	%r12, 336(%rsp)
	addq	$4, %r13
	movq	%r13, 320(%rsp)
	addq	$4, %rbp
	movq	%rbp, 224(%rsp)
	addq	$4, %rdi
	movq	%rdi, 240(%rsp)
	movq	%rdx, %rdi
	movq	%r10, %rdx
	movq	%r9, %r10
	movq	%rcx, %r9
	movq	%r8, %rcx
	movq	%rax, %r8
	movq	192(%rsp), %rax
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
	movq	256(%rsp), %rax
	movq	%rax, %r11
	cmpq	%rax, 272(%rsp)
	movq	368(%rsp), %r14
	movq	352(%rsp), %r15
	movq	400(%rsp), %r12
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
	movq	%rax, 208(%rsp)
	movq	1776(%rsp), %rax
	addq	$3, %rax
	movq	%rax, 304(%rsp)
	movq	1760(%rsp), %rax
	addq	$3, %rax
	movq	%rax, 288(%rsp)
	movq	272(%rsp), %rdi
.LBB0_13:
	movq	%r12, 400(%rsp)
	movq	%rdi, 256(%rsp)
	movq	%r9, 192(%rsp)
	movq	%r8, 240(%rsp)
	movq	%rdx, 224(%rsp)
	movq	%rcx, 320(%rsp)
	movq	%r10, 336(%rsp)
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
	movq	288(%rsp), %rsi
	movb	%r8b, (%rsi,%r11)
	movq	240(%rsp), %r8
	movq	304(%rsp), %r12
	movb	%dl, (%r12,%r11)
	movq	224(%rsp), %rdx
	movq	208(%rsp), %rax
	movb	%r9b, (%rax,%r11)
	movq	192(%rsp), %r9
	movb	%r14b, (%r9,%r11)
	movq	368(%rsp), %r14
	movb	%r10b, (%r8,%r11)
	movq	336(%rsp), %r10
	movb	%r15b, (%rdx,%r11)
	movq	352(%rsp), %r15
	movb	%dil, (%rcx,%r11)
	movq	256(%rsp), %rdi
	decq	%rdi
	incq	%rcx
	incq	%rdx
	incq	%r8
	incq	%r9
	incq	%rax
	movq	%rax, 208(%rsp)
	incq	%r12
	movq	%r12, 304(%rsp)
	movq	400(%rsp), %r12
	incq	%rsi
	movq	%rsi, 288(%rsp)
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
	movq	272(%rsp), %rdx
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
	movdqu	(%r11,%rax), %xmm2
	movdqu	1(%r11,%rax), %xmm1
	movdqu	2(%r11,%rax), %xmm0
	movdqu	3(%r11,%rax), %xmm3
	movdqa	%xmm2, %xmm4
	pminub	%xmm1, %xmm4
	pmaxub	%xmm1, %xmm2
	movdqa	%xmm0, %xmm5
	pminub	%xmm3, %xmm5
	pmaxub	%xmm3, %xmm0
	movdqu	4(%r11,%rax), %xmm3
	movdqu	5(%r11,%rax), %xmm6
	movdqa	%xmm3, %xmm1
	pminub	%xmm6, %xmm1
	pmaxub	%xmm6, %xmm3
	movdqa	%xmm4, %xmm6
	pminub	%xmm5, %xmm6
	pmaxub	%xmm4, %xmm5
	movdqa	%xmm2, %xmm4
	pminub	%xmm0, %xmm4
	pmaxub	%xmm2, %xmm0
	movdqu	6(%r11,%rax), %xmm2
	movdqa	%xmm1, %xmm7
	pminub	%xmm2, %xmm7
	pmaxub	%xmm6, %xmm7
	pmaxub	%xmm2, %xmm1
	movdqa	%xmm4, %xmm2
	pminub	%xmm5, %xmm2
	pmaxub	%xmm5, %xmm4
	movdqa	%xmm3, %xmm5
	pminub	%xmm1, %xmm5
	pmaxub	%xmm2, %xmm5
	pmaxub	%xmm3, %xmm1
	movdqa	%xmm4, %xmm2
	pminub	%xmm1, %xmm2
	pmaxub	%xmm7, %xmm2
	pmaxub	%xmm4, %xmm1
	movdqa	%xmm0, %xmm3
	pminub	%xmm5, %xmm3
	pmaxub	%xmm2, %xmm3
	movdqa	%xmm3, 144(%rsp)
	pmaxub	%xmm0, %xmm5
	movdqa	%xmm5, %xmm0
	pminub	%xmm1, %xmm0
	movdqa	%xmm0, 272(%rsp)
	pmaxub	%xmm1, %xmm5
	movdqa	%xmm5, 496(%rsp)
	movdqu	(%rdi,%rax), %xmm2
	movdqu	1(%rdi,%rax), %xmm1
	movdqu	2(%rdi,%rax), %xmm0
	movdqu	3(%rdi,%rax), %xmm3
	movdqa	%xmm2, %xmm4
	pminub	%xmm1, %xmm4
	pmaxub	%xmm1, %xmm2
	movdqa	%xmm0, %xmm5
	pminub	%xmm3, %xmm5
	pmaxub	%xmm3, %xmm0
	movdqu	4(%rdi,%rax), %xmm3
	movdqu	5(%rdi,%rax), %xmm6
	movdqa	%xmm3, %xmm1
	pminub	%xmm6, %xmm1
	pmaxub	%xmm6, %xmm3
	movdqa	%xmm4, %xmm6
	pminub	%xmm5, %xmm6
	pmaxub	%xmm4, %xmm5
	movdqa	%xmm2, %xmm4
	pminub	%xmm0, %xmm4
	pmaxub	%xmm2, %xmm0
	movdqu	6(%rdi,%rax), %xmm2
	movdqa	%xmm1, %xmm7
	pminub	%xmm2, %xmm7
	pmaxub	%xmm6, %xmm7
	pmaxub	%xmm2, %xmm1
	movdqa	%xmm4, %xmm2
	pminub	%xmm5, %xmm2
	pmaxub	%xmm5, %xmm4
	movdqa	%xmm3, %xmm5
	pminub	%xmm1, %xmm5
	pmaxub	%xmm2, %xmm5
	pmaxub	%xmm3, %xmm1
	movdqa	%xmm4, %xmm2
	pminub	%xmm1, %xmm2
	pmaxub	%xmm7, %xmm2
	pmaxub	%xmm4, %xmm1
	movdqa	%xmm0, %xmm3
	pminub	%xmm5, %xmm3
	pmaxub	%xmm0, %xmm5
	movdqa	%xmm3, %xmm0
	pminub	%xmm2, %xmm0
	movdqa	%xmm0, 320(%rsp)
	pmaxub	%xmm2, %xmm3
	movdqa	%xmm3, 192(%rsp)
	movdqa	%xmm5, %xmm0
	pminub	%xmm1, %xmm0
	movdqa	%xmm0, 352(%rsp)
	pmaxub	%xmm1, %xmm5
	movdqa	%xmm5, 240(%rsp)
	movdqu	(%rbp,%rax), %xmm2
	movdqu	1(%rbp,%rax), %xmm1
	movdqu	2(%rbp,%rax), %xmm0
	movdqu	3(%rbp,%rax), %xmm3
	movdqa	%xmm2, %xmm4
	pminub	%xmm1, %xmm4
	pmaxub	%xmm1, %xmm2
	movdqa	%xmm0, %xmm5
	pminub	%xmm3, %xmm5
	pmaxub	%xmm3, %xmm0
	movdqu	4(%rbp,%rax), %xmm3
	movdqu	5(%rbp,%rax), %xmm6
	movdqa	%xmm3, %xmm1
	pminub	%xmm6, %xmm1
	pmaxub	%xmm6, %xmm3
	movdqa	%xmm4, %xmm6
	pminub	%xmm5, %xmm6
	pmaxub	%xmm4, %xmm5
	movdqa	%xmm2, %xmm4
	pminub	%xmm0, %xmm4
	pmaxub	%xmm2, %xmm0
	movdqu	6(%rbp,%rax), %xmm2
	movdqa	%xmm1, %xmm7
	pminub	%xmm2, %xmm7
	pmaxub	%xmm6, %xmm7
	pmaxub	%xmm2, %xmm1
	movdqa	%xmm4, %xmm2
	pminub	%xmm5, %xmm2
	pmaxub	%xmm5, %xmm4
	movdqa	%xmm3, %xmm5
	pminub	%xmm1, %xmm5
	pmaxub	%xmm3, %xmm1
	movdqa	%xmm2, %xmm3
	pminub	%xmm5, %xmm3
	pmaxub	%xmm2, %xmm5
	movdqa	%xmm4, %xmm2
	pminub	%xmm1, %xmm2
	pmaxub	%xmm4, %xmm1
	movdqa	%xmm2, %xmm4
	pminub	%xmm7, %xmm4
	pmaxub	%xmm3, %xmm4
	movdqa	%xmm4, 416(%rsp)
	pmaxub	%xmm7, %xmm2
	movdqa	%xmm0, %xmm3
	pminub	%xmm5, %xmm3
	pmaxub	%xmm0, %xmm5
	movdqa	%xmm3, %xmm0
	pminub	%xmm2, %xmm0
	movdqa	%xmm0, 432(%rsp)
	pmaxub	%xmm2, %xmm3
	movdqa	%xmm3, 256(%rsp)
	movdqa	%xmm5, %xmm0
	pminub	%xmm1, %xmm0
	movdqa	%xmm0, 304(%rsp)
	pmaxub	%xmm1, %xmm5
	movdqa	%xmm5, 224(%rsp)
	movdqu	(%r13,%rax), %xmm2
	movdqu	1(%r13,%rax), %xmm1
	movdqu	2(%r13,%rax), %xmm0
	movdqa	%xmm2, %xmm3
	pminub	%xmm1, %xmm3
	pmaxub	%xmm1, %xmm2
	movdqu	3(%r13,%rax), %xmm1
	movdqa	%xmm0, %xmm4
	pminub	%xmm1, %xmm4
	pmaxub	%xmm1, %xmm0
	movdqu	4(%r13,%rax), %xmm5
	movdqu	5(%r13,%rax), %xmm6
	movdqa	%xmm5, %xmm1
	pminub	%xmm6, %xmm1
	pmaxub	%xmm6, %xmm5
	movdqa	%xmm3, %xmm6
	pminub	%xmm4, %xmm6
	pmaxub	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	pminub	%xmm0, %xmm3
	pmaxub	%xmm2, %xmm0
	movdqu	6(%r13,%rax), %xmm2
	movdqa	%xmm1, %xmm7
	pminub	%xmm2, %xmm7
	pmaxub	%xmm6, %xmm7
	pmaxub	%xmm2, %xmm1
	movdqa	%xmm3, %xmm2
	pminub	%xmm4, %xmm2
	pmaxub	%xmm4, %xmm3
	movdqa	%xmm5, %xmm6
	pminub	%xmm1, %xmm6
	pmaxub	%xmm5, %xmm1
	movdqa	%xmm2, %xmm4
	pminub	%xmm6, %xmm4
	pmaxub	%xmm2, %xmm6
	movdqa	%xmm3, %xmm2
	pminub	%xmm1, %xmm2
	pmaxub	%xmm3, %xmm1
	movdqa	%xmm2, %xmm3
	pminub	%xmm7, %xmm3
	pmaxub	%xmm7, %xmm2
	movdqa	%xmm0, %xmm5
	pminub	%xmm6, %xmm5
	pmaxub	%xmm0, %xmm6
	pminub	%xmm1, %xmm6
	movdqa	%xmm6, 384(%rsp)
	movdqa	%xmm4, %xmm0
	pminub	%xmm3, %xmm0
	movdqa	%xmm0, 288(%rsp)
	pmaxub	%xmm4, %xmm3
	movdqa	%xmm3, 400(%rsp)
	movdqa	%xmm5, %xmm0
	pminub	%xmm2, %xmm0
	movdqa	%xmm0, 208(%rsp)
	pmaxub	%xmm2, %xmm5
	movdqa	%xmm5, 176(%rsp)
	movdqu	(%r12,%rax), %xmm2
	movdqu	1(%r12,%rax), %xmm0
	movdqa	%xmm2, %xmm3
	pminub	%xmm0, %xmm3
	pmaxub	%xmm0, %xmm2
	movdqu	2(%r12,%rax), %xmm0
	movdqu	3(%r12,%rax), %xmm1
	movdqa	%xmm0, %xmm4
	pminub	%xmm1, %xmm4
	pmaxub	%xmm1, %xmm0
	movdqu	4(%r12,%rax), %xmm5
	movdqu	5(%r12,%rax), %xmm6
	movdqa	%xmm5, %xmm1
	pminub	%xmm6, %xmm1
	pmaxub	%xmm6, %xmm5
	movdqa	%xmm3, %xmm6
	pminub	%xmm4, %xmm6
	pmaxub	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	pminub	%xmm0, %xmm3
	pmaxub	%xmm2, %xmm0
	movdqu	6(%r12,%rax), %xmm7
	movdqa	%xmm1, %xmm2
	pminub	%xmm7, %xmm2
	pmaxub	%xmm7, %xmm1
	movdqa	%xmm3, %xmm7
	pminub	%xmm4, %xmm7
	pmaxub	%xmm4, %xmm3
	movdqa	%xmm5, %xmm4
	pminub	%xmm1, %xmm4
	pmaxub	%xmm5, %xmm1
	pminub	%xmm3, %xmm1
	movdqa	%xmm6, %xmm10
	pminub	%xmm2, %xmm10
	pmaxub	%xmm6, %xmm2
	movdqa	%xmm7, %xmm3
	pminub	%xmm4, %xmm3
	pmaxub	%xmm7, %xmm4
	pminub	%xmm0, %xmm4
	movdqa	%xmm1, %xmm6
	pminub	%xmm2, %xmm6
	pmaxub	%xmm1, %xmm2
	movdqa	%xmm3, %xmm0
	pminub	%xmm6, %xmm0
	movdqa	%xmm0, 368(%rsp)
	pmaxub	%xmm3, %xmm6
	movdqa	%xmm4, %xmm0
	pminub	%xmm2, %xmm0
	movdqa	%xmm0, 112(%rsp)
	pmaxub	%xmm4, %xmm2
	movdqu	(%r15,%rax), %xmm1
	movdqu	1(%r15,%rax), %xmm0
	movdqa	%xmm1, %xmm4
	pminub	%xmm0, %xmm4
	pmaxub	%xmm0, %xmm1
	movdqu	2(%r15,%rax), %xmm0
	movdqu	3(%r15,%rax), %xmm3
	movdqa	%xmm0, %xmm5
	pminub	%xmm3, %xmm5
	pmaxub	%xmm3, %xmm0
	movdqu	4(%r15,%rax), %xmm7
	movdqu	5(%r15,%rax), %xmm8
	movdqa	%xmm7, %xmm3
	pminub	%xmm8, %xmm3
	pmaxub	%xmm8, %xmm7
	movdqa	%xmm4, %xmm8
	pminub	%xmm5, %xmm8
	pmaxub	%xmm4, %xmm5
	movdqa	%xmm1, %xmm4
	pminub	%xmm0, %xmm4
	pmaxub	%xmm1, %xmm0
	movdqu	6(%r15,%rax), %xmm9
	movdqa	%xmm3, %xmm1
	pminub	%xmm9, %xmm1
	pmaxub	%xmm9, %xmm3
	movdqa	%xmm4, %xmm9
	pminub	%xmm5, %xmm9
	pmaxub	%xmm5, %xmm4
	movdqa	%xmm7, %xmm5
	pminub	%xmm3, %xmm5
	pmaxub	%xmm7, %xmm3
	pminub	%xmm4, %xmm3
	movdqa	%xmm8, %xmm13
	pminub	%xmm1, %xmm13
	pmaxub	%xmm8, %xmm1
	movdqa	%xmm9, %xmm4
	pminub	%xmm5, %xmm4
	pmaxub	%xmm9, %xmm5
	pminub	%xmm0, %xmm5
	movdqa	%xmm3, %xmm0
	pminub	%xmm1, %xmm0
	pmaxub	%xmm3, %xmm1
	pminub	%xmm5, %xmm1
	movdqa	%xmm4, %xmm15
	pminub	%xmm0, %xmm15
	pmaxub	%xmm4, %xmm0
	movdqa	%xmm0, 336(%rsp)
	movdqu	(%rbx,%rax), %xmm0
	movdqu	1(%rbx,%rax), %xmm3
	movdqa	%xmm0, %xmm4
	pminub	%xmm3, %xmm4
	pmaxub	%xmm3, %xmm0
	movdqu	2(%rbx,%rax), %xmm3
	movdqu	3(%rbx,%rax), %xmm5
	movdqa	%xmm3, %xmm7
	pminub	%xmm5, %xmm7
	pmaxub	%xmm5, %xmm3
	pminub	%xmm0, %xmm3
	movdqu	4(%rbx,%rax), %xmm5
	movdqu	5(%rbx,%rax), %xmm0
	movdqa	%xmm5, %xmm9
	pminub	%xmm0, %xmm9
	pmaxub	%xmm0, %xmm5
	movdqa	%xmm4, %xmm11
	pminub	%xmm7, %xmm11
	pmaxub	%xmm4, %xmm7
	movdqu	6(%rbx,%rax), %xmm4
	movdqa	%xmm9, %xmm14
	pminub	%xmm4, %xmm14
	pmaxub	%xmm4, %xmm9
	movdqa	%xmm3, %xmm4
	pminub	%xmm7, %xmm4
	pmaxub	%xmm3, %xmm7
	movdqa	%xmm5, %xmm3
	pminub	%xmm9, %xmm3
	pminub	%xmm4, %xmm3
	pmaxub	%xmm5, %xmm9
	pminub	%xmm7, %xmm9
	movdqa	%xmm11, %xmm12
	pminub	%xmm14, %xmm12
	pmaxub	%xmm11, %xmm14
	pminub	%xmm9, %xmm14
	movdqa	%xmm3, %xmm11
	pminub	%xmm14, %xmm11
	pmaxub	%xmm3, %xmm14
	movdqa	%xmm10, %xmm3
	movdqa	144(%rsp), %xmm4
	pminub	%xmm4, %xmm3
	pmaxub	%xmm4, %xmm10
	movdqa	%xmm10, 464(%rsp)
	movdqa	288(%rsp), %xmm0
	movdqa	%xmm0, %xmm8
	movdqa	320(%rsp), %xmm4
	pminub	%xmm4, %xmm8
	pmaxub	%xmm4, %xmm0
	movdqa	%xmm0, 288(%rsp)
	movdqa	416(%rsp), %xmm4
	movdqa	%xmm4, %xmm0
	pminub	%xmm13, %xmm0
	movdqa	%xmm0, 448(%rsp)
	pmaxub	%xmm4, %xmm13
	movdqa	%xmm13, 144(%rsp)
	movdqa	368(%rsp), %xmm0
	movdqa	%xmm0, %xmm5
	movdqa	272(%rsp), %xmm4
	pminub	%xmm4, %xmm5
	movdqa	%xmm5, 320(%rsp)
	pmaxub	%xmm4, %xmm0
	movdqa	%xmm0, 368(%rsp)
	movdqa	400(%rsp), %xmm0
	movdqa	%xmm0, %xmm10
	movdqa	432(%rsp), %xmm4
	pminub	%xmm4, %xmm10
	pmaxub	%xmm4, %xmm0
	movdqa	%xmm0, 400(%rsp)
	movdqa	192(%rsp), %xmm4
	movdqa	%xmm4, %xmm7
	pminub	%xmm12, %xmm7
	pmaxub	%xmm4, %xmm12
	movdqa	%xmm15, %xmm5
	pminub	%xmm6, %xmm5
	pmaxub	%xmm6, %xmm15
	movdqa	%xmm15, 192(%rsp)
	movdqa	208(%rsp), %xmm0
	movdqa	%xmm0, %xmm15
	movdqa	256(%rsp), %xmm4
	pminub	%xmm4, %xmm15
	pmaxub	%xmm4, %xmm0
	movdqa	%xmm0, 208(%rsp)
	movdqa	352(%rsp), %xmm0
	movdqa	%xmm0, %xmm6
	movdqa	496(%rsp), %xmm9
	pminub	%xmm9, %xmm6
	pmaxub	%xmm9, %xmm0
	movdqa	%xmm0, 352(%rsp)
	movdqa	336(%rsp), %xmm0
	movdqa	%xmm0, %xmm9
	movdqa	112(%rsp), %xmm4
	pminub	%xmm4, %xmm9
	pmaxub	%xmm4, %xmm0
	movdqa	%xmm0, 336(%rsp)
	movdqa	176(%rsp), %xmm4
	movdqa	%xmm4, %xmm0
	pminub	%xmm11, %xmm0
	movdqa	%xmm0, 112(%rsp)
	pmaxub	%xmm4, %xmm11
	movdqa	%xmm11, 176(%rsp)
	movdqa	304(%rsp), %xmm0
	movdqa	%xmm0, %xmm11
	movdqa	240(%rsp), %xmm13
	pminub	%xmm13, %xmm11
	pmaxub	%xmm13, %xmm0
	movdqa	%xmm0, 304(%rsp)
	movdqa	%xmm2, %xmm0
	pminub	%xmm1, %xmm0
	movdqa	%xmm0, 416(%rsp)
	pmaxub	%xmm2, %xmm1
	movdqa	384(%rsp), %xmm2
	movdqa	%xmm2, %xmm4
	pminub	%xmm14, %xmm4
	pmaxub	%xmm2, %xmm14
	pminub	%xmm1, %xmm14
	movdqa	%xmm3, %xmm1
	pminub	%xmm8, %xmm1
	pmaxub	%xmm3, %xmm8
	movdqa	%xmm8, 384(%rsp)
	movdqa	464(%rsp), %xmm8
	movdqa	%xmm8, %xmm3
	movdqa	288(%rsp), %xmm2
	pminub	%xmm2, %xmm3
	pmaxub	%xmm8, %xmm2
	movdqa	%xmm2, 288(%rsp)
	movdqa	448(%rsp), %xmm0
	movdqa	%xmm0, %xmm8
	movdqa	320(%rsp), %xmm2
	pminub	%xmm2, %xmm8
	pmaxub	%xmm1, %xmm8
	movdqa	%xmm8, 256(%rsp)
	pmaxub	%xmm0, %xmm2
	movdqa	%xmm2, 320(%rsp)
	movdqa	144(%rsp), %xmm2
	movdqa	%xmm2, %xmm8
	movdqa	368(%rsp), %xmm1
	pminub	%xmm1, %xmm8
	pmaxub	%xmm2, %xmm1
	movdqa	%xmm1, 368(%rsp)
	movdqa	%xmm10, %xmm1
	pminub	%xmm7, %xmm1
	movdqa	%xmm1, 272(%rsp)
	pmaxub	%xmm10, %xmm7
	movdqa	400(%rsp), %xmm1
	movdqa	%xmm1, %xmm13
	pminub	%xmm12, %xmm13
	pmaxub	%xmm1, %xmm12
	movdqa	%xmm12, 240(%rsp)
	movdqa	%xmm5, %xmm1
	pminub	%xmm15, %xmm1
	movdqa	%xmm1, 432(%rsp)
	pmaxub	%xmm5, %xmm15
	movdqa	192(%rsp), %xmm10
	movdqa	%xmm10, %xmm5
	movdqa	208(%rsp), %xmm1
	pminub	%xmm1, %xmm5
	pmaxub	%xmm10, %xmm1
	movdqa	%xmm1, 208(%rsp)
	movdqa	%xmm6, %xmm1
	pminub	%xmm9, %xmm1
	movdqa	%xmm1, 192(%rsp)
	pmaxub	%xmm6, %xmm9
	movdqa	352(%rsp), %xmm6
	movdqa	%xmm6, %xmm1
	movdqa	336(%rsp), %xmm0
	pminub	%xmm0, %xmm1
	pmaxub	%xmm6, %xmm0
	movdqa	112(%rsp), %xmm2
	movdqa	%xmm2, %xmm6
	pminub	%xmm11, %xmm6
	movdqa	%xmm6, 336(%rsp)
	pmaxub	%xmm2, %xmm11
	movdqa	176(%rsp), %xmm10
	movdqa	%xmm10, %xmm12
	movdqa	304(%rsp), %xmm6
	pminub	%xmm6, %xmm12
	pmaxub	%xmm10, %xmm6
	pminub	%xmm0, %xmm6
	movdqa	%xmm6, 304(%rsp)
	movdqa	416(%rsp), %xmm10
	movdqa	%xmm10, %xmm6
	pminub	%xmm4, %xmm6
	pmaxub	%xmm10, %xmm4
	movdqa	%xmm4, 352(%rsp)
	movdqa	%xmm3, %xmm10
	movdqa	384(%rsp), %xmm0
	pminub	%xmm0, %xmm10
	pmaxub	%xmm0, %xmm3
	movdqa	%xmm8, %xmm0
	movdqa	320(%rsp), %xmm2
	pminub	%xmm2, %xmm0
	pmaxub	%xmm10, %xmm0
	movdqa	%xmm0, 384(%rsp)
	pmaxub	%xmm2, %xmm8
	movdqa	%xmm13, %xmm2
	pminub	%xmm7, %xmm2
	pmaxub	%xmm7, %xmm13
	movdqa	%xmm5, %xmm7
	pminub	%xmm15, %xmm7
	pmaxub	%xmm15, %xmm5
	movdqa	%xmm1, %xmm10
	pminub	%xmm9, %xmm10
	pmaxub	%xmm9, %xmm1
	movdqa	%xmm12, %xmm9
	pminub	%xmm11, %xmm9
	pmaxub	%xmm11, %xmm12
	movdqa	%xmm14, %xmm4
	movdqa	352(%rsp), %xmm0
	pminub	%xmm0, %xmm4
	movdqa	%xmm4, 400(%rsp)
	pmaxub	%xmm14, %xmm0
	movdqa	%xmm0, 352(%rsp)
	movdqa	%xmm3, %xmm4
	pminub	%xmm8, %xmm4
	pmaxub	256(%rsp), %xmm4
	pmaxub	%xmm3, %xmm8
	movdqa	%xmm8, 320(%rsp)
	movdqa	288(%rsp), %xmm3
	movdqa	%xmm3, %xmm11
	movdqa	368(%rsp), %xmm0
	pminub	%xmm0, %xmm11
	pmaxub	%xmm3, %xmm0
	movdqa	%xmm0, %xmm3
	movdqa	272(%rsp), %xmm8
	movdqa	%xmm8, %xmm0
	movdqa	432(%rsp), %xmm15
	pminub	%xmm15, %xmm0
	movdqa	%xmm0, 368(%rsp)
	pmaxub	%xmm8, %xmm15
	movdqa	%xmm2, %xmm0
	pminub	%xmm7, %xmm0
	movdqa	%xmm0, 272(%rsp)
	pmaxub	%xmm2, %xmm7
	movdqa	%xmm13, %xmm0
	pminub	%xmm5, %xmm0
	pmaxub	%xmm13, %xmm5
	movdqa	%xmm5, 256(%rsp)
	movdqa	240(%rsp), %xmm5
	movdqa	%xmm5, %xmm14
	movdqa	208(%rsp), %xmm2
	pminub	%xmm2, %xmm14
	pmaxub	%xmm5, %xmm2
	pminub	%xmm3, %xmm2
	movdqa	%xmm2, 208(%rsp)
	movdqa	192(%rsp), %xmm5
	movdqa	%xmm5, %xmm2
	movdqa	336(%rsp), %xmm3
	pminub	%xmm3, %xmm2
	movdqa	%xmm2, 288(%rsp)
	pmaxub	%xmm5, %xmm3
	movdqa	%xmm3, %xmm5
	movdqa	%xmm10, %xmm2
	pminub	%xmm9, %xmm2
	movdqa	%xmm2, 192(%rsp)
	pmaxub	%xmm10, %xmm9
	movdqa	%xmm1, %xmm3
	pminub	%xmm12, %xmm3
	pmaxub	%xmm1, %xmm12
	movdqa	%xmm12, 240(%rsp)
	movdqa	%xmm6, %xmm2
	movdqa	224(%rsp), %xmm1
	pminub	%xmm1, %xmm2
	movdqa	%xmm2, 336(%rsp)
	pmaxub	%xmm1, %xmm6
	pminub	352(%rsp), %xmm6
	movdqa	%xmm11, %xmm1
	movdqa	384(%rsp), %xmm2
	pminub	%xmm2, %xmm1
	pmaxub	%xmm4, %xmm1
	pmaxub	%xmm2, %xmm11
	movdqa	%xmm0, %xmm8
	pminub	%xmm15, %xmm8
	pmaxub	%xmm15, %xmm0
	movdqa	%xmm14, %xmm2
	pminub	%xmm7, %xmm2
	pmaxub	%xmm7, %xmm14
	movdqa	%xmm3, %xmm13
	pminub	%xmm5, %xmm13
	pmaxub	%xmm5, %xmm3
	movdqa	304(%rsp), %xmm5
	movdqa	%xmm5, %xmm4
	pminub	%xmm9, %xmm4
	pmaxub	%xmm5, %xmm9
	movdqa	%xmm11, %xmm7
	movdqa	320(%rsp), %xmm5
	pminub	%xmm5, %xmm7
	pmaxub	%xmm5, %xmm11
	movdqa	272(%rsp), %xmm5
	movdqa	%xmm5, %xmm15
	pminub	%xmm8, %xmm15
	pmaxub	%xmm7, %xmm15
	pmaxub	%xmm5, %xmm8
	movdqa	%xmm2, %xmm7
	pminub	%xmm0, %xmm7
	pmaxub	%xmm0, %xmm2
	movdqa	%xmm14, %xmm12
	movdqa	256(%rsp), %xmm0
	pminub	%xmm0, %xmm12
	pmaxub	%xmm0, %xmm14
	movdqa	192(%rsp), %xmm5
	movdqa	%xmm5, %xmm0
	pminub	%xmm13, %xmm0
	movdqa	%xmm0, 304(%rsp)
	pmaxub	%xmm5, %xmm13
	movdqa	%xmm4, %xmm10
	pminub	%xmm3, %xmm10
	pmaxub	%xmm3, %xmm4
	movdqa	%xmm9, %xmm0
	movdqa	240(%rsp), %xmm3
	pminub	%xmm3, %xmm0
	pmaxub	%xmm3, %xmm9
	movdqa	400(%rsp), %xmm3
	movdqa	%xmm3, %xmm5
	pminub	%xmm6, %xmm5
	pminub	%xmm0, %xmm5
	pmaxub	%xmm3, %xmm6
	pminub	%xmm9, %xmm6
	movdqa	%xmm1, %xmm3
	pminub	%xmm2, %xmm3
	pmaxub	368(%rsp), %xmm3
	pmaxub	%xmm1, %xmm2
	movdqa	%xmm11, %xmm0
	pminub	%xmm8, %xmm0
	pmaxub	%xmm3, %xmm0
	pmaxub	%xmm11, %xmm8
	movdqa	208(%rsp), %xmm1
	movdqa	%xmm1, %xmm11
	pminub	%xmm7, %xmm11
	pmaxub	%xmm1, %xmm7
	movdqa	%xmm4, %xmm3
	movdqa	336(%rsp), %xmm1
	pminub	%xmm1, %xmm3
	pmaxub	%xmm1, %xmm4
	pminub	%xmm6, %xmm4
	movdqa	%xmm11, %xmm1
	pminub	%xmm15, %xmm1
	pmaxub	%xmm15, %xmm11
	movdqa	%xmm8, %xmm6
	pminub	%xmm2, %xmm6
	pmaxub	%xmm2, %xmm8
	movdqa	%xmm7, %xmm9
	pminub	%xmm12, %xmm9
	pmaxub	%xmm12, %xmm7
	movdqa	%xmm13, %xmm15
	pminub	%xmm3, %xmm15
	pmaxub	%xmm13, %xmm3
	movdqa	%xmm10, %xmm2
	pminub	%xmm5, %xmm2
	pmaxub	%xmm10, %xmm5
	movdqa	%xmm11, %xmm10
	pminub	%xmm6, %xmm10
	pmaxub	304(%rsp), %xmm10
	pmaxub	%xmm11, %xmm6
	pmaxub	%xmm15, %xmm6
	movdqa	%xmm9, %xmm11
	pminub	%xmm8, %xmm11
	pmaxub	%xmm8, %xmm9
	movdqa	%xmm7, %xmm8
	pminub	%xmm14, %xmm8
	pmaxub	%xmm14, %xmm7
	movdqa	%xmm2, %xmm12
	pminub	%xmm3, %xmm12
	pminub	%xmm11, %xmm12
	movdqa	%xmm1, %xmm11
	pminub	%xmm0, %xmm11
	pmaxub	%xmm11, %xmm12
	pmaxub	%xmm3, %xmm2
	pminub	%xmm9, %xmm2
	movdqa	%xmm5, %xmm3
	pminub	%xmm4, %xmm3
	pminub	%xmm8, %xmm3
	pminub	%xmm10, %xmm3
	pmaxub	%xmm12, %xmm3
	pmaxub	%xmm4, %xmm5
	pminub	%xmm7, %xmm5
	pminub	%xmm6, %xmm5
	pmaxub	288(%rsp), %xmm1
	pmaxub	%xmm0, %xmm1
	pmaxub	%xmm2, %xmm1
	pminub	%xmm5, %xmm1
	pmaxub	%xmm3, %xmm1
	movdqu	%xmm1, (%rcx,%rax)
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
	retq
.LBB0_25:
	xorl	%edx, %edx
	movq	1768(%rsp), %rax
	subq	$15, %rax
	cmovbq	%rdx, %rax
	movq	%rax, 304(%rsp)
	movq	1784(%rsp), %rax
	subq	$15, %rax
	cmovbq	%rdx, %rax
	movq	%rax, 288(%rsp)
	movq	1800(%rsp), %rax
	subq	$15, %rax
	cmovbq	%rdx, %rax
	movq	%rax, 368(%rsp)
	movq	%r10, %rax
	subq	$15, %rax
	cmovbq	%rdx, %rax
	movq	%rax, 352(%rsp)
	movq	%r9, %rax
	subq	$15, %rax
	cmovbq	%rdx, %rax
	movq	%rax, 400(%rsp)
	movq	%rsi, %rax
	subq	$15, %rax
	cmovbq	%rdx, %rax
	movq	%rax, 336(%rsp)
	movq	%r8, %rax
	subq	$15, %rax
	cmovbq	%rdx, %rax
	movq	%rax, 320(%rsp)
	movq	1752(%rsp), %rax
	xorl	%edx, %edx
	subq	$15, %rax
	movl	$0, %r8d
	movq	%r8, 840(%rsp)
	cmovbq	%rdx, %rax
	movq	%rax, 984(%rsp)
.LBB0_26:
	movq	840(%rsp), %rax
	shlq	$4, %rax
	cmpq	304(%rsp), %rax
	jae	.LBB0_28
	movdqu	(%r11,%rax), %xmm0
.LBB0_29:
	movdqa	%xmm0, 432(%rsp)
	movq	%rax, %rdx
	orq	$1, %rdx
	cmpq	304(%rsp), %rdx
	movq	%rdx, 224(%rsp)
	jae	.LBB0_31
	movdqu	(%r11,%rdx), %xmm8
.LBB0_32:
	cmpq	304(%rsp), %rax
	jae	.LBB0_34
	movdqu	(%r11,%rax), %xmm0
.LBB0_35:
	movdqa	%xmm0, 256(%rsp)
	cmpq	304(%rsp), %rdx
	jae	.LBB0_37
	movdqu	(%r11,%rdx), %xmm9
.LBB0_38:
	movq	%rax, %rdx
	orq	$2, %rdx
	cmpq	304(%rsp), %rdx
	movq	%rdx, 176(%rsp)
	jae	.LBB0_40
	movdqu	(%r11,%rdx), %xmm0
.LBB0_41:
	movdqa	%xmm0, 464(%rsp)
	movq	%rax, %r8
	orq	$3, %r8
	cmpq	304(%rsp), %r8
	movq	%r8, 144(%rsp)
	jae	.LBB0_43
	movdqu	(%r11,%r8), %xmm10
.LBB0_44:
	movq	176(%rsp), %rdx
	cmpq	304(%rsp), %rdx
	jae	.LBB0_46
	movdqu	(%r11,%rdx), %xmm0
.LBB0_47:
	cmpq	304(%rsp), %r8
	jae	.LBB0_49
	movdqu	(%r11,%r8), %xmm11
.LBB0_50:
	movq	%rax, %rdx
	orq	$4, %rdx
	cmpq	304(%rsp), %rdx
	movq	%rdx, 192(%rsp)
	jae	.LBB0_52
	movdqu	(%r11,%rdx), %xmm2
	movdqa	%xmm2, 416(%rsp)
.LBB0_53:
	movq	%rax, %r8
	orq	$5, %r8
	cmpq	304(%rsp), %r8
	movq	%r8, 240(%rsp)
	jae	.LBB0_55
	movdqu	(%r11,%r8), %xmm2
	movdqa	%xmm2, 592(%rsp)
.LBB0_56:
	movq	192(%rsp), %rdx
	cmpq	304(%rsp), %rdx
	jae	.LBB0_58
	movdqu	(%r11,%rdx), %xmm3
.LBB0_59:
	cmpq	304(%rsp), %r8
	jae	.LBB0_61
	movdqu	(%r11,%r8), %xmm2
	movdqa	%xmm2, 768(%rsp)
.LBB0_62:
	movq	%rax, %rdx
	orq	$6, %rdx
	movq	%rdx, 208(%rsp)
	cmpq	304(%rsp), %rdx
	jae	.LBB0_64
	movq	208(%rsp), %rdx
	movdqu	(%r11,%rdx), %xmm2
	movdqa	%xmm2, 656(%rsp)
.LBB0_65:
	cmpq	288(%rsp), %rax
	movq	144(%rsp), %r8
	jae	.LBB0_67
	movdqu	(%rdi,%rax), %xmm2
	movdqa	%xmm2, 384(%rsp)
.LBB0_68:
	movq	224(%rsp), %rdx
	cmpq	288(%rsp), %rdx
	jae	.LBB0_70
	movdqu	(%rdi,%rdx), %xmm2
	movdqa	%xmm2, 608(%rsp)
.LBB0_71:
	cmpq	288(%rsp), %rax
	jae	.LBB0_73
	movdqu	(%rdi,%rax), %xmm1
	movdqa	%xmm1, 272(%rsp)
.LBB0_74:
	movq	224(%rsp), %rdx
	cmpq	288(%rsp), %rdx
	jae	.LBB0_76
	movdqu	(%rdi,%rdx), %xmm2
	movdqa	%xmm2, 784(%rsp)
.LBB0_77:
	movq	176(%rsp), %rdx
	cmpq	288(%rsp), %rdx
	jae	.LBB0_79
	movdqu	(%rdi,%rdx), %xmm2
	movdqa	%xmm2, 512(%rsp)
.LBB0_80:
	cmpq	288(%rsp), %r8
	jae	.LBB0_82
	movdqu	(%rdi,%r8), %xmm2
	movdqa	%xmm2, 736(%rsp)
.LBB0_83:
	cmpq	288(%rsp), %rdx
	jae	.LBB0_85
	movdqu	(%rdi,%rdx), %xmm2
	movdqa	%xmm2, 480(%rsp)
.LBB0_86:
	cmpq	288(%rsp), %r8
	movq	192(%rsp), %rdx
	jae	.LBB0_88
	movdqu	(%rdi,%r8), %xmm2
	movdqa	%xmm2, 880(%rsp)
.LBB0_89:
	cmpq	288(%rsp), %rdx
	jae	.LBB0_91
	movdqu	(%rdi,%rdx), %xmm2
	movdqa	%xmm2, 528(%rsp)
.LBB0_92:
	movq	240(%rsp), %r8
	cmpq	288(%rsp), %r8
	jae	.LBB0_94
	movdqu	(%rdi,%r8), %xmm2
	movdqa	%xmm2, 800(%rsp)
.LBB0_95:
	movq	192(%rsp), %r8
	cmpq	288(%rsp), %r8
	jae	.LBB0_97
	movdqu	(%rdi,%r8), %xmm2
	movdqa	%xmm2, 448(%rsp)
.LBB0_98:
	movq	240(%rsp), %rdx
	cmpq	288(%rsp), %rdx
	jae	.LBB0_100
	movdqu	(%rdi,%rdx), %xmm2
	movdqa	%xmm2, 704(%rsp)
.LBB0_101:
	movq	208(%rsp), %rdx
	cmpq	288(%rsp), %rdx
	jae	.LBB0_103
	movq	208(%rsp), %rdx
	movdqu	(%rdi,%rdx), %xmm2
	movdqa	%xmm2, 576(%rsp)
.LBB0_104:
	cmpq	368(%rsp), %rax
	movq	144(%rsp), %r8
	jae	.LBB0_106
	movdqu	(%rbp,%rax), %xmm2
	movdqa	%xmm2, 624(%rsp)
.LBB0_107:
	movq	224(%rsp), %rdx
	cmpq	368(%rsp), %rdx
	jae	.LBB0_109
	movdqu	(%rbp,%rdx), %xmm14
.LBB0_110:
	cmpq	368(%rsp), %rax
	jae	.LBB0_112
	movdqu	(%rbp,%rax), %xmm2
.LBB0_113:
	movq	224(%rsp), %rdx
	cmpq	368(%rsp), %rdx
	jae	.LBB0_115
	movdqu	(%rbp,%rdx), %xmm5
	movdqa	%xmm5, 848(%rsp)
.LBB0_116:
	movq	176(%rsp), %rdx
	cmpq	368(%rsp), %rdx
	jae	.LBB0_118
	movdqu	(%rbp,%rdx), %xmm5
	movdqa	%xmm5, 688(%rsp)
.LBB0_119:
	cmpq	368(%rsp), %r8
	jae	.LBB0_121
	movdqu	(%rbp,%r8), %xmm5
	movdqa	%xmm5, 928(%rsp)
.LBB0_122:
	cmpq	368(%rsp), %rdx
	jae	.LBB0_124
	movups	(%rbp,%rdx), %xmm12
	movaps	%xmm12, 672(%rsp)
.LBB0_125:
	cmpq	368(%rsp), %r8
	jae	.LBB0_127
	movdqu	(%rbp,%r8), %xmm5
	movdqa	%xmm5, 912(%rsp)
.LBB0_128:
	movq	192(%rsp), %r8
	cmpq	368(%rsp), %r8
	jae	.LBB0_130
	movdqu	(%rbp,%r8), %xmm7
	movdqa	%xmm7, 544(%rsp)
.LBB0_131:
	movq	240(%rsp), %rdx
	cmpq	368(%rsp), %rdx
	jae	.LBB0_133
	movdqu	(%rbp,%rdx), %xmm5
	movdqa	%xmm5, 1600(%rsp)
.LBB0_134:
	cmpq	368(%rsp), %r8
	jae	.LBB0_136
	movups	(%rbp,%r8), %xmm12
	movaps	%xmm12, 560(%rsp)
.LBB0_137:
	movq	240(%rsp), %rdx
	cmpq	368(%rsp), %rdx
	jae	.LBB0_139
	movdqu	(%rbp,%rdx), %xmm5
	movdqa	%xmm5, 1568(%rsp)
.LBB0_140:
	movq	208(%rsp), %rdx
	cmpq	368(%rsp), %rdx
	jae	.LBB0_142
	movq	208(%rsp), %rdx
	movdqu	(%rbp,%rdx), %xmm5
	movdqa	%xmm5, 640(%rsp)
.LBB0_143:
	cmpq	352(%rsp), %rax
	movq	144(%rsp), %r8
	jae	.LBB0_145
	movdqu	(%r13,%rax), %xmm5
	movdqa	%xmm5, 896(%rsp)
.LBB0_146:
	movq	224(%rsp), %rdx
	cmpq	352(%rsp), %rdx
	jae	.LBB0_148
	movdqu	(%r13,%rdx), %xmm5
	movdqa	%xmm5, 1584(%rsp)
.LBB0_149:
	cmpq	352(%rsp), %rax
	jae	.LBB0_151
	movups	(%r13,%rax), %xmm15
	movaps	%xmm15, 496(%rsp)
.LBB0_152:
	movq	224(%rsp), %rdx
	cmpq	352(%rsp), %rdx
	jae	.LBB0_154
	movdqu	(%r13,%rdx), %xmm1
	movdqa	%xmm1, 1536(%rsp)
.LBB0_155:
	movq	176(%rsp), %rdx
	cmpq	352(%rsp), %rdx
	jae	.LBB0_157
	movdqu	(%r13,%rdx), %xmm4
	movdqa	%xmm4, 1552(%rsp)
.LBB0_158:
	cmpq	352(%rsp), %r8
	jae	.LBB0_160
	movdqu	(%r13,%r8), %xmm1
	movdqa	%xmm1, 1520(%rsp)
.LBB0_161:
	cmpq	352(%rsp), %rdx
	jae	.LBB0_163
	movdqu	(%r13,%rdx), %xmm5
	movdqa	%xmm5, 864(%rsp)
.LBB0_164:
	cmpq	352(%rsp), %r8
	jae	.LBB0_166
	movdqu	(%r13,%r8), %xmm1
	movdqa	%xmm1, 1504(%rsp)
.LBB0_167:
	movq	192(%rsp), %r8
	cmpq	352(%rsp), %r8
	jae	.LBB0_169
	movdqu	(%r13,%r8), %xmm5
	movdqa	%xmm5, 752(%rsp)
.LBB0_170:
	movq	240(%rsp), %rdx
	cmpq	352(%rsp), %rdx
	jae	.LBB0_172
	movdqu	(%r13,%rdx), %xmm6
.LBB0_173:
	cmpq	352(%rsp), %r8
	jae	.LBB0_175
	movdqu	(%r13,%r8), %xmm1
	movdqa	%xmm1, 1472(%rsp)
.LBB0_176:
	movq	240(%rsp), %rdx
	cmpq	352(%rsp), %rdx
	jae	.LBB0_178
	movdqu	(%r13,%rdx), %xmm1
	movdqa	%xmm1, 1424(%rsp)
.LBB0_179:
	movq	208(%rsp), %rdx
	cmpq	352(%rsp), %rdx
	jae	.LBB0_181
	movq	208(%rsp), %rdx
	movdqu	(%r13,%rdx), %xmm1
	movdqa	%xmm1, 1392(%rsp)
.LBB0_182:
	cmpq	400(%rsp), %rax
	movq	144(%rsp), %r8
	jae	.LBB0_184
	movdqu	(%r12,%rax), %xmm1
	movdqa	%xmm1, 1488(%rsp)
.LBB0_185:
	movq	224(%rsp), %rdx
	cmpq	400(%rsp), %rdx
	jae	.LBB0_187
	movdqu	(%r12,%rdx), %xmm1
	movdqa	%xmm1, 1440(%rsp)
.LBB0_188:
	cmpq	400(%rsp), %rax
	jae	.LBB0_190
	movdqu	(%r12,%rax), %xmm1
	movdqa	%xmm1, 1456(%rsp)
.LBB0_191:
	movq	224(%rsp), %rdx
	cmpq	400(%rsp), %rdx
	jae	.LBB0_193
	movdqu	(%r12,%rdx), %xmm1
	movdqa	%xmm1, 1376(%rsp)
.LBB0_194:
	movq	176(%rsp), %rdx
	cmpq	400(%rsp), %rdx
	jae	.LBB0_196
	movdqu	(%r12,%rdx), %xmm1
	movdqa	%xmm1, 1408(%rsp)
.LBB0_197:
	cmpq	400(%rsp), %r8
	jae	.LBB0_199
	movdqu	(%r12,%r8), %xmm1
	movdqa	%xmm1, 1360(%rsp)
.LBB0_200:
	cmpq	400(%rsp), %rdx
	jae	.LBB0_202
	movdqu	(%r12,%rdx), %xmm5
	movdqa	%xmm5, 720(%rsp)
.LBB0_203:
	cmpq	400(%rsp), %r8
	jae	.LBB0_205
	movdqu	(%r12,%r8), %xmm1
	movdqa	%xmm1, 1328(%rsp)
.LBB0_206:
	movq	192(%rsp), %r8
	cmpq	400(%rsp), %r8
	jae	.LBB0_208
	movdqu	(%r12,%r8), %xmm1
	movdqa	%xmm1, 816(%rsp)
.LBB0_209:
	movq	240(%rsp), %rdx
	cmpq	400(%rsp), %rdx
	jae	.LBB0_211
	movdqu	(%r12,%rdx), %xmm1
	movdqa	%xmm1, 1264(%rsp)
.LBB0_212:
	cmpq	400(%rsp), %r8
	jae	.LBB0_214
	movdqu	(%r12,%r8), %xmm1
	movdqa	%xmm1, 1312(%rsp)
.LBB0_215:
	movq	240(%rsp), %rdx
	cmpq	400(%rsp), %rdx
	jae	.LBB0_217
	movdqu	(%r12,%rdx), %xmm1
	movdqa	%xmm1, 1216(%rsp)
.LBB0_218:
	movq	208(%rsp), %rdx
	cmpq	400(%rsp), %rdx
	jae	.LBB0_220
	movq	208(%rsp), %rdx
	movdqu	(%r12,%rdx), %xmm1
	movdqa	%xmm1, 1200(%rsp)
.LBB0_221:
	cmpq	336(%rsp), %rax
	movq	144(%rsp), %r8
	jae	.LBB0_223
	movdqu	(%r15,%rax), %xmm1
	movdqa	%xmm1, 1344(%rsp)
.LBB0_224:
	movq	224(%rsp), %rdx
	cmpq	336(%rsp), %rdx
	jae	.LBB0_226
	movdqu	(%r15,%rdx), %xmm1
	movdqa	%xmm1, 1296(%rsp)
.LBB0_227:
	cmpq	336(%rsp), %rax
	jae	.LBB0_229
	movdqu	(%r15,%rax), %xmm1
	movdqa	%xmm1, 1280(%rsp)
.LBB0_230:
	movq	224(%rsp), %rdx
	cmpq	336(%rsp), %rdx
	jae	.LBB0_232
	movdqu	(%r15,%rdx), %xmm1
	movdqa	%xmm1, 1232(%rsp)
.LBB0_233:
	movq	176(%rsp), %rdx
	cmpq	336(%rsp), %rdx
	jae	.LBB0_235
	movdqu	(%r15,%rdx), %xmm1
	movdqa	%xmm1, 1248(%rsp)
.LBB0_236:
	cmpq	336(%rsp), %r8
	jae	.LBB0_238
	movdqu	(%r15,%r8), %xmm1
	movdqa	%xmm1, 1168(%rsp)
.LBB0_239:
	cmpq	336(%rsp), %rdx
	jae	.LBB0_241
	movdqu	(%r15,%rdx), %xmm1
	movdqa	%xmm1, 1184(%rsp)
.LBB0_242:
	cmpq	336(%rsp), %r8
	jae	.LBB0_244
	movdqu	(%r15,%r8), %xmm1
	movdqa	%xmm1, 1120(%rsp)
.LBB0_245:
	movq	192(%rsp), %r8
	cmpq	336(%rsp), %r8
	jae	.LBB0_247
	movdqu	(%r15,%r8), %xmm1
	movdqa	%xmm1, 1152(%rsp)
.LBB0_248:
	movq	240(%rsp), %rdx
	cmpq	336(%rsp), %rdx
	jae	.LBB0_250
	movdqu	(%r15,%rdx), %xmm1
	movdqa	%xmm1, 1056(%rsp)
.LBB0_251:
	cmpq	336(%rsp), %r8
	jae	.LBB0_253
	movdqu	(%r15,%r8), %xmm1
	movdqa	%xmm1, 1072(%rsp)
.LBB0_254:
	movq	240(%rsp), %rdx
	cmpq	336(%rsp), %rdx
	jae	.LBB0_256
	movdqu	(%r15,%rdx), %xmm1
	movdqa	%xmm1, 1024(%rsp)
.LBB0_257:
	movq	208(%rsp), %rdx
	cmpq	336(%rsp), %rdx
	jae	.LBB0_259
	movq	208(%rsp), %rdx
	movdqu	(%r15,%rdx), %xmm1
	movdqa	%xmm1, 1008(%rsp)
.LBB0_260:
	cmpq	320(%rsp), %rax
	movq	144(%rsp), %r8
	jae	.LBB0_262
	movdqu	(%rbx,%rax), %xmm1
	movdqa	%xmm1, 1136(%rsp)
.LBB0_263:
	movq	224(%rsp), %rdx
	cmpq	320(%rsp), %rdx
	jae	.LBB0_265
	movdqu	(%rbx,%rdx), %xmm1
	movdqa	%xmm1, 1104(%rsp)
.LBB0_266:
	cmpq	320(%rsp), %rax
	jae	.LBB0_268
	movdqu	(%rbx,%rax), %xmm1
	movdqa	%xmm1, 1088(%rsp)
.LBB0_269:
	movq	224(%rsp), %rdx
	cmpq	320(%rsp), %rdx
	jae	.LBB0_271
	movdqu	(%rbx,%rdx), %xmm1
	movdqa	%xmm1, 1040(%rsp)
.LBB0_272:
	movq	176(%rsp), %rdx
	cmpq	320(%rsp), %rdx
	jae	.LBB0_274
	movdqu	(%rbx,%rdx), %xmm1
	movdqa	%xmm1, 960(%rsp)
.LBB0_275:
	cmpq	320(%rsp), %r8
	jae	.LBB0_277
	movdqu	(%rbx,%r8), %xmm1
	movdqa	%xmm1, 992(%rsp)
.LBB0_278:
	cmpq	320(%rsp), %rdx
	jae	.LBB0_280
	movdqu	(%rbx,%rdx), %xmm1
	movdqa	%xmm1, 944(%rsp)
.LBB0_281:
	movdqa	432(%rsp), %xmm1
	pminub	%xmm8, %xmm1
	movdqa	%xmm1, 432(%rsp)
	movdqa	256(%rsp), %xmm1
	pmaxub	%xmm9, %xmm1
	movdqa	%xmm1, 256(%rsp)
	movdqa	464(%rsp), %xmm7
	pminub	%xmm10, %xmm7
	movdqa	%xmm7, 464(%rsp)
	pmaxub	%xmm11, %xmm0
	movdqa	416(%rsp), %xmm5
	pminub	592(%rsp), %xmm5
	movdqa	%xmm5, 416(%rsp)
	movdqa	384(%rsp), %xmm4
	pminub	608(%rsp), %xmm4
	movdqa	%xmm4, 384(%rsp)
	movdqa	272(%rsp), %xmm1
	pmaxub	784(%rsp), %xmm1
	movdqa	%xmm1, 272(%rsp)
	movdqa	512(%rsp), %xmm11
	pminub	736(%rsp), %xmm11
	movdqa	480(%rsp), %xmm8
	pmaxub	880(%rsp), %xmm8
	movdqa	528(%rsp), %xmm10
	pminub	800(%rsp), %xmm10
	cmpq	320(%rsp), %r8
	jae	.LBB0_283
	movdqu	(%rbx,%r8), %xmm1
	movdqa	%xmm1, 880(%rsp)
.LBB0_284:
	movdqa	624(%rsp), %xmm9
	movdqa	496(%rsp), %xmm15
	pmaxub	768(%rsp), %xmm3
	movdqa	432(%rsp), %xmm13
	pmaxub	464(%rsp), %xmm13
	movdqa	256(%rsp), %xmm4
	pminub	%xmm0, %xmm4
	movdqa	448(%rsp), %xmm5
	pmaxub	704(%rsp), %xmm5
	movdqa	%xmm5, 448(%rsp)
	movdqa	416(%rsp), %xmm1
	pmaxub	656(%rsp), %xmm1
	movdqa	%xmm1, 592(%rsp)
	pminub	%xmm14, %xmm9
	movdqa	384(%rsp), %xmm1
	pmaxub	%xmm11, %xmm1
	movdqa	%xmm1, 768(%rsp)
	pmaxub	848(%rsp), %xmm2
	movdqa	272(%rsp), %xmm1
	pminub	%xmm8, %xmm1
	movdqa	%xmm1, 144(%rsp)
	movdqa	688(%rsp), %xmm14
	pminub	928(%rsp), %xmm14
	movdqa	%xmm10, %xmm1
	pmaxub	576(%rsp), %xmm1
	movdqa	%xmm1, 736(%rsp)
	movdqa	672(%rsp), %xmm7
	pmaxub	912(%rsp), %xmm7
	movdqa	544(%rsp), %xmm5
	pminub	1600(%rsp), %xmm5
	movdqa	560(%rsp), %xmm12
	pmaxub	1568(%rsp), %xmm12
	movdqa	%xmm12, 560(%rsp)
	movdqa	%xmm9, %xmm1
	movdqa	%xmm14, 688(%rsp)
	pmaxub	%xmm14, %xmm1
	movdqa	%xmm1, 608(%rsp)
	movdqa	%xmm2, %xmm14
	movdqa	%xmm7, 672(%rsp)
	pminub	%xmm7, %xmm14
	movdqa	%xmm5, 544(%rsp)
	movdqa	640(%rsp), %xmm7
	pmaxub	%xmm7, %xmm5
	movdqa	%xmm5, 800(%rsp)
	movq	192(%rsp), %r8
	cmpq	320(%rsp), %r8
	movdqa	%xmm2, 112(%rsp)
	jae	.LBB0_286
	movdqu	(%rbx,%r8), %xmm1
	movdqa	%xmm1, 784(%rsp)
.LBB0_287:
	movdqa	752(%rsp), %xmm12
	movdqa	432(%rsp), %xmm1
	pminub	464(%rsp), %xmm1
	movdqa	%xmm1, 432(%rsp)
	movdqa	416(%rsp), %xmm5
	pminub	656(%rsp), %xmm5
	movdqa	%xmm5, 416(%rsp)
	movdqa	%xmm4, %xmm1
	pminub	%xmm13, %xmm1
	movdqa	%xmm1, 656(%rsp)
	pmaxub	%xmm13, %xmm4
	movdqa	%xmm4, 224(%rsp)
	movdqa	%xmm3, %xmm4
	movdqa	%xmm3, %xmm1
	movdqa	592(%rsp), %xmm2
	pminub	%xmm2, %xmm1
	movdqa	%xmm1, 512(%rsp)
	pmaxub	%xmm2, %xmm4
	movdqa	384(%rsp), %xmm3
	pminub	%xmm11, %xmm3
	movdqa	%xmm3, 384(%rsp)
	pminub	576(%rsp), %xmm10
	movdqa	144(%rsp), %xmm1
	movdqa	%xmm1, %xmm2
	movdqa	768(%rsp), %xmm3
	pminub	%xmm3, %xmm2
	movdqa	%xmm2, 640(%rsp)
	pmaxub	%xmm3, %xmm1
	movdqa	%xmm1, 144(%rsp)
	movdqa	448(%rsp), %xmm5
	movdqa	%xmm5, %xmm1
	movdqa	736(%rsp), %xmm2
	pminub	%xmm2, %xmm1
	movdqa	%xmm1, 576(%rsp)
	pmaxub	%xmm2, %xmm5
	pminub	688(%rsp), %xmm9
	movdqa	544(%rsp), %xmm11
	pminub	%xmm7, %xmm11
	movdqa	%xmm14, %xmm1
	movdqa	608(%rsp), %xmm2
	pminub	%xmm2, %xmm1
	movdqa	%xmm1, 464(%rsp)
	pmaxub	%xmm2, %xmm14
	movdqa	%xmm14, 176(%rsp)
	movdqa	560(%rsp), %xmm7
	movdqa	%xmm7, %xmm1
	movdqa	800(%rsp), %xmm2
	pminub	%xmm2, %xmm1
	movdqa	%xmm1, 768(%rsp)
	pmaxub	%xmm2, %xmm7
	movdqa	896(%rsp), %xmm14
	pminub	1584(%rsp), %xmm14
	pmaxub	1536(%rsp), %xmm15
	movdqa	1552(%rsp), %xmm1
	pminub	1520(%rsp), %xmm1
	movdqa	864(%rsp), %xmm3
	pmaxub	1504(%rsp), %xmm3
	pminub	%xmm6, %xmm12
	movdqa	1472(%rsp), %xmm6
	pmaxub	1424(%rsp), %xmm6
	movdqa	%xmm14, %xmm2
	pminub	%xmm1, %xmm2
	movdqa	%xmm2, 592(%rsp)
	pmaxub	%xmm14, %xmm1
	movdqa	%xmm3, %xmm14
	movdqa	%xmm15, %xmm13
	pminub	%xmm3, %xmm13
	movdqa	%xmm12, %xmm2
	movdqa	1392(%rsp), %xmm3
	pminub	%xmm3, %xmm2
	movdqa	%xmm2, 704(%rsp)
	pmaxub	%xmm3, %xmm12
	movdqa	%xmm13, %xmm3
	pminub	%xmm1, %xmm3
	movdqa	%xmm3, 608(%rsp)
	pmaxub	%xmm1, %xmm13
	movdqa	%xmm6, %xmm3
	pminub	%xmm12, %xmm3
	pmaxub	%xmm6, %xmm12
	movq	240(%rsp), %rdx
	cmpq	320(%rsp), %rdx
	movdqa	%xmm13, 688(%rsp)
	movdqa	%xmm3, 736(%rsp)
	jae	.LBB0_289
	movdqu	(%rbx,%rdx), %xmm1
	movdqa	%xmm1, 800(%rsp)
.LBB0_290:
	movdqa	816(%rsp), %xmm2
	movdqa	256(%rsp), %xmm1
	pmaxub	%xmm0, %xmm1
	movdqa	%xmm1, 256(%rsp)
	movdqa	432(%rsp), %xmm0
	pmaxub	416(%rsp), %xmm0
	movdqa	%xmm0, 432(%rsp)
	movdqa	656(%rsp), %xmm0
	pmaxub	512(%rsp), %xmm0
	movdqa	%xmm0, 656(%rsp)
	movdqa	272(%rsp), %xmm0
	pmaxub	%xmm8, %xmm0
	movdqa	%xmm0, 272(%rsp)
	movdqa	384(%rsp), %xmm0
	pmaxub	%xmm10, %xmm0
	movdqa	%xmm0, 384(%rsp)
	movdqa	640(%rsp), %xmm0
	pmaxub	576(%rsp), %xmm0
	movdqa	%xmm0, 640(%rsp)
	movdqa	112(%rsp), %xmm0
	pmaxub	672(%rsp), %xmm0
	movdqa	%xmm0, 112(%rsp)
	pmaxub	%xmm11, %xmm9
	pmaxub	%xmm14, %xmm15
	movdqa	592(%rsp), %xmm0
	pmaxub	704(%rsp), %xmm0
	movdqa	%xmm0, 592(%rsp)
	movdqa	224(%rsp), %xmm0
	pminub	%xmm4, %xmm0
	movdqa	%xmm0, 528(%rsp)
	movdqa	1488(%rsp), %xmm0
	pminub	1440(%rsp), %xmm0
	movdqa	144(%rsp), %xmm1
	pminub	%xmm5, %xmm1
	movdqa	%xmm1, 512(%rsp)
	movdqa	1456(%rsp), %xmm1
	pmaxub	1376(%rsp), %xmm1
	movdqa	464(%rsp), %xmm11
	movdqa	%xmm11, %xmm6
	pmaxub	768(%rsp), %xmm6
	movdqa	%xmm6, 848(%rsp)
	movdqa	1408(%rsp), %xmm6
	pminub	1360(%rsp), %xmm6
	movdqa	176(%rsp), %xmm8
	pminub	%xmm7, %xmm8
	movdqa	%xmm8, 480(%rsp)
	movdqa	720(%rsp), %xmm8
	pmaxub	1328(%rsp), %xmm8
	movdqa	608(%rsp), %xmm14
	movdqa	%xmm14, %xmm10
	pmaxub	%xmm3, %xmm10
	movdqa	%xmm10, 704(%rsp)
	pminub	1264(%rsp), %xmm2
	pminub	%xmm12, %xmm13
	movdqa	%xmm13, 576(%rsp)
	movdqa	1312(%rsp), %xmm10
	pmaxub	1216(%rsp), %xmm10
	movdqa	%xmm0, %xmm13
	pminub	%xmm6, %xmm13
	pmaxub	%xmm0, %xmm6
	movdqa	%xmm1, %xmm0
	pminub	%xmm8, %xmm0
	pmaxub	%xmm1, %xmm8
	movdqa	%xmm2, %xmm3
	movdqa	1200(%rsp), %xmm1
	pminub	%xmm1, %xmm3
	pmaxub	%xmm1, %xmm2
	movdqa	%xmm0, %xmm1
	pminub	%xmm6, %xmm1
	pmaxub	%xmm6, %xmm0
	movdqa	%xmm10, %xmm6
	pminub	%xmm2, %xmm6
	pmaxub	%xmm10, %xmm2
	pminub	%xmm0, %xmm2
	movdqa	%xmm13, 416(%rsp)
	movdqa	%xmm3, 864(%rsp)
	pmaxub	%xmm3, %xmm13
	movdqa	%xmm13, 912(%rsp)
	movdqa	%xmm1, %xmm0
	movdqa	%xmm6, 928(%rsp)
	pmaxub	%xmm6, %xmm0
	movdqa	%xmm0, 896(%rsp)
	cmpq	320(%rsp), %r8
	jae	.LBB0_292
	movdqu	(%rbx,%r8), %xmm0
.LBB0_293:
	movdqa	%xmm0, 672(%rsp)
	movdqa	224(%rsp), %xmm0
	pmaxub	%xmm4, %xmm0
	movdqa	%xmm0, 224(%rsp)
	movdqa	528(%rsp), %xmm0
	pmaxub	432(%rsp), %xmm0
	movdqa	%xmm0, 528(%rsp)
	movdqa	256(%rsp), %xmm4
	movdqa	%xmm4, %xmm0
	movdqa	656(%rsp), %xmm6
	pminub	%xmm6, %xmm0
	movdqa	%xmm0, 544(%rsp)
	pmaxub	%xmm6, %xmm4
	movdqa	144(%rsp), %xmm10
	pmaxub	%xmm5, %xmm10
	movdqa	512(%rsp), %xmm0
	pmaxub	384(%rsp), %xmm0
	movdqa	%xmm0, 512(%rsp)
	movdqa	272(%rsp), %xmm13
	movdqa	%xmm13, %xmm0
	movdqa	640(%rsp), %xmm3
	pminub	%xmm3, %xmm0
	movdqa	%xmm0, 384(%rsp)
	pmaxub	%xmm3, %xmm13
	pminub	768(%rsp), %xmm11
	movdqa	176(%rsp), %xmm0
	pmaxub	%xmm7, %xmm0
	movdqa	%xmm0, 176(%rsp)
	movdqa	480(%rsp), %xmm0
	movdqa	%xmm0, %xmm3
	pminub	%xmm9, %xmm3
	movdqa	%xmm3, 624(%rsp)
	pmaxub	%xmm9, %xmm0
	movdqa	%xmm0, 480(%rsp)
	movdqa	112(%rsp), %xmm3
	movdqa	%xmm3, %xmm0
	movdqa	848(%rsp), %xmm5
	pminub	%xmm5, %xmm0
	movdqa	%xmm0, 448(%rsp)
	pmaxub	%xmm5, %xmm3
	pminub	736(%rsp), %xmm14
	movdqa	688(%rsp), %xmm0
	pmaxub	%xmm12, %xmm0
	movdqa	%xmm0, 688(%rsp)
	movdqa	576(%rsp), %xmm0
	movdqa	%xmm0, %xmm6
	movdqa	592(%rsp), %xmm5
	pminub	%xmm5, %xmm6
	movdqa	%xmm6, 752(%rsp)
	pmaxub	%xmm5, %xmm0
	movdqa	%xmm0, 576(%rsp)
	movdqa	%xmm15, %xmm0
	movdqa	704(%rsp), %xmm5
	pminub	%xmm5, %xmm0
	movdqa	%xmm0, 560(%rsp)
	pmaxub	%xmm5, %xmm15
	movdqa	%xmm15, 496(%rsp)
	pminub	928(%rsp), %xmm1
	movdqa	%xmm1, 192(%rsp)
	movdqa	%xmm2, %xmm0
	movdqa	912(%rsp), %xmm1
	pminub	%xmm1, %xmm0
	movdqa	%xmm0, 768(%rsp)
	pmaxub	%xmm1, %xmm2
	pminub	896(%rsp), %xmm8
	movdqa	1344(%rsp), %xmm0
	pminub	1296(%rsp), %xmm0
	movdqa	1280(%rsp), %xmm1
	pmaxub	1232(%rsp), %xmm1
	movdqa	1248(%rsp), %xmm5
	pminub	1168(%rsp), %xmm5
	movdqa	1184(%rsp), %xmm6
	pmaxub	1120(%rsp), %xmm6
	movdqa	1152(%rsp), %xmm7
	pminub	1056(%rsp), %xmm7
	movdqa	1072(%rsp), %xmm9
	pmaxub	1024(%rsp), %xmm9
	movdqa	%xmm0, %xmm12
	pminub	%xmm5, %xmm12
	pmaxub	%xmm0, %xmm5
	movdqa	%xmm1, %xmm0
	pminub	%xmm6, %xmm0
	pmaxub	%xmm1, %xmm6
	movdqa	%xmm7, %xmm15
	movdqa	1008(%rsp), %xmm1
	pminub	%xmm1, %xmm15
	pmaxub	%xmm1, %xmm7
	movdqa	%xmm0, %xmm1
	pminub	%xmm5, %xmm1
	pmaxub	%xmm5, %xmm0
	movdqa	%xmm9, %xmm5
	pminub	%xmm7, %xmm5
	pmaxub	%xmm9, %xmm7
	pminub	%xmm0, %xmm7
	movdqa	%xmm1, %xmm0
	pminub	%xmm5, %xmm0
	movdqa	%xmm0, 432(%rsp)
	pmaxub	%xmm1, %xmm5
	movdqa	%xmm12, 640(%rsp)
	movdqa	%xmm15, 736(%rsp)
	pmaxub	%xmm15, %xmm12
	pminub	%xmm6, %xmm5
	movdqa	%xmm5, 656(%rsp)
	movdqa	%xmm7, %xmm0
	pminub	%xmm12, %xmm0
	movdqa	%xmm0, 848(%rsp)
	pmaxub	%xmm7, %xmm12
	movdqa	%xmm12, 704(%rsp)
	movq	240(%rsp), %rdx
	cmpq	320(%rsp), %rdx
	jae	.LBB0_295
	movdqu	(%rbx,%rdx), %xmm0
.LBB0_296:
	movdqa	784(%rsp), %xmm5
	movdqa	416(%rsp), %xmm15
	movdqa	672(%rsp), %xmm1
	pmaxub	%xmm0, %xmm1
	movdqa	%xmm1, 672(%rsp)
	movdqa	544(%rsp), %xmm0
	pmaxub	528(%rsp), %xmm0
	movdqa	%xmm0, 544(%rsp)
	movdqa	%xmm4, %xmm1
	movdqa	224(%rsp), %xmm0
	pminub	%xmm0, %xmm1
	movdqa	%xmm1, 528(%rsp)
	pmaxub	%xmm0, %xmm4
	movdqa	%xmm4, 256(%rsp)
	movdqa	384(%rsp), %xmm0
	movdqa	%xmm0, %xmm4
	movdqa	512(%rsp), %xmm1
	pminub	%xmm1, %xmm4
	movdqa	%xmm4, 592(%rsp)
	pmaxub	%xmm1, %xmm0
	movdqa	%xmm0, 384(%rsp)
	movdqa	%xmm13, %xmm0
	pminub	%xmm10, %xmm0
	movdqa	%xmm0, 240(%rsp)
	pmaxub	%xmm10, %xmm13
	movdqa	%xmm13, 272(%rsp)
	pmaxub	624(%rsp), %xmm11
	movdqa	448(%rsp), %xmm0
	movdqa	%xmm0, %xmm4
	movdqa	480(%rsp), %xmm1
	pminub	%xmm1, %xmm4
	movdqa	%xmm4, 512(%rsp)
	pmaxub	%xmm1, %xmm0
	movdqa	%xmm0, 448(%rsp)
	movdqa	%xmm3, %xmm6
	movdqa	%xmm3, %xmm1
	movdqa	176(%rsp), %xmm0
	pminub	%xmm0, %xmm1
	movdqa	%xmm1, 144(%rsp)
	pmaxub	%xmm0, %xmm6
	movdqa	%xmm14, %xmm13
	movdqa	752(%rsp), %xmm0
	pminub	%xmm0, %xmm14
	pmaxub	%xmm0, %xmm13
	movdqa	560(%rsp), %xmm0
	movdqa	%xmm0, %xmm9
	movdqa	576(%rsp), %xmm1
	pminub	%xmm1, %xmm9
	pmaxub	%xmm1, %xmm0
	movdqa	%xmm0, 560(%rsp)
	movdqa	496(%rsp), %xmm12
	pminub	688(%rsp), %xmm12
	pminub	864(%rsp), %xmm15
	movdqa	192(%rsp), %xmm0
	movdqa	%xmm0, %xmm7
	movdqa	768(%rsp), %xmm1
	pminub	%xmm1, %xmm7
	pmaxub	%xmm1, %xmm0
	movdqa	%xmm0, 192(%rsp)
	movdqa	%xmm8, %xmm0
	pminub	%xmm2, %xmm0
	movdqa	%xmm0, 688(%rsp)
	pmaxub	%xmm2, %xmm8
	movdqa	640(%rsp), %xmm0
	pminub	736(%rsp), %xmm0
	movdqa	%xmm0, 640(%rsp)
	movdqa	432(%rsp), %xmm0
	movdqa	%xmm0, %xmm1
	movdqa	848(%rsp), %xmm2
	pminub	%xmm2, %xmm1
	movdqa	%xmm1, 224(%rsp)
	pmaxub	%xmm2, %xmm0
	movdqa	%xmm0, 432(%rsp)
	movdqa	656(%rsp), %xmm0
	pminub	704(%rsp), %xmm0
	movdqa	%xmm0, 656(%rsp)
	movdqa	1136(%rsp), %xmm0
	pminub	1104(%rsp), %xmm0
	movdqa	1088(%rsp), %xmm1
	pmaxub	1040(%rsp), %xmm1
	movdqa	960(%rsp), %xmm3
	pminub	992(%rsp), %xmm3
	movdqa	944(%rsp), %xmm4
	pmaxub	880(%rsp), %xmm4
	pminub	%xmm1, %xmm4
	pminub	800(%rsp), %xmm5
	movdqa	%xmm0, %xmm10
	pminub	%xmm3, %xmm10
	pmaxub	%xmm0, %xmm3
	movq	208(%rsp), %rdx
	cmpq	320(%rsp), %rdx
	movdqa	%xmm6, 112(%rsp)
	movdqa	%xmm12, 496(%rsp)
	movdqa	%xmm8, 720(%rsp)
	jae	.LBB0_298
	movq	208(%rsp), %rdx
	movdqu	(%rbx,%rdx), %xmm0
.LBB0_299:
	movdqa	%xmm5, %xmm1
	pminub	%xmm0, %xmm1
	pmaxub	%xmm0, %xmm5
	movdqa	%xmm4, %xmm0
	pminub	%xmm3, %xmm0
	pmaxub	%xmm3, %xmm4
	movdqa	672(%rsp), %xmm2
	movdqa	%xmm2, %xmm3
	pminub	%xmm5, %xmm3
	pminub	%xmm0, %xmm3
	pmaxub	%xmm2, %xmm5
	pminub	%xmm4, %xmm5
	movdqa	%xmm10, %xmm12
	pminub	%xmm1, %xmm12
	pmaxub	%xmm10, %xmm1
	pminub	%xmm5, %xmm1
	movdqa	%xmm3, %xmm2
	pminub	%xmm1, %xmm2
	pmaxub	%xmm3, %xmm1
	movdqa	%xmm15, %xmm3
	movdqa	544(%rsp), %xmm0
	pminub	%xmm0, %xmm3
	movdqa	%xmm3, 176(%rsp)
	pmaxub	%xmm0, %xmm15
	movdqa	%xmm15, 416(%rsp)
	movdqa	%xmm14, %xmm10
	movdqa	592(%rsp), %xmm0
	pminub	%xmm0, %xmm10
	pmaxub	%xmm0, %xmm14
	movdqa	%xmm11, %xmm3
	movdqa	640(%rsp), %xmm0
	pminub	%xmm0, %xmm3
	movdqa	%xmm3, 592(%rsp)
	pmaxub	%xmm0, %xmm11
	movdqa	%xmm11, 464(%rsp)
	movdqa	%xmm7, %xmm3
	movdqa	528(%rsp), %xmm0
	pminub	%xmm0, %xmm3
	movdqa	%xmm3, 544(%rsp)
	pmaxub	%xmm0, %xmm7
	movdqa	%xmm13, %xmm3
	movdqa	512(%rsp), %xmm0
	pminub	%xmm0, %xmm3
	movdqa	%xmm3, 576(%rsp)
	pmaxub	%xmm0, %xmm13
	movdqa	384(%rsp), %xmm0
	movdqa	%xmm0, %xmm8
	pminub	%xmm12, %xmm8
	pmaxub	%xmm0, %xmm12
	movdqa	224(%rsp), %xmm5
	movdqa	%xmm5, %xmm3
	movdqa	192(%rsp), %xmm0
	pminub	%xmm0, %xmm3
	movdqa	%xmm3, 480(%rsp)
	pmaxub	%xmm0, %xmm5
	movdqa	%xmm9, %xmm3
	movdqa	448(%rsp), %xmm0
	pminub	%xmm0, %xmm3
	movdqa	%xmm3, 224(%rsp)
	pmaxub	%xmm0, %xmm9
	movdqa	%xmm9, 208(%rsp)
	movdqa	240(%rsp), %xmm4
	movdqa	%xmm4, %xmm0
	movdqa	256(%rsp), %xmm6
	pminub	%xmm6, %xmm0
	movdqa	%xmm0, 672(%rsp)
	pmaxub	%xmm6, %xmm4
	movdqa	432(%rsp), %xmm9
	movdqa	%xmm14, %xmm11
	movdqa	%xmm9, %xmm3
	movdqa	688(%rsp), %xmm0
	pminub	%xmm0, %xmm3
	movdqa	%xmm3, 240(%rsp)
	pmaxub	%xmm0, %xmm9
	movdqa	560(%rsp), %xmm0
	movdqa	%xmm0, %xmm3
	pminub	%xmm2, %xmm3
	movdqa	%xmm3, 448(%rsp)
	pmaxub	%xmm0, %xmm2
	movdqa	%xmm2, 384(%rsp)
	movdqa	%xmm13, %xmm0
	movdqa	144(%rsp), %xmm14
	movdqa	%xmm14, %xmm2
	movdqa	272(%rsp), %xmm13
	pminub	%xmm13, %xmm2
	movdqa	%xmm2, 256(%rsp)
	pmaxub	%xmm13, %xmm14
	movdqa	720(%rsp), %xmm13
	movdqa	%xmm13, %xmm2
	movdqa	656(%rsp), %xmm15
	pminub	%xmm15, %xmm2
	movdqa	%xmm2, 560(%rsp)
	pmaxub	%xmm15, %xmm13
	movdqa	496(%rsp), %xmm15
	movdqa	%xmm15, %xmm6
	pminub	%xmm1, %xmm6
	pmaxub	%xmm15, %xmm1
	pminub	%xmm13, %xmm1
	movdqa	176(%rsp), %xmm2
	movdqa	%xmm2, %xmm13
	pminub	%xmm10, %xmm13
	pmaxub	%xmm2, %xmm10
	movdqa	%xmm10, 720(%rsp)
	movdqa	416(%rsp), %xmm2
	movdqa	%xmm2, %xmm15
	pminub	%xmm11, %xmm15
	pmaxub	%xmm2, %xmm11
	movdqa	%xmm11, 176(%rsp)
	movdqa	592(%rsp), %xmm10
	movdqa	%xmm10, %xmm3
	movdqa	544(%rsp), %xmm2
	pminub	%xmm2, %xmm3
	pmaxub	%xmm13, %xmm3
	movdqa	%xmm3, 272(%rsp)
	pmaxub	%xmm10, %xmm2
	movdqa	%xmm2, %xmm10
	movdqa	464(%rsp), %xmm2
	movdqa	%xmm2, %xmm13
	pminub	%xmm7, %xmm13
	pmaxub	%xmm2, %xmm7
	movdqa	576(%rsp), %xmm3
	movdqa	%xmm3, %xmm2
	pminub	%xmm8, %xmm2
	movdqa	%xmm2, 144(%rsp)
	pmaxub	%xmm3, %xmm8
	movdqa	%xmm8, 544(%rsp)
	movdqa	%xmm0, %xmm11
	pminub	%xmm12, %xmm11
	pmaxub	%xmm0, %xmm12
	movdqa	%xmm12, 416(%rsp)
	movdqa	480(%rsp), %xmm3
	movdqa	%xmm3, %xmm2
	movdqa	224(%rsp), %xmm0
	pminub	%xmm0, %xmm2
	movdqa	%xmm2, 192(%rsp)
	pmaxub	%xmm3, %xmm0
	movdqa	%xmm0, 224(%rsp)
	movdqa	%xmm5, %xmm2
	movdqa	208(%rsp), %xmm0
	pminub	%xmm0, %xmm2
	pmaxub	%xmm5, %xmm0
	movdqa	%xmm0, 208(%rsp)
	movdqa	672(%rsp), %xmm3
	movdqa	%xmm3, %xmm0
	movdqa	240(%rsp), %xmm5
	pminub	%xmm5, %xmm0
	movdqa	%xmm0, 432(%rsp)
	pmaxub	%xmm3, %xmm5
	movdqa	%xmm5, 240(%rsp)
	movdqa	%xmm4, %xmm3
	pminub	%xmm9, %xmm3
	pmaxub	%xmm4, %xmm9
	movdqa	448(%rsp), %xmm5
	movdqa	%xmm5, %xmm4
	movdqa	256(%rsp), %xmm8
	pminub	%xmm8, %xmm4
	movdqa	%xmm4, 464(%rsp)
	pmaxub	%xmm5, %xmm8
	movdqa	384(%rsp), %xmm0
	movdqa	%xmm0, %xmm5
	pminub	%xmm14, %xmm5
	pmaxub	%xmm0, %xmm14
	pminub	%xmm9, %xmm14
	movdqa	560(%rsp), %xmm4
	movdqa	%xmm4, %xmm0
	pminub	%xmm6, %xmm0
	movdqa	%xmm0, 496(%rsp)
	pmaxub	%xmm4, %xmm6
	movdqa	%xmm6, 256(%rsp)
	movdqa	%xmm15, %xmm0
	movdqa	720(%rsp), %xmm4
	pminub	%xmm4, %xmm0
	pmaxub	%xmm4, %xmm15
	movdqa	%xmm13, %xmm4
	movdqa	%xmm13, %xmm6
	pminub	%xmm10, %xmm6
	pmaxub	%xmm0, %xmm6
	movdqa	%xmm6, 384(%rsp)
	pmaxub	%xmm10, %xmm4
	movdqa	%xmm4, %xmm10
	movdqa	%xmm11, %xmm0
	movdqa	544(%rsp), %xmm4
	pminub	%xmm4, %xmm0
	pmaxub	%xmm4, %xmm11
	movdqa	%xmm2, %xmm12
	movdqa	224(%rsp), %xmm4
	pminub	%xmm4, %xmm12
	pmaxub	%xmm4, %xmm2
	movdqa	%xmm3, %xmm4
	movdqa	240(%rsp), %xmm6
	pminub	%xmm6, %xmm4
	pmaxub	%xmm6, %xmm3
	movdqa	%xmm3, 448(%rsp)
	movdqa	%xmm5, %xmm9
	pminub	%xmm8, %xmm9
	pmaxub	%xmm8, %xmm5
	movdqa	%xmm1, %xmm6
	movdqa	256(%rsp), %xmm3
	pminub	%xmm3, %xmm6
	movdqa	%xmm6, 240(%rsp)
	pmaxub	%xmm1, %xmm3
	movdqa	%xmm3, 256(%rsp)
	movdqa	%xmm15, %xmm8
	pminub	%xmm10, %xmm8
	pmaxub	272(%rsp), %xmm8
	pmaxub	%xmm15, %xmm10
	movdqa	176(%rsp), %xmm1
	movdqa	%xmm1, %xmm13
	pminub	%xmm7, %xmm13
	pmaxub	%xmm1, %xmm7
	movdqa	144(%rsp), %xmm3
	movdqa	%xmm3, %xmm6
	movdqa	192(%rsp), %xmm1
	pminub	%xmm1, %xmm6
	movdqa	%xmm6, 272(%rsp)
	pmaxub	%xmm3, %xmm1
	movdqa	%xmm1, 192(%rsp)
	movdqa	%xmm0, %xmm1
	pminub	%xmm12, %xmm1
	movdqa	%xmm1, 176(%rsp)
	pmaxub	%xmm0, %xmm12
	movdqa	%xmm11, %xmm0
	pminub	%xmm2, %xmm0
	pmaxub	%xmm11, %xmm2
	movdqa	%xmm2, 144(%rsp)
	movdqa	416(%rsp), %xmm2
	movdqa	%xmm2, %xmm6
	movdqa	208(%rsp), %xmm1
	pminub	%xmm1, %xmm6
	pmaxub	%xmm2, %xmm1
	pminub	%xmm7, %xmm1
	movdqa	%xmm1, 208(%rsp)
	movdqa	432(%rsp), %xmm2
	movdqa	%xmm2, %xmm1
	movdqa	464(%rsp), %xmm3
	pminub	%xmm3, %xmm1
	movdqa	%xmm1, 224(%rsp)
	pmaxub	%xmm2, %xmm3
	movdqa	%xmm4, %xmm1
	pminub	%xmm9, %xmm1
	movdqa	%xmm1, 416(%rsp)
	pmaxub	%xmm4, %xmm9
	movdqa	448(%rsp), %xmm1
	movdqa	%xmm1, %xmm15
	pminub	%xmm5, %xmm15
	pmaxub	%xmm1, %xmm5
	movdqa	496(%rsp), %xmm4
	movdqa	%xmm4, %xmm2
	movdqa	112(%rsp), %xmm1
	pminub	%xmm1, %xmm2
	movdqa	%xmm2, 432(%rsp)
	pmaxub	%xmm1, %xmm4
	pminub	256(%rsp), %xmm4
	movdqa	%xmm4, %xmm1
	movdqa	%xmm13, %xmm7
	movdqa	384(%rsp), %xmm2
	pminub	%xmm2, %xmm7
	pmaxub	%xmm8, %xmm7
	pmaxub	%xmm2, %xmm13
	movdqa	%xmm0, %xmm11
	movdqa	192(%rsp), %xmm2
	pminub	%xmm2, %xmm11
	pmaxub	%xmm2, %xmm0
	movdqa	%xmm6, %xmm4
	pminub	%xmm12, %xmm4
	pmaxub	%xmm12, %xmm6
	movdqa	%xmm15, %xmm2
	pminub	%xmm3, %xmm2
	pmaxub	%xmm3, %xmm15
	movdqa	%xmm14, %xmm8
	pminub	%xmm9, %xmm8
	pmaxub	%xmm14, %xmm9
	movdqa	%xmm13, %xmm3
	pminub	%xmm10, %xmm3
	pmaxub	%xmm10, %xmm13
	movdqa	176(%rsp), %xmm10
	movdqa	%xmm10, %xmm12
	pminub	%xmm11, %xmm12
	pmaxub	%xmm3, %xmm12
	pmaxub	%xmm10, %xmm11
	movdqa	%xmm4, %xmm3
	pminub	%xmm0, %xmm3
	pmaxub	%xmm0, %xmm4
	movdqa	%xmm6, %xmm14
	movdqa	144(%rsp), %xmm0
	pminub	%xmm0, %xmm14
	pmaxub	%xmm0, %xmm6
	movdqa	416(%rsp), %xmm10
	movdqa	%xmm10, %xmm0
	pminub	%xmm2, %xmm0
	movdqa	%xmm0, 192(%rsp)
	pmaxub	%xmm10, %xmm2
	movdqa	%xmm8, %xmm0
	pminub	%xmm15, %xmm0
	movdqa	%xmm0, 256(%rsp)
	pmaxub	%xmm15, %xmm8
	movdqa	%xmm9, %xmm0
	pminub	%xmm5, %xmm0
	pmaxub	%xmm5, %xmm9
	movdqa	240(%rsp), %xmm10
	movdqa	%xmm10, %xmm5
	pminub	%xmm1, %xmm5
	pminub	%xmm0, %xmm5
	pmaxub	%xmm10, %xmm1
	pminub	%xmm9, %xmm1
	movdqa	%xmm7, %xmm0
	pminub	%xmm4, %xmm0
	pmaxub	272(%rsp), %xmm0
	pmaxub	%xmm7, %xmm4
	movdqa	%xmm13, %xmm15
	pminub	%xmm11, %xmm15
	pmaxub	%xmm0, %xmm15
	pmaxub	%xmm13, %xmm11
	movdqa	208(%rsp), %xmm0
	movdqa	%xmm0, %xmm10
	pminub	%xmm3, %xmm10
	pmaxub	%xmm0, %xmm3
	movdqa	%xmm8, %xmm9
	movdqa	432(%rsp), %xmm0
	pminub	%xmm0, %xmm9
	pmaxub	%xmm0, %xmm8
	pminub	%xmm1, %xmm8
	movdqa	%xmm10, %xmm0
	pminub	%xmm12, %xmm0
	pmaxub	%xmm12, %xmm10
	movdqa	%xmm11, %xmm1
	pminub	%xmm4, %xmm1
	pmaxub	%xmm4, %xmm11
	movdqa	%xmm3, %xmm4
	pminub	%xmm14, %xmm4
	pmaxub	%xmm14, %xmm3
	movdqa	%xmm2, %xmm12
	pminub	%xmm9, %xmm12
	pmaxub	%xmm2, %xmm9
	movdqa	256(%rsp), %xmm7
	movdqa	%xmm7, %xmm2
	pminub	%xmm5, %xmm2
	pmaxub	%xmm7, %xmm5
	movdqa	%xmm10, %xmm7
	pminub	%xmm1, %xmm7
	pmaxub	192(%rsp), %xmm7
	pmaxub	%xmm10, %xmm1
	pmaxub	%xmm12, %xmm1
	movdqa	%xmm4, %xmm10
	pminub	%xmm11, %xmm10
	pmaxub	%xmm11, %xmm4
	movdqa	%xmm3, %xmm11
	pminub	%xmm6, %xmm11
	pmaxub	%xmm6, %xmm3
	movdqa	%xmm2, %xmm12
	pminub	%xmm9, %xmm12
	pminub	%xmm10, %xmm12
	movdqa	%xmm0, %xmm10
	pminub	%xmm15, %xmm10
	pmaxub	%xmm10, %xmm12
	pmaxub	%xmm9, %xmm2
	pminub	%xmm4, %xmm2
	movdqa	%xmm5, %xmm4
	pminub	%xmm8, %xmm4
	pminub	%xmm11, %xmm4
	pminub	%xmm7, %xmm4
	pmaxub	%xmm12, %xmm4
	pmaxub	%xmm8, %xmm5
	pminub	%xmm3, %xmm5
	pminub	%xmm1, %xmm5
	pmaxub	224(%rsp), %xmm0
	pmaxub	%xmm15, %xmm0
	pmaxub	%xmm2, %xmm0
	pminub	%xmm5, %xmm0
	pmaxub	%xmm4, %xmm0
	cmpq	984(%rsp), %rax
	jae	.LBB0_301
	movdqu	%xmm0, (%rcx,%rax)
.LBB0_302:
	movq	840(%rsp), %r8
	incq	%r8
	movq	%r8, 840(%rsp)
	cmpq	%r14, %r8
	jne	.LBB0_26
	jmp	.LBB0_303
.LBB0_28:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	%rax, %rdx
	movq	%rax, 8(%rsp)
	callq	ouro.sixteen.i8
	movq	8(%rsp), %rax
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
	movq	224(%rsp), %rdx
	movq	%rax, 8(%rsp)
	callq	ouro.sixteen.i8
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	224(%rsp), %rdx
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, %xmm8
	jmp	.LBB0_32
.LBB0_34:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	%rax, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm8, 16(%rsp)
	callq	ouro.sixteen.i8
	movdqa	16(%rsp), %xmm8
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	224(%rsp), %rdx
	movq	1776(%rsp), %rdi
	jmp	.LBB0_35
.LBB0_37:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	224(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm8, 16(%rsp)
	callq	ouro.sixteen.i8
	movdqa	16(%rsp), %xmm8
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, %xmm9
	jmp	.LBB0_38
.LBB0_40:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	callq	ouro.sixteen.i8
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	jmp	.LBB0_41
.LBB0_43:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	144(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	callq	ouro.sixteen.i8
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, %xmm10
	jmp	.LBB0_44
.LBB0_46:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	callq	ouro.sixteen.i8
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	jmp	.LBB0_47
.LBB0_49:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	%r8, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	callq	ouro.sixteen.i8
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, %xmm11
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_50
.LBB0_52:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 416(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_53
.LBB0_55:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	%r8, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movq	240(%rsp), %r8
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 592(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_56
.LBB0_58:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movq	240(%rsp), %r8
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, %xmm3
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_59
.LBB0_61:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	%r8, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 768(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_62
.LBB0_64:
	movq	%r11, %rdi
	movq	1768(%rsp), %rsi
	movq	208(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 656(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_65
.LBB0_67:
	movq	1784(%rsp), %rsi
	movq	%rax, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 384(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_68
.LBB0_70:
	movq	1784(%rsp), %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 608(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_71
.LBB0_73:
	movq	1784(%rsp), %rsi
	movq	%rax, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 272(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_74
.LBB0_76:
	movq	1784(%rsp), %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 784(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_77
.LBB0_79:
	movq	1784(%rsp), %rsi
	movq	176(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	176(%rsp), %rdx
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 512(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_80
.LBB0_82:
	movq	1784(%rsp), %rsi
	movq	144(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	176(%rsp), %rdx
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 736(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_83
.LBB0_85:
	movq	1784(%rsp), %rsi
	movq	176(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 480(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_86
.LBB0_88:
	movq	1784(%rsp), %rsi
	movq	144(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	192(%rsp), %rdx
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 880(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_89
.LBB0_91:
	movq	1784(%rsp), %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 528(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_92
.LBB0_94:
	movq	1784(%rsp), %rsi
	movq	%r8, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 800(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_95
.LBB0_97:
	movq	1784(%rsp), %rsi
	movq	%r8, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 448(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_98
.LBB0_100:
	movq	1784(%rsp), %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 704(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_101
.LBB0_103:
	movq	1784(%rsp), %rsi
	movq	208(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 576(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_104
.LBB0_106:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	%rax, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 624(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_107
.LBB0_109:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	callq	ouro.sixteen.i8
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, %xmm14
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_110
.LBB0_112:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	%rax, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, %xmm2
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_113
.LBB0_115:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 848(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_116
.LBB0_118:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	176(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	176(%rsp), %rdx
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 688(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_119
.LBB0_121:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	144(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	176(%rsp), %rdx
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 928(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_122
.LBB0_124:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	176(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 672(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_125
.LBB0_127:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	144(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 912(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_128
.LBB0_130:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	%r8, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	192(%rsp), %r8
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 544(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_131
.LBB0_133:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	192(%rsp), %r8
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1600(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_134
.LBB0_136:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	%r8, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 560(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_137
.LBB0_139:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1568(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_140
.LBB0_142:
	movq	%rbp, %rdi
	movq	1800(%rsp), %rsi
	movq	208(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 640(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_143
.LBB0_145:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	%rax, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 896(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_146
.LBB0_148:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1584(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_149
.LBB0_151:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	%rax, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 496(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_152
.LBB0_154:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1536(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_155
.LBB0_157:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	176(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	176(%rsp), %rdx
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1552(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_158
.LBB0_160:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	144(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	176(%rsp), %rdx
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1520(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_161
.LBB0_163:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	176(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 864(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_164
.LBB0_166:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	144(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1504(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_167
.LBB0_169:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	%r8, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	192(%rsp), %r8
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 752(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_170
.LBB0_172:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	callq	ouro.sixteen.i8
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	192(%rsp), %r8
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, %xmm6
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_173
.LBB0_175:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	%r8, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1472(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_176
.LBB0_178:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1424(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_179
.LBB0_181:
	movq	%r13, %rdi
	movq	%r10, %rsi
	movq	208(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1392(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_182
.LBB0_184:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	%rax, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1488(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_185
.LBB0_187:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1440(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_188
.LBB0_190:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	%rax, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1456(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_191
.LBB0_193:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1376(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_194
.LBB0_196:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	176(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	176(%rsp), %rdx
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1408(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_197
.LBB0_199:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	144(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	176(%rsp), %rdx
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1360(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_200
.LBB0_202:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	176(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 720(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_203
.LBB0_205:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	144(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1328(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_206
.LBB0_208:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	%r8, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	192(%rsp), %r8
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 816(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_209
.LBB0_211:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	192(%rsp), %r8
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1264(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_212
.LBB0_214:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	%r8, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1312(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_215
.LBB0_217:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1216(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_218
.LBB0_220:
	movq	%r12, %rdi
	movq	%r9, %rsi
	movq	208(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1200(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_221
.LBB0_223:
	movq	%r15, %rdi
	movq	%rax, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1344(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_224
.LBB0_226:
	movq	%r15, %rdi
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1296(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_227
.LBB0_229:
	movq	%r15, %rdi
	movq	%rax, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1280(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_230
.LBB0_232:
	movq	%r15, %rdi
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1232(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_233
.LBB0_235:
	movq	%r15, %rdi
	movq	176(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	176(%rsp), %rdx
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1248(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_236
.LBB0_238:
	movq	%r15, %rdi
	movq	144(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	176(%rsp), %rdx
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1168(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_239
.LBB0_241:
	movq	%r15, %rdi
	movq	176(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1184(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_242
.LBB0_244:
	movq	%r15, %rdi
	movq	144(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1120(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_245
.LBB0_247:
	movq	%r15, %rdi
	movq	%r8, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	192(%rsp), %r8
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1152(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_248
.LBB0_250:
	movq	%r15, %rdi
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	192(%rsp), %r8
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1056(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_251
.LBB0_253:
	movq	%r15, %rdi
	movq	%r8, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1072(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_254
.LBB0_256:
	movq	%r15, %rdi
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1024(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_257
.LBB0_259:
	movq	%r15, %rdi
	movq	208(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1008(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_260
.LBB0_262:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	%rax, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1136(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_263
.LBB0_265:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1104(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_266
.LBB0_268:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	%rax, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1088(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_269
.LBB0_271:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 1040(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_272
.LBB0_274:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	176(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	176(%rsp), %rdx
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 960(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_275
.LBB0_277:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	144(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	176(%rsp), %rdx
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 992(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_278
.LBB0_280:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 16(%rsp)
	movdqa	%xmm9, 32(%rsp)
	movdqa	%xmm10, 64(%rsp)
	movdqa	%xmm11, 96(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	96(%rsp), %xmm11
	movdqa	64(%rsp), %xmm10
	movdqa	32(%rsp), %xmm9
	movdqa	16(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	144(%rsp), %r8
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 944(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_281
.LBB0_283:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	%r8, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm2, 112(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 480(%rsp)
	movdqa	%xmm10, 528(%rsp)
	movdqa	%xmm11, 512(%rsp)
	movdqa	%xmm14, 128(%rsp)
	movdqa	%xmm6, 160(%rsp)
	callq	ouro.sixteen.i8
	movdqa	160(%rsp), %xmm6
	movdqa	128(%rsp), %xmm14
	movdqa	512(%rsp), %xmm11
	movdqa	528(%rsp), %xmm10
	movdqa	480(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movdqa	112(%rsp), %xmm2
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 880(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_284
.LBB0_286:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	%r8, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm8, 480(%rsp)
	movdqa	%xmm9, 624(%rsp)
	movdqa	%xmm10, 528(%rsp)
	movdqa	%xmm11, 512(%rsp)
	movdqa	%xmm6, 160(%rsp)
	movdqa	%xmm4, 224(%rsp)
	movdqa	%xmm14, 176(%rsp)
	movdqa	%xmm13, 704(%rsp)
	callq	ouro.sixteen.i8
	movdqa	704(%rsp), %xmm13
	movdqa	176(%rsp), %xmm14
	movdqa	224(%rsp), %xmm4
	movdqa	160(%rsp), %xmm6
	movdqa	640(%rsp), %xmm7
	movdqa	512(%rsp), %xmm11
	movdqa	496(%rsp), %xmm15
	movdqa	528(%rsp), %xmm10
	movdqa	624(%rsp), %xmm9
	movdqa	480(%rsp), %xmm8
	movdqa	80(%rsp), %xmm3
	movq	192(%rsp), %r8
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 784(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_287
.LBB0_289:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm4, 80(%rsp)
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm5, 448(%rsp)
	movdqa	%xmm8, 480(%rsp)
	movdqa	%xmm9, 624(%rsp)
	movdqa	%xmm10, 528(%rsp)
	movdqa	%xmm15, 496(%rsp)
	movdqa	%xmm7, 560(%rsp)
	movdqa	%xmm11, 544(%rsp)
	movdqa	%xmm12, 752(%rsp)
	movdqa	%xmm14, 864(%rsp)
	callq	ouro.sixteen.i8
	movdqa	736(%rsp), %xmm3
	movdqa	688(%rsp), %xmm13
	movdqa	864(%rsp), %xmm14
	movdqa	752(%rsp), %xmm12
	movdqa	544(%rsp), %xmm11
	movdqa	560(%rsp), %xmm7
	movdqa	496(%rsp), %xmm15
	movdqa	528(%rsp), %xmm10
	movdqa	624(%rsp), %xmm9
	movdqa	480(%rsp), %xmm8
	movdqa	448(%rsp), %xmm5
	movdqa	80(%rsp), %xmm4
	movq	192(%rsp), %r8
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	movdqa	%xmm0, 800(%rsp)
	movdqa	48(%rsp), %xmm0
	jmp	.LBB0_290
.LBB0_292:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	%r8, %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm4, 80(%rsp)
	movdqa	%xmm5, 448(%rsp)
	movdqa	%xmm9, 624(%rsp)
	movdqa	%xmm15, 496(%rsp)
	movdqa	%xmm7, 560(%rsp)
	movdqa	%xmm8, 720(%rsp)
	movdqa	%xmm12, 752(%rsp)
	movdqa	%xmm2, 816(%rsp)
	movdqa	%xmm1, 192(%rsp)
	callq	ouro.sixteen.i8
	movdqa	192(%rsp), %xmm1
	movdqa	608(%rsp), %xmm14
	movdqa	464(%rsp), %xmm11
	movdqa	816(%rsp), %xmm2
	movdqa	752(%rsp), %xmm12
	movdqa	720(%rsp), %xmm8
	movdqa	560(%rsp), %xmm7
	movdqa	496(%rsp), %xmm15
	movdqa	624(%rsp), %xmm9
	movdqa	448(%rsp), %xmm5
	movdqa	80(%rsp), %xmm4
	movq	8(%rsp), %rax
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	jmp	.LBB0_293
.LBB0_295:
	movq	%rbx, %rdi
	movq	1864(%rsp), %rsi
	movq	%rax, 8(%rsp)
	movdqa	%xmm4, 256(%rsp)
	movdqa	%xmm13, 272(%rsp)
	movdqa	%xmm3, 112(%rsp)
	movdqa	%xmm8, 720(%rsp)
	movdqa	%xmm2, 816(%rsp)
	movdqa	%xmm11, 464(%rsp)
	movdqa	%xmm14, 608(%rsp)
	movdqa	%xmm10, 144(%rsp)
	callq	ouro.sixteen.i8
	movdqa	144(%rsp), %xmm10
	movdqa	608(%rsp), %xmm14
	movdqa	464(%rsp), %xmm11
	movdqa	816(%rsp), %xmm2
	movdqa	720(%rsp), %xmm8
	movdqa	112(%rsp), %xmm3
	movdqa	272(%rsp), %xmm13
	movdqa	256(%rsp), %xmm4
	movq	8(%rsp), %rax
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
	movq	208(%rsp), %rdx
	movq	%rax, 8(%rsp)
	movdqa	%xmm3, 960(%rsp)
	movdqa	%xmm4, 944(%rsp)
	movdqa	%xmm11, 464(%rsp)
	movdqa	%xmm13, 608(%rsp)
	movdqa	%xmm5, 784(%rsp)
	movdqa	%xmm9, 208(%rsp)
	movdqa	%xmm15, 416(%rsp)
	movdqa	%xmm7, 576(%rsp)
	movdqa	%xmm14, 176(%rsp)
	movdqa	%xmm10, 480(%rsp)
	callq	ouro.sixteen.i8
	movdqa	480(%rsp), %xmm10
	movdqa	176(%rsp), %xmm14
	movdqa	576(%rsp), %xmm7
	movdqa	416(%rsp), %xmm15
	movdqa	208(%rsp), %xmm9
	movdqa	784(%rsp), %xmm5
	movdqa	608(%rsp), %xmm13
	movdqa	464(%rsp), %xmm11
	movdqa	944(%rsp), %xmm4
	movdqa	960(%rsp), %xmm3
	movq	8(%rsp), %rax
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
	movq	%rax, %rdx
	callq	ouro.lay.sixteen.i8
	movq	1816(%rsp), %r10
	movq	1832(%rsp), %r9
	movq	1848(%rsp), %rsi
	movq	1744(%rsp), %rcx
	movq	1760(%rsp), %r11
	movq	1776(%rsp), %rdi
	jmp	.LBB0_302
.Lfunc_end0:
	.size	ouro_median7_any, .Lfunc_end0-ouro_median7_any
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI1_0:
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_1:
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_2:
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_3:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_4:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_5:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_6:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_7:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_8:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_9:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_10:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_11:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
.LCPI1_12:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
.LCPI1_13:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
.LCPI1_14:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.section	.text.unlikely.,"ax",@progbits
	.p2align	4
	.type	ouro.sixteen.i8,@function
ouro.sixteen.i8:
	pxor	%xmm0, %xmm0
	cmpq	%rsi, %rdx
	jae	.LBB1_2
	movzbl	(%rdi,%rdx), %eax
	movd	%eax, %xmm0
.LBB1_2:
	leaq	1(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_4
	movdqa	.LCPI1_0(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	psllw	$8, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_4:
	leaq	2(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_6
	movdqa	.LCPI1_1(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslld	$16, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_6:
	leaq	3(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_8
	movdqa	.LCPI1_2(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslld	$24, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_8:
	leaq	4(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_10
	movdqa	.LCPI1_3(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pshufd	$80, %xmm2, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_10:
	leaq	5(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_12
	movdqa	.LCPI1_4(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	psllq	$40, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_12:
	leaq	6(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_14
	movdqa	.LCPI1_5(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	psllq	$48, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_14:
	leaq	7(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_16
	movdqa	.LCPI1_6(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	psllq	$56, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_16:
	leaq	8(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_18
	movdqa	.LCPI1_7(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pshufd	$68, %xmm2, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_18:
	leaq	9(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_20
	movdqa	.LCPI1_8(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslldq	$9, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_20:
	leaq	10(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_22
	movdqa	.LCPI1_9(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslldq	$10, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_22:
	leaq	11(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_24
	movdqa	.LCPI1_10(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslldq	$11, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_24:
	leaq	12(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_26
	movdqa	.LCPI1_11(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pshufd	$0, %xmm2, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_26:
	leaq	13(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_28
	movdqa	.LCPI1_12(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslldq	$13, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_28:
	leaq	14(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_30
	movdqa	.LCPI1_13(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslldq	$14, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_30:
	addq	$15, %rdx
	cmpq	%rsi, %rdx
	jae	.LBB1_32
	movzbl	(%rdi,%rdx), %eax
	movd	%eax, %xmm1
	pslldq	$15, %xmm1
	pand	.LCPI1_14(%rip), %xmm0
	por	%xmm1, %xmm0
.LBB1_32:
	retq
.Lfunc_end1:
	.size	ouro.sixteen.i8, .Lfunc_end1-ouro.sixteen.i8
	.p2align	4
	.type	ouro.lay.sixteen.i8,@function
ouro.lay.sixteen.i8:
	movd	%xmm0, %eax
	cmpq	%rsi, %rdx
	jae	.LBB2_2
	movb	%al, (%rdi,%rdx)
.LBB2_2:
	leaq	1(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_4
	movb	%ah, (%rdi,%rcx)
.LBB2_4:
	leaq	2(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_6
	movl	%eax, %r8d
	shrl	$16, %r8d
	movb	%r8b, (%rdi,%rcx)
.LBB2_6:
	leaq	3(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_8
	shrl	$24, %eax
	movb	%al, (%rdi,%rcx)
.LBB2_8:
	leaq	4(%rdx), %rcx
	pextrw	$2, %xmm0, %eax
	cmpq	%rsi, %rcx
	jae	.LBB2_10
	movb	%al, (%rdi,%rcx)
.LBB2_10:
	leaq	5(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_12
	movb	%ah, (%rdi,%rcx)
.LBB2_12:
	leaq	6(%rdx), %rcx
	pextrw	$3, %xmm0, %eax
	cmpq	%rsi, %rcx
	jae	.LBB2_14
	movb	%al, (%rdi,%rcx)
.LBB2_14:
	leaq	7(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_16
	movb	%ah, (%rdi,%rcx)
.LBB2_16:
	leaq	8(%rdx), %rcx
	pextrw	$4, %xmm0, %eax
	cmpq	%rsi, %rcx
	jae	.LBB2_18
	movb	%al, (%rdi,%rcx)
.LBB2_18:
	leaq	9(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_20
	movb	%ah, (%rdi,%rcx)
.LBB2_20:
	leaq	10(%rdx), %rcx
	pextrw	$5, %xmm0, %eax
	cmpq	%rsi, %rcx
	jae	.LBB2_22
	movb	%al, (%rdi,%rcx)
.LBB2_22:
	leaq	11(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_24
	movb	%ah, (%rdi,%rcx)
.LBB2_24:
	leaq	12(%rdx), %rcx
	pextrw	$6, %xmm0, %eax
	cmpq	%rsi, %rcx
	jae	.LBB2_26
	movb	%al, (%rdi,%rcx)
.LBB2_26:
	leaq	13(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_28
	movb	%ah, (%rdi,%rcx)
.LBB2_28:
	leaq	14(%rdx), %rcx
	pextrw	$7, %xmm0, %eax
	cmpq	%rsi, %rcx
	jae	.LBB2_30
	movb	%al, (%rdi,%rcx)
.LBB2_30:
	addq	$15, %rdx
	cmpq	%rsi, %rdx
	jae	.LBB2_32
	movb	%ah, (%rdi,%rdx)
.LBB2_32:
	retq
.Lfunc_end2:
	.size	ouro.lay.sixteen.i8, .Lfunc_end2-ouro.lay.sixteen.i8
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
