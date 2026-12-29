/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ourank7_any
	.p2align	4
	.type	ourank7_any,@function
ourank7_any:
	testq	%rsi, %rsi
	je	.LBB0_14
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	120(%rsp), %rax
	movq	104(%rsp), %r12
	movq	88(%rsp), %r14
	movq	72(%rsp), %r11
	movq	56(%rsp), %rbp
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%ebx, %ebx
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %r9
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%ebx, %ebx
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %rbx
	andq	%r9, %rbx
	xorl	%ecx, %ecx
	.p2align	4
.LBB0_6:
	movdqu	(%rdi,%rcx), %xmm1
	movdqu	(%rdx,%rcx), %xmm2
	movdqu	(%r8,%rcx), %xmm3
	movdqu	(%rbp,%rcx), %xmm4
	movdqu	(%r11,%rcx), %xmm0
	movdqu	(%r14,%rcx), %xmm5
	movdqu	(%r12,%rcx), %xmm6
	movdqa	%xmm1, %xmm7
	pminub	%xmm2, %xmm7
	pmaxub	%xmm2, %xmm1
	movdqa	%xmm3, %xmm2
	pminub	%xmm4, %xmm2
	pmaxub	%xmm4, %xmm3
	movdqa	%xmm0, %xmm4
	pminub	%xmm5, %xmm4
	pmaxub	%xmm5, %xmm0
	movdqa	%xmm1, %xmm5
	pminub	%xmm2, %xmm5
	pmaxub	%xmm1, %xmm2
	movdqa	%xmm3, %xmm1
	pminub	%xmm4, %xmm1
	pmaxub	%xmm3, %xmm4
	movdqa	%xmm0, %xmm3
	pminub	%xmm6, %xmm3
	pmaxub	%xmm6, %xmm0
	movdqa	%xmm7, %xmm6
	pminub	%xmm5, %xmm6
	pmaxub	%xmm7, %xmm5
	movdqa	%xmm2, %xmm7
	pminub	%xmm1, %xmm7
	pmaxub	%xmm2, %xmm1
	movdqa	%xmm4, %xmm2
	pminub	%xmm3, %xmm2
	pmaxub	%xmm4, %xmm3
	pminub	%xmm0, %xmm3
	movdqa	%xmm5, %xmm0
	pminub	%xmm7, %xmm0
	pmaxub	%xmm6, %xmm0
	pmaxub	%xmm5, %xmm7
	movdqa	%xmm1, %xmm4
	pminub	%xmm2, %xmm4
	pmaxub	%xmm1, %xmm2
	pminub	%xmm3, %xmm2
	movdqa	%xmm7, %xmm1
	pminub	%xmm4, %xmm1
	pmaxub	%xmm0, %xmm1
	pmaxub	%xmm7, %xmm4
	pminub	%xmm2, %xmm4
	pmaxub	%xmm1, %xmm4
	movdqu	%xmm4, (%rax,%rcx)
	addq	$16, %rcx
	cmpq	%rcx, %rbx
	jne	.LBB0_6
	cmpq	%rbx, %rsi
	je	.LBB0_13
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	addq	$12, %r9
	movq	%rsi, -16(%rsp)
	andq	%rsi, %r9
	movq	%rax, %rsi
	movq	%rdi, %rax
	movq	%rdi, %r15
	movq	%rdx, %rdi
	movq	%r12, %rcx
	movq	%rdx, %r12
	movq	%r8, -24(%rsp)
	movq	%r8, %r13
	movq	%r11, %r10
	movq	%r9, %rdx
	movq	%r14, %r9
	movq	%rsi, %r8
	movq	%rdx, %rsi
	.p2align	4
.LBB0_10:
	movd	(%r15,%rbx), %xmm1
	movd	(%r12,%rbx), %xmm2
	movd	(%r13,%rbx), %xmm3
	movd	(%rbp,%rbx), %xmm4
	movd	(%r10,%rbx), %xmm0
	movd	(%r9,%rbx), %xmm5
	movd	(%rcx,%rbx), %xmm6
	movdqa	%xmm1, %xmm7
	pminub	%xmm2, %xmm7
	pmaxub	%xmm2, %xmm1
	movdqa	%xmm3, %xmm2
	pminub	%xmm4, %xmm2
	pmaxub	%xmm4, %xmm3
	movdqa	%xmm0, %xmm4
	pminub	%xmm5, %xmm4
	pmaxub	%xmm5, %xmm0
	movdqa	%xmm1, %xmm5
	pminub	%xmm2, %xmm5
	pmaxub	%xmm1, %xmm2
	movdqa	%xmm3, %xmm1
	pminub	%xmm4, %xmm1
	pmaxub	%xmm3, %xmm4
	movdqa	%xmm0, %xmm3
	pminub	%xmm6, %xmm3
	pmaxub	%xmm6, %xmm0
	movdqa	%xmm7, %xmm6
	pminub	%xmm5, %xmm6
	pmaxub	%xmm7, %xmm5
	movdqa	%xmm2, %xmm7
	pminub	%xmm1, %xmm7
	pmaxub	%xmm2, %xmm1
	movdqa	%xmm4, %xmm2
	pminub	%xmm3, %xmm2
	pmaxub	%xmm4, %xmm3
	pminub	%xmm0, %xmm3
	movdqa	%xmm5, %xmm0
	pminub	%xmm7, %xmm0
	pmaxub	%xmm6, %xmm0
	pmaxub	%xmm5, %xmm7
	movdqa	%xmm1, %xmm4
	pminub	%xmm2, %xmm4
	pmaxub	%xmm1, %xmm2
	pminub	%xmm3, %xmm2
	movdqa	%xmm7, %xmm1
	pminub	%xmm4, %xmm1
	pmaxub	%xmm0, %xmm1
	pmaxub	%xmm7, %xmm4
	pminub	%xmm2, %xmm4
	pmaxub	%xmm1, %xmm4
	movd	%xmm4, (%r8,%rbx)
	addq	$-4, %rdx
	addq	$4, %r8
	addq	$4, %rcx
	addq	$4, %r9
	addq	$4, %r10
	addq	$4, %rbp
	addq	$4, %r13
	addq	$4, %r12
	addq	$4, %r15
	cmpq	%rdx, %rbx
	jne	.LBB0_10
	movq	%rsi, %rcx
	movq	%rsi, %rbx
	movq	-16(%rsp), %rsi
	cmpq	%rcx, %rsi
	movq	-24(%rsp), %r8
	movq	%rdi, %rdx
	movq	%rax, %rdi
	movq	120(%rsp), %rax
	movq	104(%rsp), %r12
	movq	56(%rsp), %rbp
	je	.LBB0_13
	.p2align	4
.LBB0_12:
	movq	%rbp, -8(%rsp)
	movq	%rdi, -24(%rsp)
	movq	%rax, -16(%rsp)
	movq	-24(%rsp), %rax
	movzbl	(%rax,%rbx), %edi
	movzbl	(%rdx,%rbx), %r15d
	movzbl	(%r8,%rbx), %r10d
	movzbl	(%rbp,%rbx), %ecx
	cmpb	%r15b, %dil
	movl	%r15d, %r13d
	cmovbl	%edi, %r13d
	movzbl	(%r11,%rbx), %ebp
	cmoval	%edi, %r15d
	cmpb	%cl, %r10b
	movl	%ecx, %r9d
	cmovbl	%r10d, %r9d
	movzbl	(%r14,%rbx), %edi
	cmoval	%r10d, %ecx
	cmpb	%dil, %bpl
	movl	%edi, %r10d
	cmovbl	%ebp, %r10d
	cmoval	%ebp, %edi
	cmpb	%r9b, %r15b
	movl	%r9d, %ebp
	cmovbl	%r15d, %ebp
	cmoval	%r15d, %r9d
	cmpb	%r10b, %cl
	movl	%r10d, %r15d
	cmovbl	%ecx, %r15d
	movq	%r11, %rax
	movq	%r14, %r11
	movq	%r12, %r14
	movzbl	(%r12,%rbx), %r12d
	cmoval	%ecx, %r10d
	cmpb	%r12b, %dil
	movl	%r12d, %ecx
	cmovbl	%edi, %ecx
	cmovbel	%r12d, %edi
	cmpb	%bpl, %r13b
	movl	%ebp, %r12d
	cmovbl	%r13d, %r12d
	cmoval	%r13d, %ebp
	cmpb	%r15b, %r9b
	movl	%r15d, %r13d
	cmovbl	%r9d, %r13d
	cmoval	%r9d, %r15d
	cmpb	%cl, %r10b
	movl	%ecx, %r9d
	cmovbl	%r10d, %r9d
	cmoval	%r10d, %ecx
	cmpb	%r13b, %bpl
	movl	%r13d, %r10d
	cmovbl	%ebp, %r10d
	cmoval	%ebp, %r13d
	cmpb	%r9b, %r15b
	movl	%r9d, %ebp
	cmovbl	%r15d, %ebp
	cmoval	%r15d, %r9d
	cmpb	%dil, %cl
	cmovael	%edi, %ecx
	cmpb	%r10b, %r12b
	cmoval	%r12d, %r10d
	movq	%r14, %r12
	movq	%r11, %r14
	movq	%rax, %r11
	cmpb	%bpl, %r13b
	movl	%ebp, %edi
	cmovbl	%r13d, %edi
	cmoval	%r13d, %ebp
	cmpb	%cl, %r9b
	cmovbl	%r9d, %ecx
	cmpb	%dil, %r10b
	cmoval	%r10d, %edi
	cmpb	%cl, %bpl
	cmovbl	%ebp, %ecx
	movq	-8(%rsp), %rbp
	cmpb	%cl, %dil
	cmoval	%edi, %ecx
	movq	-24(%rsp), %rdi
	movq	-16(%rsp), %rax
	movb	%cl, (%rax,%rbx)
	decq	%rsi
	incq	%rax
	incq	%r12
	incq	%r14
	incq	%r11
	incq	%rbp
	incq	%r8
	incq	%rdx
	incq	%rdi
	cmpq	%rsi, %rbx
	jne	.LBB0_12
.LBB0_13:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_14:
	retq
.Lfunc_end0:
	.size	ourank7_any, .Lfunc_end0-ourank7_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
