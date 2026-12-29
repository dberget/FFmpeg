/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_michroma_any
	.p2align	4
	.type	ouro_michroma_any,@function
ouro_michroma_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$136, %rsp
	movq	%rdx, %r10
	movq	208(%rsp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, 8(%rsp)
	testq	%rdx, %rdx
	jle	.LBB0_39
	movq	%r8, %rbx
	movq	%rdi, %r15
	movq	224(%rsp), %r12
	movq	192(%rsp), %rbp
	movl	20(%rax), %edi
	movl	$1024, %r8d
	subl	%edi, %r8d
	movslq	28(%rax), %rcx
	movq	%rcx, 56(%rsp)
	movslq	16(%rax), %rcx
	movq	%rcx, 48(%rsp)
	movslq	12(%rax), %rcx
	movq	%rcx, 40(%rsp)
	movslq	8(%rax), %rcx
	movq	%rcx, 16(%rsp)
	movslq	4(%rax), %r13
	cmpl	$2, 24(%rax)
	movl	%edi, 4(%rsp)
	movl	%r8d, (%rsp)
	jne	.LBB0_26
	movl	%r13d, %ecx
	andl	$15, %ecx
	testb	$15, %r13b
	movl	$16, %eax
	cmovneq	%rcx, %rax
	movl	%r13d, %ecx
	andl	$3, %ecx
	testb	$3, %r13b
	movl	$4, %esi
	cmovneq	%rcx, %rsi
	testl	%r13d, %r13d
	jle	.LBB0_6
	movq	%r13, %r9
	movq	%rax, 64(%rsp)
	subq	%rax, %r9
	movq	%r13, %rdx
	subq	%rsi, %rdx
	movl	%r13d, %esi
	andl	$2147483644, %esi
	movd	%r8d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movd	%edi, %xmm1
	pshufd	$0, %xmm1, %xmm1
	leaq	30(%r10), %rdi
	leaq	6(%r10), %r8
	shlq	$2, 16(%rsp)
	xorl	%ecx, %ecx
	pxor	%xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm3
	pshufd	$245, %xmm1, %xmm4
	movq	%r9, 80(%rsp)
	jmp	.LBB0_4
	.p2align	4
.LBB0_25:
	movq	32(%rsp), %rcx
	incq	%rcx
	movq	56(%rsp), %rax
	addq	%rax, %rdi
	addq	%rax, %r8
	movq	24(%rsp), %r10
	addq	%rax, %r10
	addq	48(%rsp), %rbp
	addq	40(%rsp), %rbx
	addq	16(%rsp), %r15
	cmpq	8(%rsp), %rcx
	movq	80(%rsp), %r9
	je	.LBB0_39
.LBB0_4:
	movq	%r10, 24(%rsp)
	cmpl	$5, %r13d
	jae	.LBB0_12
	xorl	%r11d, %r11d
	jmp	.LBB0_17
	.p2align	4
.LBB0_12:
	xorl	%r10d, %r10d
	cmpl	$17, %r13d
	jb	.LBB0_15
	.p2align	4
.LBB0_13:
	movzbl	(%rdi,%r10,2), %r11d
	movd	%r11d, %xmm5
	movzbl	-2(%rdi,%r10,2), %r11d
	movd	%r11d, %xmm6
	punpcklbw	%xmm5, %xmm6
	movzbl	-4(%rdi,%r10,2), %r11d
	movd	%r11d, %xmm5
	movzbl	-6(%rdi,%r10,2), %r11d
	movd	%r11d, %xmm7
	punpcklbw	%xmm5, %xmm7
	punpcklwd	%xmm6, %xmm7
	movzbl	-8(%rdi,%r10,2), %r11d
	movd	%r11d, %xmm5
	movzbl	-10(%rdi,%r10,2), %r11d
	movd	%r11d, %xmm6
	punpcklbw	%xmm5, %xmm6
	movzbl	-12(%rdi,%r10,2), %r11d
	movd	%r11d, %xmm8
	movzbl	-14(%rdi,%r10,2), %r11d
	movd	%r11d, %xmm5
	punpcklbw	%xmm8, %xmm5
	punpcklwd	%xmm6, %xmm5
	punpckldq	%xmm7, %xmm5
	movzbl	-16(%rdi,%r10,2), %r11d
	movd	%r11d, %xmm6
	movzbl	-18(%rdi,%r10,2), %r11d
	movd	%r11d, %xmm7
	punpcklbw	%xmm6, %xmm7
	movzbl	-20(%rdi,%r10,2), %r11d
	movd	%r11d, %xmm6
	movzbl	-22(%rdi,%r10,2), %r11d
	movd	%r11d, %xmm8
	punpcklbw	%xmm6, %xmm8
	punpcklwd	%xmm7, %xmm8
	movzbl	-24(%rdi,%r10,2), %r11d
	movd	%r11d, %xmm6
	movzbl	-26(%rdi,%r10,2), %r11d
	movd	%r11d, %xmm7
	punpcklbw	%xmm6, %xmm7
	movzbl	-28(%rdi,%r10,2), %r11d
	movd	%r11d, %xmm6
	movzbl	-30(%rdi,%r10,2), %r11d
	movd	%r11d, %xmm9
	punpcklbw	%xmm6, %xmm9
	punpcklwd	%xmm7, %xmm9
	punpckldq	%xmm8, %xmm9
	punpcklqdq	%xmm5, %xmm9
	movdqu	%xmm9, (%r12,%r10)
	addq	$16, %r10
	cmpq	%r10, %r9
	jne	.LBB0_13
	movq	%r9, %r10
	movq	%r9, %r11
	cmpl	$5, 64(%rsp)
	jb	.LBB0_17
	.p2align	4
.LBB0_15:
	movzbl	-6(%r8,%r10,2), %r11d
	movzbl	-4(%r8,%r10,2), %r14d
	movzbl	-2(%r8,%r10,2), %eax
	shll	$8, %r14d
	orl	%r11d, %r14d
	shll	$16, %eax
	orl	%r14d, %eax
	movzbl	(%r8,%r10,2), %r11d
	shll	$24, %r11d
	orl	%eax, %r11d
	movl	%r11d, (%r12,%r10)
	addq	$4, %r10
	cmpq	%r10, %rdx
	jne	.LBB0_15
	movq	%rdx, %r11
.LBB0_17:
	movq	24(%rsp), %r10
	.p2align	4
.LBB0_18:
	movzbl	(%r10,%r11,2), %eax
	movb	%al, (%r12,%r11)
	incq	%r11
	cmpq	%r11, %r13
	jne	.LBB0_18
	cmpl	$4, %r13d
	movq	%rcx, 32(%rsp)
	jae	.LBB0_21
	xorl	%r10d, %r10d
	movl	4(%rsp), %r9d
	movl	(%rsp), %ecx
	jmp	.LBB0_24
	.p2align	4
.LBB0_21:
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_22:
	movdqu	(%r15,%r10,4), %xmm5
	movd	(%r12,%r10), %xmm6
	punpcklbw	%xmm2, %xmm6
	punpcklwd	%xmm2, %xmm6
	movd	(%rbx,%r10), %xmm7
	punpcklbw	%xmm2, %xmm7
	punpcklwd	%xmm2, %xmm7
	movdqa	%xmm0, %xmm8
	pmuludq	%xmm7, %xmm8
	pshufd	$232, %xmm8, %xmm8
	pshufd	$245, %xmm7, %xmm7
	pmuludq	%xmm3, %xmm7
	pshufd	$232, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm8
	movd	(%rbp,%r10), %xmm7
	punpcklbw	%xmm2, %xmm7
	punpcklwd	%xmm2, %xmm7
	movdqa	%xmm1, %xmm9
	pmuludq	%xmm7, %xmm9
	pshufd	$232, %xmm9, %xmm9
	pshufd	$245, %xmm7, %xmm7
	pmuludq	%xmm4, %xmm7
	pshufd	$232, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm9
	paddd	%xmm8, %xmm9
	pshufd	$245, %xmm9, %xmm7
	pmuludq	%xmm6, %xmm9
	pshufd	$232, %xmm9, %xmm8
	pshufd	$245, %xmm6, %xmm6
	pmuludq	%xmm7, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm8
	paddd	%xmm5, %xmm8
	movdqu	%xmm8, (%r15,%r10,4)
	addq	$4, %r10
	cmpq	%r10, %rsi
	jne	.LBB0_22
	movq	%rsi, %r10
	cmpq	%r13, %rsi
	movl	4(%rsp), %r9d
	movl	(%rsp), %ecx
	je	.LBB0_25
	.p2align	4
.LBB0_24:
	movzbl	(%r12,%r10), %eax
	movzbl	(%rbx,%r10), %r11d
	imull	%ecx, %r11d
	movzbl	(%rbp,%r10), %r14d
	imull	%r9d, %r14d
	addl	%r11d, %r14d
	imull	%eax, %r14d
	addl	%r14d, (%r15,%r10,4)
	incq	%r10
	cmpq	%r10, %r13
	jne	.LBB0_24
	jmp	.LBB0_25
.LBB0_26:
	testl	%r13d, %r13d
	jle	.LBB0_39
	cmpl	$4, %r13d
	jae	.LBB0_28
	addq	$2, %rbp
	addq	$2, %rbx
	addq	$8, %r15
	shlq	$2, 16(%rsp)
	jmp	.LBB0_35
	.p2align	4
.LBB0_38:
	movq	%r14, %r10
	addq	56(%rsp), %r10
	addq	48(%rsp), %rbp
	addq	40(%rsp), %rbx
	addq	16(%rsp), %r15
	decq	8(%rsp)
	je	.LBB0_39
.LBB0_35:
	movq	%r12, %rdi
	movq	%r10, %r14
	movq	%r10, %rsi
	movq	%r13, %rdx
	callq	memcpy@PLT
	movzbl	(%r12), %eax
	movzbl	-2(%rbx), %ecx
	movl	(%rsp), %edi
	imull	%edi, %ecx
	movzbl	-2(%rbp), %edx
	movl	4(%rsp), %esi
	imull	%esi, %edx
	addl	%ecx, %edx
	imull	%eax, %edx
	addl	%edx, -8(%r15)
	cmpl	$1, %r13d
	je	.LBB0_38
	movzbl	1(%r12), %eax
	movzbl	-1(%rbx), %ecx
	imull	%edi, %ecx
	movzbl	-1(%rbp), %edx
	imull	%esi, %edx
	addl	%ecx, %edx
	imull	%eax, %edx
	addl	%edx, -4(%r15)
	cmpl	$2, %r13d
	je	.LBB0_38
	movzbl	2(%r12), %eax
	movzbl	(%rbx), %ecx
	imull	%edi, %ecx
	movzbl	(%rbp), %edx
	imull	%esi, %edx
	addl	%ecx, %edx
	imull	%eax, %edx
	addl	%edx, (%r15)
	jmp	.LBB0_38
.LBB0_6:
	cmpl	$8, 8(%rsp)
	jb	.LBB0_9
	movq	8(%rsp), %rax
	andl	$2147483640, %eax
	.p2align	4
.LBB0_8:
	addq	$-8, %rax
	jne	.LBB0_8
.LBB0_9:
	testb	$7, 8(%rsp)
	je	.LBB0_39
	movq	8(%rsp), %rax
	andl	$7, %eax
	movq	%rax, 8(%rsp)
	.p2align	4
.LBB0_11:
	decq	8(%rsp)
	jne	.LBB0_11
.LBB0_39:
	addq	$136, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB0_28:
	movl	%r13d, %r14d
	andl	$2147483644, %r14d
	movd	(%rsp), %xmm0
	pshufd	$0, %xmm0, %xmm5
	movd	4(%rsp), %xmm0
	pshufd	$0, %xmm0, %xmm6
	shlq	$2, 16(%rsp)
	xorl	%esi, %esi
	pshufd	$245, %xmm5, %xmm8
	pshufd	$245, %xmm6, %xmm9
	movq	%r10, 24(%rsp)
	movdqa	%xmm5, 80(%rsp)
	movdqa	%xmm6, 64(%rsp)
	movdqa	%xmm8, 112(%rsp)
	movdqa	%xmm9, 96(%rsp)
	jmp	.LBB0_29
	.p2align	4
.LBB0_33:
	movq	32(%rsp), %rsi
	incq	%rsi
	addq	48(%rsp), %rbp
	addq	40(%rsp), %rbx
	addq	16(%rsp), %r15
	cmpq	8(%rsp), %rsi
	movq	24(%rsp), %r10
	je	.LBB0_39
.LBB0_29:
	movq	%rsi, 32(%rsp)
	imulq	56(%rsp), %rsi
	addq	%r10, %rsi
	movq	%r12, %rdi
	movq	%r13, %rdx
	callq	memcpy@PLT
	movdqa	96(%rsp), %xmm9
	movdqa	112(%rsp), %xmm8
	pxor	%xmm7, %xmm7
	movdqa	64(%rsp), %xmm6
	movdqa	80(%rsp), %xmm5
	xorl	%eax, %eax
	.p2align	4
.LBB0_30:
	movdqu	(%r15,%rax,4), %xmm0
	movd	(%r12,%rax), %xmm1
	punpcklbw	%xmm7, %xmm1
	punpcklwd	%xmm7, %xmm1
	movd	(%rbx,%rax), %xmm2
	punpcklbw	%xmm7, %xmm2
	punpcklwd	%xmm7, %xmm2
	movdqa	%xmm5, %xmm3
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm8, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm3
	movd	(%rbp,%rax), %xmm2
	punpcklbw	%xmm7, %xmm2
	punpcklwd	%xmm7, %xmm2
	movdqa	%xmm6, %xmm4
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm9, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm4
	paddd	%xmm3, %xmm4
	pshufd	$245, %xmm4, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm2, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm3
	paddd	%xmm0, %xmm3
	movdqu	%xmm3, (%r15,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r14
	jne	.LBB0_30
	movq	%r14, %rax
	cmpq	%r13, %r14
	movl	4(%rsp), %edi
	movl	(%rsp), %r8d
	je	.LBB0_33
	.p2align	4
.LBB0_32:
	movzbl	(%r12,%rax), %ecx
	movzbl	(%rbx,%rax), %edx
	imull	%r8d, %edx
	movzbl	(%rbp,%rax), %esi
	imull	%edi, %esi
	addl	%edx, %esi
	imull	%ecx, %esi
	addl	%esi, (%r15,%rax,4)
	incq	%rax
	cmpq	%rax, %r13
	jne	.LBB0_32
	jmp	.LBB0_33
.Lfunc_end0:
	.size	ouro_michroma_any, .Lfunc_end0-ouro_michroma_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
