/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.text.unlikely.,"ax",@progbits
	.globl	ouro_bilback_any
	.p2align	4
	.type	ouro_bilback_any,@function
ouro_bilback_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$344, %rsp
	movq	%rdi, 40(%rsp)
	movslq	4(%rdx), %rax
	shlq	$30, %rax
	movl	$3221225472, %r11d
	addq	%rax, %r11
	sarq	$32, %r11
	xorl	%eax, %eax
	movq	%rsi, %rcx
	subq	$3, %rcx
	cmovbq	%rax, %rcx
	movq	%rcx, 120(%rsp)
	movq	%r9, %rcx
	subq	$3, %rcx
	cmovbq	%rax, %rcx
	movq	%rcx, 56(%rsp)
	testq	%r11, %r11
	jle	.LBB0_38
	movq	%rsi, %rdi
	movslq	(%rdx), %r14
	leaq	-1(%r11), %rax
	shlq	$6, %rax
	orq	$52, %rax
	movq	%rax, 232(%rsp)
	leaq	-4(,%r11,4), %rax
	leaq	(%r14,%r14), %rcx
	leaq	(%r14,%r11,4), %rdx
	movq	%rdx, 248(%rsp)
	leaq	(%rax,%r14,2), %rdx
	addq	$4, %rdx
	movq	%rdx, 264(%rsp)
	addq	$4, %rax
	movq	%rax, 224(%rsp)
	leaq	(%r14,%r14,2), %rax
	leaq	(%rax,%r11,4), %rdx
	movq	%rdx, 296(%rsp)
	movq	%r14, %rdx
	notq	%rdx
	movq	%rdx, 240(%rsp)
	movq	%rcx, 216(%rsp)
	notq	%rcx
	movq	%rcx, 256(%rsp)
	movq	%rax, 208(%rsp)
	notq	%rax
	movq	%rax, 272(%rsp)
	imulq	$12, %r14, %rbp
	leaq	(%r8,%rbp), %rax
	movq	%rax, 200(%rsp)
	leaq	(,%r14,4), %rax
	movq	%rax, 288(%rsp)
	movq	%r14, %rax
	shlq	$4, %rax
	movq	%rax, 280(%rsp)
	leaq	(%r8,%r14,8), %rax
	movq	%rax, 192(%rsp)
	leaq	(%r8,%r14,4), %rax
	movq	%rax, 184(%rsp)
	movq	40(%rsp), %rax
	leaq	192(%rax), %r15
	pushq	$32
	popq	%rax
	xorl	%r12d, %r12d
	movq	%r8, %rbx
	xorl	%r13d, %r13d
.LBB0_2:
	movq	%rax, 152(%rsp)
	leaq	(,%r13,4), %rax
	imulq	%r14, %rax
	movq	296(%rsp), %rcx
	addq	%rax, %rcx
	cmpq	%r9, %rcx
	jg	.LBB0_11
	cmpq	272(%rsp), %rax
	jle	.LBB0_11
	movq	264(%rsp), %rcx
	addq	%rax, %rcx
	cmpq	%r9, %rcx
	jg	.LBB0_11
	cmpq	256(%rsp), %rax
	jle	.LBB0_11
	movq	248(%rsp), %rcx
	addq	%rax, %rcx
	cmpq	%r9, %rcx
	jg	.LBB0_11
	cmpq	240(%rsp), %rax
	jle	.LBB0_11
	testq	%rax, %rax
	js	.LBB0_11
	movq	232(%rsp), %rcx
	leaq	(%rcx,%r13,4), %rcx
	cmpq	%rdi, %rcx
	ja	.LBB0_11
	addq	224(%rsp), %rax
	movq	%r11, %rcx
	movq	%r15, %rdx
	movq	%rbx, %rsi
	cmpq	%r9, %rax
	jg	.LBB0_11
.LBB0_39:
	movups	-192(%rdx), %xmm0
	movups	-128(%rdx), %xmm1
	movups	-64(%rdx), %xmm2
	movups	(%rdx), %xmm3
	movaps	%xmm0, %xmm4
	unpcklps	%xmm2, %xmm4
	unpckhps	%xmm2, %xmm0
	movaps	%xmm1, %xmm2
	unpcklps	%xmm3, %xmm2
	unpckhps	%xmm3, %xmm1
	movaps	%xmm4, %xmm3
	unpcklps	%xmm2, %xmm3
	movups	%xmm3, (%rsi)
	unpckhps	%xmm2, %xmm4
	movups	%xmm4, (%rsi,%r14,4)
	movaps	%xmm0, %xmm2
	unpcklps	%xmm1, %xmm2
	movups	%xmm2, (%rsi,%r14,8)
	unpckhps	%xmm1, %xmm0
	movups	%xmm0, (%rsi,%rbp)
	addq	$16, %rsi
	addq	$256, %rdx
	decq	%rcx
	jne	.LBB0_39
.LBB0_37:
	incq	%r13
	movq	152(%rsp), %rax
	addq	$4, %rax
	addq	288(%rsp), %r12
	addq	280(%rsp), %rbx
	addq	$16, %r15
	cmpq	$4, %r13
	jne	.LBB0_2
	jmp	.LBB0_38
.LBB0_11:
	movq	%r12, %rsi
	movq	152(%rsp), %rax
	movq	%r11, %rcx
	movq	%r8, 48(%rsp)
.LBB0_12:
	movq	%rcx, 144(%rsp)
	movq	%rax, %r10
	leaq	-32(%rax), %rdx
	movq	120(%rsp), %rax
	cmpq	%rax, %rdx
	movq	%r10, 88(%rsp)
	jae	.LBB0_13
	movq	40(%rsp), %rcx
	movups	-128(%rcx,%r10,4), %xmm1
	movq	%r10, %rcx
.LBB0_15:
	leaq	-16(%rcx), %rdx
	cmpq	%rax, %rdx
	jae	.LBB0_16
	movq	%rcx, %r10
	movq	40(%rsp), %rcx
	movups	-64(%rcx,%r10,4), %xmm2
	movq	%r10, %rdx
.LBB0_18:
	cmpq	%rax, %rdx
	movq	56(%rsp), %rcx
	jae	.LBB0_19
	movq	40(%rsp), %r10
	movups	(%r10,%rdx,4), %xmm3
.LBB0_21:
	leaq	16(%rdx), %r10
	cmpq	%rax, %r10
	jae	.LBB0_22
	movq	40(%rsp), %rax
	movups	64(%rax,%rdx,4), %xmm4
.LBB0_24:
	movaps	%xmm1, %xmm5
	unpcklps	%xmm3, %xmm5
	movaps	%xmm2, %xmm6
	unpcklps	%xmm4, %xmm6
	movaps	%xmm5, %xmm0
	unpcklps	%xmm6, %xmm0
	cmpq	%rcx, %rsi
	jae	.LBB0_25
	movups	%xmm0, (%r8,%rsi,4)
.LBB0_27:
	leaq	(%r14,%rsi), %rdx
	unpckhps	%xmm6, %xmm5
	cmpq	%rcx, %rdx
	jae	.LBB0_28
	movq	184(%rsp), %rax
	movups	%xmm5, (%rax,%rsi,4)
.LBB0_30:
	unpckhps	%xmm3, %xmm1
	unpckhps	%xmm4, %xmm2
	movq	216(%rsp), %rax
	leaq	(%rax,%rsi), %rdx
	movaps	%xmm1, %xmm0
	unpcklps	%xmm2, %xmm0
	cmpq	%rcx, %rdx
	jae	.LBB0_31
	movq	192(%rsp), %rax
	movups	%xmm0, (%rax,%rsi,4)
.LBB0_33:
	movq	208(%rsp), %rax
	leaq	(%rax,%rsi), %rdx
	unpckhps	%xmm2, %xmm1
	cmpq	%rcx, %rdx
	jae	.LBB0_34
	movq	200(%rsp), %rax
	movups	%xmm1, (%rax,%rsi,4)
.LBB0_36:
	movq	144(%rsp), %rcx
	movq	88(%rsp), %rax
	addq	$64, %rax
	addq	$4, %rsi
	decq	%rcx
	movq	48(%rsp), %r8
	jne	.LBB0_12
	jmp	.LBB0_37
.LBB0_13:
	movq	%rdi, 8(%rsp)
	movq	40(%rsp), %rdi
	movq	%rsi, 16(%rsp)
	movq	8(%rsp), %rsi
	movq	%r9, 32(%rsp)
	movq	%r11, 24(%rsp)
	callq	ouro.sixteen.i32
	movq	16(%rsp), %rsi
	movq	120(%rsp), %rax
	movq	24(%rsp), %r11
	movq	8(%rsp), %rdi
	movq	48(%rsp), %r8
	movq	32(%rsp), %r9
	movaps	%xmm0, %xmm1
	movq	88(%rsp), %rcx
	jmp	.LBB0_15
.LBB0_16:
	movq	%rdi, 8(%rsp)
	movq	40(%rsp), %rdi
	movq	%rsi, 16(%rsp)
	movq	8(%rsp), %rsi
	movq	%r9, 32(%rsp)
	movq	%r11, 24(%rsp)
	movaps	%xmm1, 64(%rsp)
	callq	ouro.sixteen.i32
	movaps	64(%rsp), %xmm1
	movq	16(%rsp), %rsi
	movq	120(%rsp), %rax
	movq	24(%rsp), %r11
	movq	8(%rsp), %rdi
	movq	48(%rsp), %r8
	movq	32(%rsp), %r9
	movaps	%xmm0, %xmm2
	movq	88(%rsp), %rdx
	jmp	.LBB0_18
.LBB0_19:
	movq	%rdi, 8(%rsp)
	movq	40(%rsp), %rdi
	movq	%rsi, 16(%rsp)
	movq	8(%rsp), %rsi
	movq	88(%rsp), %rdx
	movq	%r9, 32(%rsp)
	movq	%r11, 24(%rsp)
	movaps	%xmm1, 64(%rsp)
	movaps	%xmm2, 96(%rsp)
	callq	ouro.sixteen.i32
	movaps	96(%rsp), %xmm2
	movaps	64(%rsp), %xmm1
	movq	88(%rsp), %rdx
	movq	16(%rsp), %rsi
	movq	56(%rsp), %rcx
	movq	120(%rsp), %rax
	movq	24(%rsp), %r11
	movq	8(%rsp), %rdi
	movq	48(%rsp), %r8
	movq	32(%rsp), %r9
	movaps	%xmm0, %xmm3
	jmp	.LBB0_21
.LBB0_22:
	movq	%rdi, 8(%rsp)
	movq	40(%rsp), %rdi
	movq	%rsi, 16(%rsp)
	movq	8(%rsp), %rsi
	movq	%r10, %rdx
	movq	%r9, 32(%rsp)
	movq	%r11, 24(%rsp)
	movaps	%xmm1, 64(%rsp)
	movaps	%xmm2, 96(%rsp)
	movaps	%xmm3, 128(%rsp)
	callq	ouro.sixteen.i32
	movaps	128(%rsp), %xmm3
	movaps	96(%rsp), %xmm2
	movaps	64(%rsp), %xmm1
	movq	16(%rsp), %rsi
	movq	56(%rsp), %rcx
	movq	24(%rsp), %r11
	movq	8(%rsp), %rdi
	movq	48(%rsp), %r8
	movq	32(%rsp), %r9
	movaps	%xmm0, %xmm4
	jmp	.LBB0_24
.LBB0_25:
	movq	%rdi, 8(%rsp)
	movq	%r8, %rdi
	movq	%rsi, 16(%rsp)
	movq	%r9, %rsi
	movq	16(%rsp), %rdx
	movq	%r9, 32(%rsp)
	movq	%r11, 24(%rsp)
	movaps	%xmm1, 64(%rsp)
	movaps	%xmm2, 96(%rsp)
	movaps	%xmm3, 128(%rsp)
	movaps	%xmm4, 160(%rsp)
	movaps	%xmm5, 320(%rsp)
	movaps	%xmm6, 304(%rsp)
	callq	ouro.lay.sixteen.i32
	movaps	304(%rsp), %xmm6
	movaps	320(%rsp), %xmm5
	movaps	160(%rsp), %xmm4
	movaps	128(%rsp), %xmm3
	movaps	96(%rsp), %xmm2
	movaps	64(%rsp), %xmm1
	movq	16(%rsp), %rsi
	movq	56(%rsp), %rcx
	movq	24(%rsp), %r11
	movq	8(%rsp), %rdi
	movq	48(%rsp), %r8
	movq	32(%rsp), %r9
	jmp	.LBB0_27
.LBB0_28:
	movq	%rdi, 8(%rsp)
	movq	%r8, %rdi
	movq	%rsi, 16(%rsp)
	movq	%r9, %rsi
	movaps	%xmm5, %xmm0
	movq	%r9, 32(%rsp)
	movq	%r11, 24(%rsp)
	movaps	%xmm1, 64(%rsp)
	movaps	%xmm2, 96(%rsp)
	movaps	%xmm3, 128(%rsp)
	movaps	%xmm4, 160(%rsp)
	callq	ouro.lay.sixteen.i32
	movaps	160(%rsp), %xmm4
	movaps	128(%rsp), %xmm3
	movaps	96(%rsp), %xmm2
	movaps	64(%rsp), %xmm1
	movq	16(%rsp), %rsi
	movq	56(%rsp), %rcx
	movq	24(%rsp), %r11
	movq	8(%rsp), %rdi
	movq	32(%rsp), %r9
	jmp	.LBB0_30
.LBB0_31:
	movq	%rdi, 8(%rsp)
	movq	48(%rsp), %rdi
	movq	%rsi, 16(%rsp)
	movq	%r9, %rsi
	movq	%r9, 32(%rsp)
	movq	%r11, 24(%rsp)
	movaps	%xmm1, 64(%rsp)
	movaps	%xmm2, 96(%rsp)
	callq	ouro.lay.sixteen.i32
	movaps	96(%rsp), %xmm2
	movaps	64(%rsp), %xmm1
	movq	16(%rsp), %rsi
	movq	56(%rsp), %rcx
	movq	24(%rsp), %r11
	movq	8(%rsp), %rdi
	movq	32(%rsp), %r9
	jmp	.LBB0_33
.LBB0_34:
	movq	%rdi, 8(%rsp)
	movq	48(%rsp), %rdi
	movq	%rsi, 16(%rsp)
	movq	%r9, %rsi
	movaps	%xmm1, %xmm0
	movq	%r9, 32(%rsp)
	movq	%r11, 24(%rsp)
	callq	ouro.lay.sixteen.i32
	movq	16(%rsp), %rsi
	movq	24(%rsp), %r11
	movq	8(%rsp), %rdi
	movq	32(%rsp), %r9
	jmp	.LBB0_36
.LBB0_38:
	addq	$344, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_bilback_any, .Lfunc_end0-ouro_bilback_any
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
