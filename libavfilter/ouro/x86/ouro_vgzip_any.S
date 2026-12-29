/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.text.unlikely.,"ax",@progbits
	.globl	ouro_vgzip_any
	.p2align	4
	.type	ouro_vgzip_any,@function
ouro_vgzip_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$104, %rsp
	movq	%r8, %rbx
	movq	%rdx, %r15
	movq	%rsi, %r13
	movq	%rdi, %r12
	cmpq	$4, %rsi
	jb	.LBB0_25
	movq	%rcx, %rbp
	movq	%r13, %r14
	shrq	$2, %r14
	leaq	-8(,%r14,8), %rax
	leaq	8(%rax), %rcx
	cmpq	%r9, %rcx
	ja	.LBB0_11
	movabsq	$140737488355329, %rcx
	cmpq	%rcx, %rax
	jae	.LBB0_11
	leaq	-4(,%r14,4), %rax
	addq	$4, %rax
	cmpq	%r13, %rax
	ja	.LBB0_11
	cmpq	%rbp, %rax
	ja	.LBB0_11
	movq	%r14, %rax
	decq	%rax
	je	.LBB0_6
	movabsq	$70368744177662, %rax
	andq	%rax, %r14
	pushq	$16
	popq	%rcx
	xorl	%eax, %eax
.LBB0_8:
	movups	-16(%r12,%rcx), %xmm0
	movups	-16(%r15,%rcx), %xmm1
	movaps	%xmm0, %xmm2
	unpcklps	%xmm1, %xmm2
	movups	%xmm2, -32(%rbx,%rcx,2)
	unpckhps	%xmm1, %xmm0
	movups	%xmm0, -16(%rbx,%rcx,2)
	movups	(%r12,%rcx), %xmm0
	movups	(%r15,%rcx), %xmm1
	movaps	%xmm0, %xmm2
	unpcklps	%xmm1, %xmm2
	movups	%xmm2, (%rbx,%rcx,2)
	unpckhps	%xmm1, %xmm0
	movups	%xmm0, 16(%rbx,%rcx,2)
	addq	$2, %rax
	addq	$32, %rcx
	cmpq	%rax, %r14
	jne	.LBB0_8
	jmp	.LBB0_9
.LBB0_6:
	xorl	%eax, %eax
.LBB0_9:
	testb	$4, %r13b
	je	.LBB0_25
	movq	%rax, %rcx
	shlq	$4, %rcx
	movups	(%r12,%rcx), %xmm0
	movups	(%r15,%rcx), %xmm1
	movaps	%xmm0, %xmm2
	unpcklps	%xmm1, %xmm2
	shlq	$5, %rax
	movups	%xmm2, (%rbx,%rax)
	unpckhps	%xmm1, %xmm0
	movups	%xmm0, 16(%rbx,%rax)
.LBB0_25:
	movq	%r13, %rax
	andq	$3, %rax
	je	.LBB0_29
	movabsq	$281474976710652, %rcx
	andq	%rcx, %r13
	movl	(%r12,%r13,4), %ecx
	movl	%ecx, (%rbx,%r13,8)
	movl	(%r15,%r13,4), %ecx
	movl	%ecx, 4(%rbx,%r13,8)
	cmpl	$1, %eax
	je	.LBB0_29
	movl	4(%r12,%r13,4), %ecx
	movl	%ecx, 8(%rbx,%r13,8)
	movl	4(%r15,%r13,4), %ecx
	movl	%ecx, 12(%rbx,%r13,8)
	cmpl	$2, %eax
	je	.LBB0_29
	movl	8(%r12,%r13,4), %eax
	movl	%eax, 16(%rbx,%r13,8)
	movl	8(%r15,%r13,4), %eax
	movl	%eax, 20(%rbx,%r13,8)
.LBB0_29:
	addq	$104, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB0_11:
	leaq	-3(%r13), %rax
	xorl	%ecx, %ecx
	movq	%rbp, %r8
	subq	$3, %r8
	cmovbq	%rcx, %r8
	movq	%r9, %rsi
	subq	$3, %rsi
	cmovbq	%rcx, %rsi
.LBB0_12:
	leaq	(,%rcx,4), %rdx
	cmpq	%rax, %rdx
	jae	.LBB0_14
	movups	(%r12,%rdx,4), %xmm1
.LBB0_15:
	cmpq	%r8, %rdx
	jae	.LBB0_17
	movups	(%r15,%rdx,4), %xmm2
.LBB0_18:
	leaq	(,%rcx,8), %rdx
	movaps	%xmm1, %xmm0
	unpcklps	%xmm2, %xmm0
	cmpq	%rsi, %rdx
	jae	.LBB0_20
	movups	%xmm0, (%rbx,%rdx,4)
.LBB0_21:
	orq	$4, %rdx
	unpckhps	%xmm2, %xmm1
	cmpq	%rsi, %rdx
	jae	.LBB0_23
	movups	%xmm1, (%rbx,%rdx,4)
.LBB0_24:
	incq	%rcx
	cmpq	%r14, %rcx
	jne	.LBB0_12
	jmp	.LBB0_25
.LBB0_14:
	movq	%r12, %rdi
	movq	%rsi, 8(%rsp)
	movq	%r13, %rsi
	movq	%r8, 16(%rsp)
	movq	%rdx, 48(%rsp)
	movq	48(%rsp), %rdx
	movq	%r9, 40(%rsp)
	movq	%rax, 32(%rsp)
	movq	%rcx, 24(%rsp)
	callq	ouro.sixteen.i32
	movq	48(%rsp), %rdx
	movq	8(%rsp), %rsi
	movq	16(%rsp), %r8
	movq	24(%rsp), %rcx
	movq	32(%rsp), %rax
	movq	40(%rsp), %r9
	movaps	%xmm0, %xmm1
	jmp	.LBB0_15
.LBB0_17:
	movq	%r15, %rdi
	movq	%rsi, 8(%rsp)
	movq	%rbp, %rsi
	movq	%r8, 16(%rsp)
	movq	%r9, 40(%rsp)
	movq	%rax, 32(%rsp)
	movq	%rcx, 24(%rsp)
	movaps	%xmm1, 48(%rsp)
	callq	ouro.sixteen.i32
	movaps	48(%rsp), %xmm1
	movq	8(%rsp), %rsi
	movq	16(%rsp), %r8
	movq	24(%rsp), %rcx
	movq	32(%rsp), %rax
	movq	40(%rsp), %r9
	movaps	%xmm0, %xmm2
	jmp	.LBB0_18
.LBB0_20:
	movq	%rbx, %rdi
	movq	%rsi, 8(%rsp)
	movq	%r9, %rsi
	movq	%r8, 16(%rsp)
	movq	%r9, 40(%rsp)
	movq	%rax, 32(%rsp)
	movq	%rcx, 24(%rsp)
	movaps	%xmm1, 48(%rsp)
	movq	%rdx, 72(%rsp)
	movaps	%xmm2, 80(%rsp)
	callq	ouro.lay.sixteen.i32
	movaps	80(%rsp), %xmm2
	movq	72(%rsp), %rdx
	movaps	48(%rsp), %xmm1
	movq	8(%rsp), %rsi
	movq	16(%rsp), %r8
	movq	24(%rsp), %rcx
	movq	32(%rsp), %rax
	movq	40(%rsp), %r9
	jmp	.LBB0_21
.LBB0_23:
	movq	%rbx, %rdi
	movq	%rsi, 8(%rsp)
	movq	%r9, %rsi
	movq	%r8, 16(%rsp)
	movaps	%xmm1, %xmm0
	movq	%r9, 40(%rsp)
	movq	%rax, 32(%rsp)
	movq	%rcx, 24(%rsp)
	callq	ouro.lay.sixteen.i32
	movq	8(%rsp), %rsi
	movq	16(%rsp), %r8
	movq	24(%rsp), %rcx
	movq	32(%rsp), %rax
	movq	40(%rsp), %r9
	jmp	.LBB0_24
.Lfunc_end0:
	.size	ouro_vgzip_any, .Lfunc_end0-ouro_vgzip_any
	.p2align	4
	.type	ouro.sixteen.i32,@function
ouro.sixteen.i32:
	xorps	%xmm0, %xmm0
	cmpq	%rsi, %rdx
	jae	.LBB1_2
	movss	(%rdi,%rdx,4), %xmm0
.LBB1_2:
	leaq	1(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_4
	movss	4(%rdi,%rdx,4), %xmm1
	movlhps	%xmm0, %xmm1
	shufps	$226, %xmm0, %xmm1
	movaps	%xmm1, %xmm0
.LBB1_4:
	leaq	2(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_6
	movss	8(%rdi,%rdx,4), %xmm1
	shufps	$48, %xmm0, %xmm1
	shufps	$132, %xmm1, %xmm0
.LBB1_6:
	leaq	3(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_8
	movss	12(%rdi,%rdx,4), %xmm1
	shufps	$228, %xmm0, %xmm1
	shufps	$36, %xmm1, %xmm0
.LBB1_8:
	retq
.Lfunc_end1:
	.size	ouro.sixteen.i32, .Lfunc_end1-ouro.sixteen.i32
	.p2align	4
	.type	ouro.lay.sixteen.i32,@function
ouro.lay.sixteen.i32:
	cmpq	%rsi, %rdx
	jae	.LBB2_2
	movd	%xmm0, (%rdi,%rdx,4)
.LBB2_2:
	leaq	1(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_4
	pshufd	$85, %xmm0, %xmm1
	movd	%xmm1, 4(%rdi,%rdx,4)
.LBB2_4:
	leaq	2(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_6
	pshufd	$238, %xmm0, %xmm1
	movd	%xmm1, 8(%rdi,%rdx,4)
.LBB2_6:
	leaq	3(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_8
	pshufd	$255, %xmm0, %xmm0
	movd	%xmm0, 12(%rdi,%rdx,4)
.LBB2_8:
	retq
.Lfunc_end2:
	.size	ouro.lay.sixteen.i32, .Lfunc_end2-ouro.lay.sixteen.i32
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
