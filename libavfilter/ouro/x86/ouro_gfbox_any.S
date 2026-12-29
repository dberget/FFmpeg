/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_gfbox_any
	.p2align	4
	.type	ouro_gfbox_any,@function
ouro_gfbox_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$72, %rsp
	movq	%rdx, 64(%rsp)
	movq	%rdi, 32(%rsp)
	movq	128(%rsp), %rbx
	movslq	(%r8), %r12
	movslq	4(%r8), %r14
	testq	%r12, %r12
	jle	.LBB0_2
	leaq	(,%r12,4), %rdx
	movq	%rbx, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB0_2:
	leaq	1(,%r14,2), %rax
	testl	%r14d, %r14d
	js	.LBB0_17
	movq	%r14, %r13
	addq	%r14, %r13
	leaq	-7(%r13), %rdx
	cmpq	$7, %rdx
	movl	$7, %esi
	cmovlq	%rdx, %rsi
	movq	%r13, %rcx
	subq	%rsi, %rcx
	andq	$-8, %rcx
	subq	%rcx, %rdx
	addq	$8, %rcx
	xorl	%edi, %edi
	cmpl	$4, %r14d
	cmovbq	%rax, %rdx
	setb	%sil
	cmovbq	%rdi, %rcx
	testl	%r12d, %r12d
	setle	%r8b
	orb	%sil, %r8b
	movb	%r8b, 7(%rsp)
	movl	%r12d, %r9d
	andl	$2147483644, %r9d
	movl	%r12d, %esi
	andl	$2147483640, %esi
	movq	%rsi, 8(%rsp)
	movl	%r12d, %r11d
	shrl	$2, %r11d
	andl	$536870911, %r11d
	shlq	$4, %r11
	movq	32(%rsp), %rsi
	leaq	28(%rsi), %r8
	movq	%r8, 56(%rsp)
	leaq	16(%rsi), %r8
	movq	%r8, 24(%rsp)
	movl	%r12d, %r15d
	shrl	$3, %r15d
	andl	$268435455, %r15d
	shlq	$5, %r15
	leaq	24(%rsi), %r8
	movq	%r8, 16(%rsp)
	leaq	8(%rsi), %r8
	movq	%r8, 48(%rsp)
	addq	$32, %rsi
	movq	%rsi, 40(%rsp)
	jmp	.LBB0_4
	.p2align	4
.LBB0_54:
	cmpq	%r13, %rdi
	leaq	1(%rdi), %rdi
	je	.LBB0_17
.LBB0_4:
	movq	64(%rsp), %rsi
	movslq	(%rsi,%rdi,4), %r10
	movq	%rcx, %rsi
	movq	%rdx, %r8
	cmpb	$0, 7(%rsp)
	je	.LBB0_5
.LBB0_11:
	addq	%r10, %rsi
	cmpq	$7, %r8
	je	.LBB0_38
	cmpq	$5, %r8
	je	.LBB0_30
	cmpq	$3, %r8
	jne	.LBB0_46
	testl	%r12d, %r12d
	jle	.LBB0_54
	cmpl	$8, %r12d
	jae	.LBB0_25
	xorl	%r8d, %r8d
	jmp	.LBB0_28
	.p2align	4
.LBB0_5:
	movq	56(%rsp), %rsi
	leaq	(%rsi,%r10,4), %rbp
	movq	24(%rsp), %rsi
	leaq	(%rsi,%r10,4), %r14
	xorl	%esi, %esi
	jmp	.LBB0_6
	.p2align	4
.LBB0_10:
	addq	$8, %rsi
	movq	%rax, %r8
	subq	%rsi, %r8
	addq	$32, %rbp
	addq	$32, %r14
	cmpq	$7, %r8
	jle	.LBB0_11
.LBB0_6:
	xorl	%r8d, %r8d
	cmpl	$4, %r12d
	jb	.LBB0_9
	.p2align	4
.LBB0_7:
	movups	(%rbx,%r8), %xmm0
	movups	-28(%rbp,%r8), %xmm1
	addps	%xmm0, %xmm1
	movups	-24(%rbp,%r8), %xmm0
	addps	%xmm1, %xmm0
	movups	-20(%rbp,%r8), %xmm1
	addps	%xmm0, %xmm1
	movups	-16(%rbp,%r8), %xmm0
	addps	%xmm1, %xmm0
	movups	-12(%rbp,%r8), %xmm1
	addps	%xmm0, %xmm1
	movups	-8(%rbp,%r8), %xmm0
	addps	%xmm1, %xmm0
	movups	-4(%rbp,%r8), %xmm1
	addps	%xmm0, %xmm1
	movups	(%rbp,%r8), %xmm0
	addps	%xmm1, %xmm0
	movups	%xmm0, (%rbx,%r8)
	addq	$16, %r8
	cmpq	%r8, %r11
	jne	.LBB0_7
	movq	%r9, %r8
	cmpq	%r12, %r9
	je	.LBB0_10
	.p2align	4
.LBB0_9:
	movss	(%rbx,%r8,4), %xmm0
	addss	-16(%r14,%r8,4), %xmm0
	addss	-12(%r14,%r8,4), %xmm0
	addss	-8(%r14,%r8,4), %xmm0
	addss	-4(%r14,%r8,4), %xmm0
	addss	(%r14,%r8,4), %xmm0
	addss	4(%r14,%r8,4), %xmm0
	addss	8(%r14,%r8,4), %xmm0
	addss	12(%r14,%r8,4), %xmm0
	movss	%xmm0, (%rbx,%r8,4)
	incq	%r8
	cmpq	%r8, %r12
	jne	.LBB0_9
	jmp	.LBB0_10
	.p2align	4
.LBB0_30:
	testl	%r12d, %r12d
	jle	.LBB0_54
	cmpl	$8, %r12d
	jae	.LBB0_33
	xorl	%r8d, %r8d
	jmp	.LBB0_36
	.p2align	4
.LBB0_38:
	testl	%r12d, %r12d
	jle	.LBB0_54
	cmpl	$4, %r12d
	jae	.LBB0_41
	xorl	%r8d, %r8d
	jmp	.LBB0_44
	.p2align	4
.LBB0_46:
	testl	%r12d, %r12d
	jle	.LBB0_54
	cmpl	$8, %r12d
	jae	.LBB0_49
	xorl	%r8d, %r8d
	jmp	.LBB0_52
.LBB0_33:
	movq	40(%rsp), %r8
	leaq	(%r8,%rsi,4), %r10
	xorl	%r14d, %r14d
	.p2align	4
.LBB0_34:
	movups	(%rbx,%r14), %xmm0
	movups	16(%rbx,%r14), %xmm1
	movups	-16(%r10,%r14), %xmm2
	movups	-32(%r10,%r14), %xmm3
	addps	%xmm0, %xmm3
	movups	-28(%r10,%r14), %xmm0
	addps	%xmm3, %xmm0
	movups	-24(%r10,%r14), %xmm3
	addps	%xmm0, %xmm3
	movups	-20(%r10,%r14), %xmm0
	addps	%xmm3, %xmm0
	addps	%xmm2, %xmm1
	movups	-12(%r10,%r14), %xmm3
	addps	%xmm1, %xmm3
	movups	-8(%r10,%r14), %xmm1
	addps	%xmm3, %xmm1
	movups	-4(%r10,%r14), %xmm3
	addps	%xmm1, %xmm3
	movups	(%r10,%r14), %xmm1
	addps	%xmm3, %xmm1
	addps	%xmm2, %xmm0
	movups	%xmm0, (%rbx,%r14)
	movups	%xmm1, 16(%rbx,%r14)
	addq	$32, %r14
	cmpq	%r14, %r15
	jne	.LBB0_34
	movq	8(%rsp), %r10
	movq	%r10, %r8
	cmpq	%r12, %r10
	je	.LBB0_54
.LBB0_36:
	movq	24(%rsp), %r10
	leaq	(%r10,%rsi,4), %rsi
	.p2align	4
.LBB0_37:
	movss	(%rbx,%r8,4), %xmm0
	addss	-16(%rsi,%r8,4), %xmm0
	addss	-12(%rsi,%r8,4), %xmm0
	addss	-8(%rsi,%r8,4), %xmm0
	addss	-4(%rsi,%r8,4), %xmm0
	addss	(%rsi,%r8,4), %xmm0
	movss	%xmm0, (%rbx,%r8,4)
	incq	%r8
	cmpq	%r8, %r12
	jne	.LBB0_37
	jmp	.LBB0_54
.LBB0_41:
	movq	16(%rsp), %r8
	leaq	(%r8,%rsi,4), %r8
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_42:
	movups	(%rbx,%r10), %xmm0
	movups	-24(%r8,%r10), %xmm1
	addps	%xmm0, %xmm1
	movups	-20(%r8,%r10), %xmm0
	addps	%xmm1, %xmm0
	movups	-16(%r8,%r10), %xmm1
	addps	%xmm0, %xmm1
	movups	-12(%r8,%r10), %xmm0
	addps	%xmm1, %xmm0
	movups	-8(%r8,%r10), %xmm1
	addps	%xmm0, %xmm1
	movups	-4(%r8,%r10), %xmm0
	addps	%xmm1, %xmm0
	movups	(%r8,%r10), %xmm1
	addps	%xmm0, %xmm1
	movups	%xmm1, (%rbx,%r10)
	addq	$16, %r10
	cmpq	%r10, %r11
	jne	.LBB0_42
	movq	%r9, %r8
	cmpq	%r12, %r9
	je	.LBB0_54
.LBB0_44:
	movq	16(%rsp), %r10
	leaq	(%r10,%rsi,4), %rsi
	.p2align	4
.LBB0_45:
	movss	(%rbx,%r8,4), %xmm0
	addss	-24(%rsi,%r8,4), %xmm0
	addss	-20(%rsi,%r8,4), %xmm0
	addss	-16(%rsi,%r8,4), %xmm0
	addss	-12(%rsi,%r8,4), %xmm0
	addss	-8(%rsi,%r8,4), %xmm0
	addss	-4(%rsi,%r8,4), %xmm0
	addss	(%rsi,%r8,4), %xmm0
	movss	%xmm0, (%rbx,%r8,4)
	incq	%r8
	cmpq	%r8, %r12
	jne	.LBB0_45
	jmp	.LBB0_54
.LBB0_25:
	movq	16(%rsp), %r8
	leaq	(%r8,%rsi,4), %r8
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_26:
	movups	(%rbx,%r10), %xmm0
	movups	16(%rbx,%r10), %xmm1
	movups	-24(%r8,%r10), %xmm2
	addps	%xmm0, %xmm2
	movups	-20(%r8,%r10), %xmm0
	addps	%xmm2, %xmm0
	movups	-16(%r8,%r10), %xmm2
	addps	%xmm0, %xmm2
	movups	-8(%r8,%r10), %xmm0
	addps	%xmm1, %xmm0
	movups	-4(%r8,%r10), %xmm1
	addps	%xmm0, %xmm1
	movups	(%r8,%r10), %xmm0
	addps	%xmm1, %xmm0
	movups	%xmm2, (%rbx,%r10)
	movups	%xmm0, 16(%rbx,%r10)
	addq	$32, %r10
	cmpq	%r10, %r15
	jne	.LBB0_26
	movq	8(%rsp), %r10
	movq	%r10, %r8
	cmpq	%r12, %r10
	je	.LBB0_54
.LBB0_28:
	movq	48(%rsp), %r10
	leaq	(%r10,%rsi,4), %rsi
	.p2align	4
.LBB0_29:
	movss	(%rbx,%r8,4), %xmm0
	addss	-8(%rsi,%r8,4), %xmm0
	addss	-4(%rsi,%r8,4), %xmm0
	addss	(%rsi,%r8,4), %xmm0
	movss	%xmm0, (%rbx,%r8,4)
	incq	%r8
	cmpq	%r8, %r12
	jne	.LBB0_29
	jmp	.LBB0_54
.LBB0_49:
	movq	24(%rsp), %r8
	leaq	(%r8,%rsi,4), %r8
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_50:
	movups	(%rbx,%r10), %xmm0
	movups	16(%rbx,%r10), %xmm1
	movups	-16(%r8,%r10), %xmm2
	addps	%xmm0, %xmm2
	movups	(%r8,%r10), %xmm0
	addps	%xmm1, %xmm0
	movups	%xmm2, (%rbx,%r10)
	movups	%xmm0, 16(%rbx,%r10)
	addq	$32, %r10
	cmpq	%r10, %r15
	jne	.LBB0_50
	movq	8(%rsp), %r10
	movq	%r10, %r8
	cmpq	%r12, %r10
	je	.LBB0_54
.LBB0_52:
	movq	32(%rsp), %r10
	leaq	(%r10,%rsi,4), %rsi
	.p2align	4
.LBB0_53:
	movss	(%rbx,%r8,4), %xmm0
	addss	(%rsi,%r8,4), %xmm0
	movss	%xmm0, (%rbx,%r8,4)
	incq	%r8
	cmpq	%r8, %r12
	jne	.LBB0_53
	jmp	.LBB0_54
.LBB0_17:
	testl	%r12d, %r12d
	jle	.LBB0_24
	imulq	%rax, %rax
	xorps	%xmm0, %xmm0
	cvtsi2sd	%rax, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cmpl	$4, %r12d
	jae	.LBB0_20
	xorl	%eax, %eax
	jmp	.LBB0_23
.LBB0_20:
	movl	%r12d, %eax
	andl	$2147483644, %eax
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	movl	%r12d, %ecx
	shrl	$2, %ecx
	andl	$536870911, %ecx
	shlq	$4, %rcx
	xorl	%edx, %edx
	.p2align	4
.LBB0_21:
	movups	(%rbx,%rdx), %xmm2
	divps	%xmm1, %xmm2
	movups	%xmm2, (%rbx,%rdx)
	addq	$16, %rdx
	cmpq	%rdx, %rcx
	jne	.LBB0_21
	cmpq	%r12, %rax
	je	.LBB0_24
	.p2align	4
.LBB0_23:
	movss	(%rbx,%rax,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rbx,%rax,4)
	incq	%rax
	cmpq	%rax, %r12
	jne	.LBB0_23
.LBB0_24:
	addq	$72, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_gfbox_any, .Lfunc_end0-ouro_gfbox_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
