/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_miluma_any
	.p2align	4
	.type	ouro_miluma_any,@function
ouro_miluma_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$16, %rsp
	movq	%r8, -96(%rsp)
	movq	136(%rsp), %rax
	movslq	(%rax), %rcx
	movq	%rcx, 8(%rsp)
	testq	%rcx, %rcx
	jle	.LBB0_44
	movq	120(%rsp), %r11
	movq	104(%rsp), %rsi
	movq	88(%rsp), %r9
	movq	72(%rsp), %rcx
	movl	24(%rax), %r8d
	movl	$1024, %r10d
	subl	%r8d, %r10d
	movslq	20(%rax), %rbx
	movq	%rbx, (%rsp)
	movslq	16(%rax), %rbx
	movq	%rbx, -8(%rsp)
	movslq	12(%rax), %rbx
	movq	%rbx, -88(%rsp)
	movslq	8(%rax), %rbx
	movslq	4(%rax), %rbp
	movl	%ebp, %eax
	andl	$2147483616, %eax
	movq	%rax, -104(%rsp)
	movl	%ebp, %eax
	andl	$2147483644, %eax
	movq	%rax, -32(%rsp)
	movl	%ebp, %eax
	andl	$2147483632, %eax
	movq	%rax, -112(%rsp)
	movl	%r10d, -128(%rsp)
	movd	%r10d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movl	%r8d, -124(%rsp)
	movd	%r8d, %xmm1
	pshufd	$0, %xmm1, %xmm1
	movl	%ebp, %eax
	andl	$2147483646, %eax
	movq	%rax, -40(%rsp)
	pxor	%xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm3
	pshufd	$245, %xmm1, %xmm4
	pcmpeqd	%xmm5, %xmm5
	movq	-96(%rsp), %r8
	leaq	1(%r8), %r15
	incq	%rcx
	leaq	1(%r11), %r12
	leaq	16(%r11), %r13
	leaq	16(%r8), %r10
	leaq	16(%rdx), %r14
	leaq	(%rbx,%rbx), %rax
	movq	%rax, -16(%rsp)
	movq	%rbx, -80(%rsp)
	leaq	(,%rbx,4), %rax
	movq	%rax, -24(%rsp)
	movq	$0, -120(%rsp)
	jmp	.LBB0_2
	.p2align	4
.LBB0_43:
	movq	-120(%rsp), %rbx
	incq	%rbx
	movq	-80(%rsp), %rax
	movq	-48(%rsp), %r15
	addq	%rax, %r15
	movq	-56(%rsp), %rcx
	addq	-88(%rsp), %rcx
	movq	-64(%rsp), %r12
	addq	$32, %r12
	movq	-72(%rsp), %r13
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
	je	.LBB0_44
.LBB0_2:
	movq	%r13, -72(%rsp)
	movq	%r12, -64(%rsp)
	movq	%rcx, -56(%rsp)
	movq	%r15, -48(%rsp)
	testl	%ebp, %ebp
	jle	.LBB0_43
	xorl	%ebx, %ebx
	cmpl	$1, %ebp
	jne	.LBB0_23
.LBB0_4:
	testb	$1, %bpl
	movq	-32(%rsp), %rcx
	je	.LBB0_9
	movslq	-120(%rsp), %r13
	movq	%r13, %rax
	imulq	-80(%rsp), %rax
	addq	-96(%rsp), %rax
	cmpb	$15, (%rax,%rbx)
	ja	.LBB0_6
	imulq	-88(%rsp), %r13
	addq	72(%rsp), %r13
	movzbl	(%r13,%rbx), %eax
	jmp	.LBB0_8
	.p2align	4
.LBB0_23:
	movq	-40(%rsp), %rcx
	movq	-48(%rsp), %r15
	movq	-56(%rsp), %r12
	movq	-64(%rsp), %r13
	jmp	.LBB0_24
	.p2align	4
.LBB0_29:
	movzbl	(%r12,%rbx), %eax
.LBB0_30:
	movb	%al, (%r13,%rbx)
	addq	$2, %rbx
	cmpq	%rbx, %rcx
	je	.LBB0_4
.LBB0_24:
	cmpb	$15, -1(%r15,%rbx)
	ja	.LBB0_25
	movzbl	-1(%r12,%rbx), %eax
	movb	%al, -1(%r13,%rbx)
	cmpb	$15, (%r15,%rbx)
	jbe	.LBB0_29
	jmp	.LBB0_28
	.p2align	4
.LBB0_25:
	xorl	%eax, %eax
	movb	%al, -1(%r13,%rbx)
	cmpb	$15, (%r15,%rbx)
	jbe	.LBB0_29
.LBB0_28:
	xorl	%eax, %eax
	jmp	.LBB0_30
.LBB0_6:
	xorl	%eax, %eax
.LBB0_8:
	movq	-120(%rsp), %r13
	shlq	$5, %r13
	addq	120(%rsp), %r13
	movb	%al, (%r13,%rbx)
.LBB0_9:
	cmpl	$3, %ebp
	ja	.LBB0_12
	xorl	%eax, %eax
	jmp	.LBB0_11
	.p2align	4
.LBB0_12:
	cmpl	$32, %ebp
	movq	-72(%rsp), %r15
	jae	.LBB0_14
	xorl	%ebx, %ebx
	jmp	.LBB0_18
.LBB0_14:
	xorl	%ebx, %ebx
	movq	-104(%rsp), %rax
	.p2align	4
.LBB0_15:
	movdqu	-16(%r10,%rbx), %xmm6
	movdqu	(%r10,%rbx), %xmm7
	movdqu	-16(%r15,%rbx), %xmm8
	movdqu	(%r15,%rbx), %xmm9
	pcmpeqb	%xmm2, %xmm8
	paddb	%xmm6, %xmm8
	pcmpeqb	%xmm2, %xmm9
	paddb	%xmm7, %xmm9
	psubb	%xmm5, %xmm8
	psubb	%xmm5, %xmm9
	movdqu	%xmm8, -16(%r10,%rbx)
	movdqu	%xmm9, (%r10,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %rax
	jne	.LBB0_15
	cmpq	%rbp, %rax
	je	.LBB0_20
	movq	-104(%rsp), %rbx
	movq	%rbx, %rax
	testb	$28, %bpl
	je	.LBB0_11
	.p2align	4
.LBB0_18:
	movd	(%r8,%rbx), %xmm6
	movd	(%r11,%rbx), %xmm7
	pcmpeqb	%xmm2, %xmm7
	paddb	%xmm6, %xmm7
	psubb	%xmm5, %xmm7
	movd	%xmm7, (%r8,%rbx)
	addq	$4, %rbx
	cmpq	%rbx, %rcx
	jne	.LBB0_18
	movq	%rcx, %rax
	cmpq	%rbp, %rcx
	je	.LBB0_20
	.p2align	4
.LBB0_11:
	cmpb	$1, (%r11,%rax)
	sbbb	$-1, (%r8,%rax)
	incq	%rax
	cmpq	%rax, %rbp
	jne	.LBB0_11
.LBB0_20:
	cmpl	$3, %ebp
	ja	.LBB0_31
	xorl	%ebx, %ebx
	jmp	.LBB0_22
	.p2align	4
.LBB0_31:
	xorl	%eax, %eax
	cmpl	$16, %ebp
	jb	.LBB0_36
	movq	-112(%rsp), %rbx
	.p2align	4
.LBB0_33:
	movdqu	-16(%r14,%rax,2), %xmm6
	movdqu	(%r14,%rax,2), %xmm7
	movq	(%r11,%rax), %xmm8
	movq	8(%r11,%rax), %xmm9
	punpcklbw	%xmm2, %xmm8
	paddw	%xmm6, %xmm8
	punpcklbw	%xmm2, %xmm9
	paddw	%xmm7, %xmm9
	movdqu	%xmm8, -16(%r14,%rax,2)
	movdqu	%xmm9, (%r14,%rax,2)
	addq	$16, %rax
	cmpq	%rax, %rbx
	jne	.LBB0_33
	cmpq	%rbp, %rbx
	je	.LBB0_38
	movq	-112(%rsp), %rax
	movq	%rax, %rbx
	testb	$12, %bpl
	je	.LBB0_22
	.p2align	4
.LBB0_36:
	movq	(%rdx,%rax,2), %xmm6
	movd	(%r11,%rax), %xmm7
	punpcklbw	%xmm2, %xmm7
	paddw	%xmm6, %xmm7
	movq	%xmm7, (%rdx,%rax,2)
	addq	$4, %rax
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
	xorl	%ebx, %ebx
	cmpl	$4, %ebp
	jae	.LBB0_40
	movl	-124(%rsp), %r15d
	movl	-128(%rsp), %r12d
	jmp	.LBB0_42
	.p2align	4
.LBB0_40:
	movdqu	(%rdi,%rbx,4), %xmm6
	movd	(%r11,%rbx), %xmm7
	punpcklbw	%xmm2, %xmm7
	punpcklwd	%xmm2, %xmm7
	movd	(%r9,%rbx), %xmm8
	punpcklbw	%xmm2, %xmm8
	punpcklwd	%xmm2, %xmm8
	movdqa	%xmm0, %xmm9
	pmuludq	%xmm8, %xmm9
	pshufd	$232, %xmm9, %xmm9
	pshufd	$245, %xmm8, %xmm8
	pmuludq	%xmm3, %xmm8
	pshufd	$232, %xmm8, %xmm8
	punpckldq	%xmm8, %xmm9
	movd	(%rsi,%rbx), %xmm8
	punpcklbw	%xmm2, %xmm8
	punpcklwd	%xmm2, %xmm8
	movdqa	%xmm1, %xmm10
	pmuludq	%xmm8, %xmm10
	pshufd	$232, %xmm10, %xmm10
	pshufd	$245, %xmm8, %xmm8
	pmuludq	%xmm4, %xmm8
	pshufd	$232, %xmm8, %xmm8
	punpckldq	%xmm8, %xmm10
	paddd	%xmm9, %xmm10
	pshufd	$245, %xmm10, %xmm8
	pmuludq	%xmm7, %xmm10
	pshufd	$232, %xmm10, %xmm9
	pshufd	$245, %xmm7, %xmm7
	pmuludq	%xmm8, %xmm7
	pshufd	$232, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm9
	paddd	%xmm6, %xmm9
	movdqu	%xmm9, (%rdi,%rbx,4)
	addq	$4, %rbx
	cmpq	%rbx, %rcx
	jne	.LBB0_40
	movq	%rcx, %rbx
	cmpq	%rbp, %rcx
	movl	-124(%rsp), %r15d
	movl	-128(%rsp), %r12d
	je	.LBB0_43
	.p2align	4
.LBB0_42:
	movzbl	(%r11,%rbx), %eax
	movzbl	(%r9,%rbx), %r13d
	imull	%r12d, %r13d
	movzbl	(%rsi,%rbx), %ecx
	imull	%r15d, %ecx
	addl	%r13d, %ecx
	imull	%eax, %ecx
	addl	%ecx, (%rdi,%rbx,4)
	incq	%rbx
	cmpq	%rbx, %rbp
	jne	.LBB0_42
	jmp	.LBB0_43
.LBB0_44:
	addq	$16, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_miluma_any, .Lfunc_end0-ouro_miluma_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
