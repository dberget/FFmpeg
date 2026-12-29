/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_median3_any
	.p2align	4
	.type	ouro_median3_any,@function
ouro_median3_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	88(%rsp), %rcx
	movq	72(%rsp), %r9
	testq	%rsi, %rsi
	je	.LBB0_14
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%r10d, %r10d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %rbx
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%r10d, %r10d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r10
	andq	%rbx, %r10
	xorl	%r11d, %r11d
	movq	104(%rsp), %rax
	.p2align	4
.LBB0_6:
	movdqu	(%rdi,%r11), %xmm0
	movdqu	(%rdx,%r11), %xmm1
	movdqa	%xmm0, %xmm2
	pminub	%xmm1, %xmm2
	pmaxub	%xmm1, %xmm0
	movdqu	(%r8,%r11), %xmm1
	movdqa	%xmm2, %xmm3
	pminub	%xmm1, %xmm3
	pmaxub	%xmm1, %xmm2
	movdqa	%xmm0, %xmm1
	pminub	%xmm2, %xmm1
	pmaxub	%xmm0, %xmm2
	movdqu	%xmm3, 1(%r9,%r11)
	movdqu	%xmm1, 1(%rcx,%r11)
	movdqu	%xmm2, 1(%rax,%r11)
	addq	$16, %r11
	cmpq	%r11, %r10
	jne	.LBB0_6
	cmpq	%r10, %rsi
	je	.LBB0_14
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	addq	$12, %rbx
	andq	%rsi, %rbx
	movq	%rbx, %r11
	leaq	1(%r9), %rbx
	leaq	1(%rcx), %r14
	movq	104(%rsp), %rax
	leaq	1(%rax), %r15
	movq	%rdi, %r12
	movq	%rdx, %r13
	movq	%r8, %rbp
	movq	%r11, %rax
	.p2align	4
.LBB0_10:
	movd	(%r12,%r10), %xmm0
	movd	(%r13,%r10), %xmm1
	movdqa	%xmm0, %xmm2
	pminub	%xmm1, %xmm2
	pmaxub	%xmm1, %xmm0
	movd	(%rbp,%r10), %xmm1
	movdqa	%xmm2, %xmm3
	pminub	%xmm1, %xmm3
	pmaxub	%xmm1, %xmm2
	movdqa	%xmm0, %xmm1
	pminub	%xmm2, %xmm1
	pmaxub	%xmm0, %xmm2
	movd	%xmm3, (%rbx,%r10)
	movd	%xmm1, (%r14,%r10)
	movd	%xmm2, (%r15,%r10)
	addq	$4, %rbx
	addq	$4, %r14
	addq	$4, %r15
	addq	$-4, %r11
	addq	$4, %rbp
	addq	$4, %r13
	addq	$4, %r12
	cmpq	%r11, %r10
	jne	.LBB0_10
	movq	%rax, %r10
	cmpq	%rax, %rsi
	je	.LBB0_14
.LBB0_12:
	movq	104(%rsp), %rax
	leaq	1(%rax), %r11
	leaq	1(%rcx), %rbx
	leaq	1(%r9), %r14
	movq	%rsi, %r15
	.p2align	4
.LBB0_13:
	movzbl	(%rdi,%r10), %ebp
	movzbl	(%rdx,%r10), %r12d
	cmpb	%r12b, %bpl
	movl	%r12d, %r13d
	cmovbl	%ebp, %r13d
	cmoval	%ebp, %r12d
	movzbl	(%r8,%r10), %ebp
	cmpb	%bpl, %r13b
	movl	%ebp, %eax
	cmovbl	%r13d, %eax
	cmovbel	%ebp, %r13d
	cmpb	%r13b, %r12b
	movl	%r13d, %ebp
	cmovbl	%r12d, %ebp
	cmoval	%r12d, %r13d
	movb	%al, (%r14,%r10)
	movb	%bpl, (%rbx,%r10)
	movb	%r13b, (%r11,%r10)
	decq	%r15
	incq	%r11
	incq	%rbx
	incq	%r14
	incq	%r8
	incq	%rdx
	incq	%rdi
	cmpq	%r15, %r10
	jne	.LBB0_13
.LBB0_14:
	movzbl	1(%r9), %r14d
	movb	%r14b, (%r9)
	movzbl	(%r9,%rsi), %eax
	movb	%al, 1(%r9,%rsi)
	movzbl	1(%rcx), %ebp
	movb	%bpl, (%rcx)
	movzbl	(%rcx,%rsi), %eax
	movb	%al, 1(%rcx,%rsi)
	movq	104(%rsp), %r15
	movzbl	1(%r15), %ebx
	movb	%bl, (%r15)
	movzbl	(%r15,%rsi), %eax
	movb	%al, 1(%r15,%rsi)
	testq	%rsi, %rsi
	je	.LBB0_22
	movq	56(%rsp), %r12
	movzbl	1(%r9), %r8d
	movzbl	1(%rcx), %r10d
	movzbl	1(%r15), %r11d
	cmpq	$16, %rsi
	jae	.LBB0_17
	movq	%r9, %rdx
	movq	%rcx, %r9
	xorl	%edi, %edi
	jmp	.LBB0_21
.LBB0_17:
	movabsq	$281474976710640, %rdi
	andq	%rsi, %rdi
	movzbl	%r11b, %eax
	movd	%eax, %xmm4
	pslldq	$15, %xmm4
	movzbl	%bl, %eax
	movd	%eax, %xmm1
	pslldq	$15, %xmm1
	movzbl	%r10b, %eax
	movd	%eax, %xmm2
	pslldq	$15, %xmm2
	movzbl	%bpl, %eax
	movd	%eax, %xmm7
	pslldq	$15, %xmm7
	movzbl	%r8b, %eax
	movd	%eax, %xmm0
	pslldq	$15, %xmm0
	movzbl	%r14b, %eax
	movd	%eax, %xmm9
	pslldq	$15, %xmm9
	xorl	%r8d, %r8d
	.p2align	4
.LBB0_18:
	movdqa	%xmm0, %xmm3
	movdqa	%xmm2, %xmm5
	movdqa	%xmm4, %xmm6
	movdqu	2(%r9,%r8), %xmm0
	movdqa	%xmm0, %xmm2
	pslldq	$1, %xmm2
	psrldq	$15, %xmm3
	por	%xmm2, %xmm3
	movdqa	%xmm3, %xmm2
	pslldq	$1, %xmm2
	psrldq	$15, %xmm9
	por	%xmm2, %xmm9
	movdqa	%xmm9, %xmm8
	pminub	%xmm3, %xmm8
	pmaxub	%xmm3, %xmm9
	pmaxub	%xmm0, %xmm8
	pmaxub	%xmm9, %xmm8
	movdqu	2(%rcx,%r8), %xmm2
	movdqa	%xmm2, %xmm4
	pslldq	$1, %xmm4
	psrldq	$15, %xmm5
	por	%xmm4, %xmm5
	movdqa	%xmm5, %xmm4
	pslldq	$1, %xmm4
	psrldq	$15, %xmm7
	por	%xmm4, %xmm7
	movdqa	%xmm7, %xmm9
	pminub	%xmm5, %xmm9
	pmaxub	%xmm5, %xmm7
	pmaxub	%xmm2, %xmm9
	pminub	%xmm7, %xmm9
	movdqu	2(%r15,%r8), %xmm4
	movdqa	%xmm4, %xmm7
	pslldq	$1, %xmm7
	psrldq	$15, %xmm6
	por	%xmm7, %xmm6
	movdqa	%xmm6, %xmm7
	pslldq	$1, %xmm7
	psrldq	$15, %xmm1
	por	%xmm7, %xmm1
	movdqa	%xmm6, %xmm7
	pminub	%xmm4, %xmm7
	pminub	%xmm1, %xmm7
	movdqa	%xmm7, %xmm1
	pminub	%xmm9, %xmm1
	pmaxub	%xmm8, %xmm1
	pmaxub	%xmm9, %xmm7
	pminub	%xmm1, %xmm7
	movdqu	%xmm7, (%r12,%r8)
	addq	$16, %r8
	movdqa	%xmm6, %xmm1
	movdqa	%xmm5, %xmm7
	movdqa	%xmm3, %xmm9
	cmpq	%r8, %rdi
	jne	.LBB0_18
	cmpq	%rdi, %rsi
	je	.LBB0_22
	movq	%r9, %rdx
	movq	%rcx, %r9
	pextrw	$7, %xmm4, %ebx
	movl	%ebx, %r11d
	shrl	$8, %r11d
	pextrw	$7, %xmm2, %ebp
	movl	%ebp, %r10d
	shrl	$8, %r10d
	pextrw	$7, %xmm0, %r14d
	movl	%r14d, %r8d
	shrl	$8, %r8d
	.p2align	4
.LBB0_21:
	movzbl	%r14b, %eax
	movl	%r8d, %r14d
	movq	%r12, %rcx
	movzbl	%r8b, %r12d
	cmpb	%r12b, %al
	movl	%r12d, %r15d
	cmovbl	%eax, %r15d
	cmoval	%eax, %r12d
	movzbl	2(%rdx,%rdi), %r8d
	cmpb	%r8b, %r15b
	cmovbel	%r8d, %r15d
	cmpb	%r15b, %r12b
	cmoval	%r12d, %r15d
	movzbl	%bpl, %eax
	movl	%r10d, %ebp
	movzbl	%r10b, %r13d
	cmpb	%r13b, %al
	movl	%r13d, %r12d
	cmoval	%eax, %r13d
	cmovbl	%eax, %r12d
	movzbl	2(%r9,%rdi), %r10d
	cmpb	%r10b, %r12b
	cmovbel	%r10d, %r12d
	movzbl	%bl, %eax
	movl	%r11d, %ebx
	cmpb	%r12b, %r13b
	cmovbl	%r13d, %r12d
	movzbl	%r11b, %r13d
	cmpb	%r13b, %al
	cmovbl	%eax, %r13d
	movq	104(%rsp), %rax
	movzbl	2(%rax,%rdi), %r11d
	cmpb	%r11b, %r13b
	cmovael	%r11d, %r13d
	cmpb	%r12b, %r13b
	movl	%r12d, %eax
	cmovbl	%r13d, %eax
	cmovbel	%r12d, %r13d
	movq	%rcx, %r12
	cmpb	%r15b, %al
	cmovbel	%r15d, %eax
	cmpb	%al, %r13b
	cmovbl	%r13d, %eax
	movb	%al, (%rcx,%rdi)
	incq	%rdi
	cmpq	%rdi, %rsi
	jne	.LBB0_21
.LBB0_22:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_median3_any, .Lfunc_end0-ouro_median3_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
