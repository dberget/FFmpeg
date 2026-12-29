/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_mesad_any
	.p2align	4
	.type	ouro_mesad_any,@function
ouro_mesad_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movslq	(%r8), %rcx
	xorl	%r9d, %r9d
	testq	%rcx, %rcx
	jle	.LBB0_23
	movslq	4(%r8), %r10
	testq	%r10, %r10
	jle	.LBB0_23
	movslq	8(%r8), %rsi
	cmpl	$7, %r10d
	ja	.LBB0_12
	xorl	%r9d, %r9d
	movl	$6, %r8d
	jmp	.LBB0_4
	.p2align	4
.LBB0_11:
	addl	%r11d, %r9d
	addq	%rsi, %r8
	decq	%rcx
	je	.LBB0_23
.LBB0_4:
	movzbl	-6(%rdi,%r8), %r11d
	movzbl	-6(%rdx,%r8), %ebx
	cmpb	%bl, %r11b
	movl	%ebx, %ebp
	cmoval	%r11d, %ebp
	cmovbl	%r11d, %ebx
	movzbl	%bpl, %r11d
	movzbl	%bl, %ebx
	subl	%ebx, %r11d
	cmpl	$1, %r10d
	je	.LBB0_11
	movzbl	-5(%rdi,%r8), %ebx
	movzbl	-5(%rdx,%r8), %ebp
	cmpb	%bpl, %bl
	movl	%ebp, %r14d
	cmoval	%ebx, %r14d
	movzbl	%r14b, %r14d
	cmovbl	%ebx, %ebp
	movzbl	%bpl, %ebx
	subl	%ebx, %r11d
	addl	%r14d, %r11d
	cmpl	$2, %r10d
	je	.LBB0_11
	movzbl	-4(%rdi,%r8), %ebx
	movzbl	-4(%rdx,%r8), %ebp
	cmpb	%bpl, %bl
	movl	%ebp, %r14d
	cmoval	%ebx, %r14d
	movzbl	%r14b, %r14d
	cmovbl	%ebx, %ebp
	movzbl	%bpl, %ebx
	subl	%ebx, %r11d
	addl	%r14d, %r11d
	cmpl	$3, %r10d
	je	.LBB0_11
	movzbl	-3(%rdi,%r8), %ebx
	movzbl	-3(%rdx,%r8), %ebp
	cmpb	%bpl, %bl
	movl	%ebp, %r14d
	cmoval	%ebx, %r14d
	movzbl	%r14b, %r14d
	cmovbl	%ebx, %ebp
	movzbl	%bpl, %ebx
	subl	%ebx, %r11d
	addl	%r14d, %r11d
	cmpl	$4, %r10d
	je	.LBB0_11
	movzbl	-2(%rdi,%r8), %ebx
	movzbl	-2(%rdx,%r8), %ebp
	cmpb	%bpl, %bl
	movl	%ebp, %r14d
	cmoval	%ebx, %r14d
	movzbl	%r14b, %r14d
	cmovbl	%ebx, %ebp
	movzbl	%bpl, %ebx
	subl	%ebx, %r11d
	addl	%r14d, %r11d
	cmpl	$5, %r10d
	je	.LBB0_11
	movzbl	-1(%rdi,%r8), %ebx
	movzbl	-1(%rdx,%r8), %ebp
	cmpb	%bpl, %bl
	movl	%ebp, %r14d
	cmoval	%ebx, %r14d
	movzbl	%r14b, %r14d
	cmovbl	%ebx, %ebp
	movzbl	%bpl, %ebx
	subl	%ebx, %r11d
	addl	%r14d, %r11d
	cmpl	$6, %r10d
	je	.LBB0_11
	movzbl	(%rdi,%r8), %ebx
	movzbl	(%rdx,%r8), %ebp
	cmpb	%bpl, %bl
	movl	%ebp, %r14d
	cmoval	%ebx, %r14d
	cmovbl	%ebx, %ebp
	movzbl	%r14b, %ebx
	movzbl	%bpl, %ebp
	subl	%ebp, %r11d
	addl	%ebx, %r11d
	jmp	.LBB0_11
.LBB0_12:
	movl	%r10d, %r8d
	andl	$2147483640, %r8d
	cmpq	%r10, %r8
	jne	.LBB0_13
	addq	$4, %rdx
	addq	$4, %rdi
	xorl	%r9d, %r9d
	pxor	%xmm0, %xmm0
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_20:
	xorl	%r11d, %r11d
	pxor	%xmm2, %xmm2
	pxor	%xmm1, %xmm1
	.p2align	4
.LBB0_21:
	movd	-4(%rdi,%r11), %xmm3
	movd	(%rdi,%r11), %xmm4
	movd	-4(%rdx,%r11), %xmm5
	movd	(%rdx,%r11), %xmm6
	movdqa	%xmm3, %xmm7
	pmaxub	%xmm5, %xmm7
	movdqa	%xmm4, %xmm8
	pmaxub	%xmm6, %xmm8
	punpcklbw	%xmm0, %xmm7
	punpcklwd	%xmm0, %xmm7
	punpcklbw	%xmm0, %xmm8
	punpcklwd	%xmm0, %xmm8
	pminub	%xmm5, %xmm3
	pminub	%xmm6, %xmm4
	punpcklbw	%xmm0, %xmm3
	punpcklwd	%xmm0, %xmm3
	psubd	%xmm3, %xmm2
	paddd	%xmm7, %xmm2
	punpcklbw	%xmm0, %xmm4
	punpcklwd	%xmm0, %xmm4
	psubd	%xmm4, %xmm1
	paddd	%xmm8, %xmm1
	addq	$8, %r11
	cmpq	%r11, %r8
	jne	.LBB0_21
	paddd	%xmm2, %xmm1
	pshufd	$238, %xmm1, %xmm2
	paddd	%xmm1, %xmm2
	pshufd	$85, %xmm2, %xmm1
	paddd	%xmm2, %xmm1
	movd	%xmm1, %r11d
	addl	%r11d, %r9d
	incq	%r10
	addq	%rsi, %rdx
	addq	%rsi, %rdi
	cmpq	%rcx, %r10
	jne	.LBB0_20
	jmp	.LBB0_23
.LBB0_13:
	leaq	4(%rdx), %r11
	leaq	4(%rdi), %rbx
	xorl	%r9d, %r9d
	pxor	%xmm0, %xmm0
	xorl	%r14d, %r14d
	.p2align	4
.LBB0_14:
	xorl	%r15d, %r15d
	pxor	%xmm2, %xmm2
	pxor	%xmm1, %xmm1
	.p2align	4
.LBB0_15:
	movd	-4(%rbx,%r15), %xmm3
	movd	(%rbx,%r15), %xmm4
	movd	-4(%r11,%r15), %xmm5
	movd	(%r11,%r15), %xmm6
	movdqa	%xmm3, %xmm7
	pmaxub	%xmm5, %xmm7
	movdqa	%xmm4, %xmm8
	pmaxub	%xmm6, %xmm8
	punpcklbw	%xmm0, %xmm7
	punpcklwd	%xmm0, %xmm7
	punpcklbw	%xmm0, %xmm8
	punpcklwd	%xmm0, %xmm8
	pminub	%xmm5, %xmm3
	pminub	%xmm6, %xmm4
	punpcklbw	%xmm0, %xmm3
	punpcklwd	%xmm0, %xmm3
	psubd	%xmm3, %xmm2
	paddd	%xmm7, %xmm2
	punpcklbw	%xmm0, %xmm4
	punpcklwd	%xmm0, %xmm4
	psubd	%xmm4, %xmm1
	paddd	%xmm8, %xmm1
	addq	$8, %r15
	cmpq	%r15, %r8
	jne	.LBB0_15
	paddd	%xmm2, %xmm1
	pshufd	$238, %xmm1, %xmm2
	paddd	%xmm1, %xmm2
	pshufd	$85, %xmm2, %xmm1
	paddd	%xmm2, %xmm1
	movd	%xmm1, %ebp
	movq	%r8, %r15
	.p2align	4
.LBB0_17:
	movzbl	(%rdi,%r15), %r12d
	movzbl	(%rdx,%r15), %eax
	cmpb	%al, %r12b
	movl	%eax, %r13d
	cmoval	%r12d, %r13d
	movzbl	%r13b, %r13d
	cmovbl	%r12d, %eax
	movzbl	%al, %eax
	subl	%eax, %ebp
	addl	%r13d, %ebp
	incq	%r15
	cmpq	%r15, %r10
	jne	.LBB0_17
	addl	%ebp, %r9d
	incq	%r14
	addq	%rsi, %r11
	addq	%rsi, %rbx
	addq	%rsi, %rdx
	addq	%rsi, %rdi
	cmpq	%rcx, %r14
	jne	.LBB0_14
.LBB0_23:
	movq	56(%rsp), %rax
	movl	%r9d, (%rax)
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_mesad_any, .Lfunc_end0-ouro_mesad_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
