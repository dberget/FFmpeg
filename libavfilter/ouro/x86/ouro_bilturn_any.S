/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.text.unlikely.,"ax",@progbits
	.globl	ouro_bilturn_any
	.p2align	4
	.type	ouro_bilturn_any,@function
ouro_bilturn_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$328, %rsp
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
	jle	.LBB0_37
	movq	%rdi, %r10
	movq	%rsi, %rdi
	movslq	(%rdx), %r12
	leaq	-1(%r11), %rax
	leaq	-4(,%r11,4), %rcx
	leaq	(%r12,%r12), %rdx
	shlq	$6, %rax
	orq	$52, %rax
	movq	%rax, 280(%rsp)
	leaq	(%r12,%r11,4), %rax
	movq	%rax, 216(%rsp)
	leaq	(%rcx,%r12,2), %rax
	addq	$4, %rax
	movq	%rax, 240(%rsp)
	addq	$4, %rcx
	movq	%rcx, 224(%rsp)
	leaq	(%r12,%r12,2), %rax
	leaq	(%rax,%r11,4), %rcx
	movq	%rcx, 256(%rsp)
	movq	%rdx, 208(%rsp)
	notq	%rdx
	movq	%rdx, 232(%rsp)
	movq	%rax, 200(%rsp)
	notq	%rax
	movq	%rax, 248(%rsp)
	imulq	$12, %r12, %rbx
	leaq	(%r10,%rbx), %rax
	movq	%rax, 192(%rsp)
	leaq	(,%r12,4), %rax
	movq	%rax, 272(%rsp)
	leaq	(%r10,%r12,8), %rax
	movq	%rax, 184(%rsp)
	movq	%r12, %rax
	shlq	$4, %rax
	movq	%rax, 264(%rsp)
	leaq	(%r10,%r12,4), %rax
	movq	%rax, 176(%rsp)
	leaq	192(%r8), %r13
	pushq	$32
	popq	%rax
	xorl	%r14d, %r14d
	movq	%r10, %r15
	xorl	%ebp, %ebp
.LBB0_2:
	movq	%rax, 152(%rsp)
	movq	280(%rsp), %rax
	leaq	(%rax,%rbp,4), %rax
	cmpq	%r9, %rax
	ja	.LBB0_10
	leaq	(,%rbp,4), %rsi
	imulq	%r12, %rsi
	movq	256(%rsp), %rax
	addq	%rsi, %rax
	cmpq	%rdi, %rax
	jg	.LBB0_10
	cmpq	248(%rsp), %rsi
	jle	.LBB0_10
	movq	240(%rsp), %rax
	addq	%rsi, %rax
	cmpq	%rdi, %rax
	jg	.LBB0_10
	cmpq	232(%rsp), %rsi
	jle	.LBB0_10
	leaq	(%rsi,%r12), %rax
	orq	%rsi, %rax
	js	.LBB0_10
	movq	224(%rsp), %rax
	addq	%rsi, %rax
	cmpq	%rdi, %rax
	jg	.LBB0_10
	addq	216(%rsp), %rsi
	movq	%r11, %rax
	movq	%r15, %rcx
	movq	%r13, %rdx
	cmpq	%rdi, %rsi
	jg	.LBB0_10
.LBB0_38:
	movups	(%rcx), %xmm0
	movups	(%rcx,%r12,4), %xmm1
	movups	(%rcx,%r12,8), %xmm2
	movups	(%rcx,%rbx), %xmm3
	movaps	%xmm0, %xmm4
	unpcklps	%xmm2, %xmm4
	unpckhps	%xmm2, %xmm0
	movaps	%xmm1, %xmm2
	unpcklps	%xmm3, %xmm2
	unpckhps	%xmm3, %xmm1
	movaps	%xmm4, %xmm3
	unpcklps	%xmm2, %xmm3
	movups	%xmm3, -192(%rdx)
	unpckhps	%xmm2, %xmm4
	movups	%xmm4, -128(%rdx)
	movaps	%xmm0, %xmm2
	unpcklps	%xmm1, %xmm2
	movups	%xmm2, -64(%rdx)
	unpckhps	%xmm1, %xmm0
	movups	%xmm0, (%rdx)
	addq	$256, %rdx
	addq	$16, %rcx
	decq	%rax
	jne	.LBB0_38
.LBB0_36:
	incq	%rbp
	movq	152(%rsp), %rax
	addq	$4, %rax
	addq	272(%rsp), %r14
	addq	$16, %r13
	addq	264(%rsp), %r15
	cmpq	$4, %rbp
	jne	.LBB0_2
	jmp	.LBB0_37
.LBB0_10:
	movq	%r14, %rsi
	movq	152(%rsp), %rax
	movq	%r11, %rcx
	movq	%r10, 48(%rsp)
.LBB0_11:
	movq	%rcx, 144(%rsp)
	movq	%rax, 88(%rsp)
	movq	120(%rsp), %rax
	cmpq	%rax, %rsi
	jae	.LBB0_12
	movups	(%r10,%rsi,4), %xmm1
.LBB0_14:
	leaq	(%r12,%rsi), %rdx
	cmpq	%rax, %rdx
	jae	.LBB0_15
	movq	176(%rsp), %rcx
	movups	(%rcx,%rsi,4), %xmm2
.LBB0_17:
	movq	208(%rsp), %rcx
	leaq	(%rcx,%rsi), %rdx
	cmpq	%rax, %rdx
	movq	56(%rsp), %rcx
	jae	.LBB0_18
	movq	184(%rsp), %rdx
	movups	(%rdx,%rsi,4), %xmm3
.LBB0_20:
	movq	200(%rsp), %rdx
	addq	%rsi, %rdx
	cmpq	%rax, %rdx
	jae	.LBB0_21
	movq	192(%rsp), %rax
	movups	(%rax,%rsi,4), %xmm4
.LBB0_23:
	movq	88(%rsp), %rax
	leaq	-32(%rax), %rdx
	movaps	%xmm1, %xmm5
	unpcklps	%xmm3, %xmm5
	movaps	%xmm2, %xmm6
	unpcklps	%xmm4, %xmm6
	movaps	%xmm5, %xmm0
	unpcklps	%xmm6, %xmm0
	cmpq	%rcx, %rdx
	jae	.LBB0_24
	movups	%xmm0, -128(%r8,%rax,4)
.LBB0_26:
	leaq	-16(%rax), %rdx
	unpckhps	%xmm6, %xmm5
	cmpq	%rcx, %rdx
	movq	48(%rsp), %r10
	jae	.LBB0_27
	movups	%xmm5, -64(%r8,%rax,4)
.LBB0_29:
	unpckhps	%xmm3, %xmm1
	unpckhps	%xmm4, %xmm2
	movaps	%xmm1, %xmm0
	unpcklps	%xmm2, %xmm0
	cmpq	%rcx, %rax
	jae	.LBB0_30
	movups	%xmm0, (%r8,%rax,4)
.LBB0_32:
	leaq	16(%rax), %rdx
	unpckhps	%xmm2, %xmm1
	cmpq	%rcx, %rdx
	jae	.LBB0_33
	movups	%xmm1, 64(%r8,%rax,4)
.LBB0_35:
	movq	144(%rsp), %rcx
	addq	$64, %rax
	addq	$4, %rsi
	decq	%rcx
	jne	.LBB0_11
	jmp	.LBB0_36
.LBB0_12:
	movq	%rdi, 8(%rsp)
	movq	%r10, %rdi
	movq	%rsi, 16(%rsp)
	movq	8(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	%r9, 40(%rsp)
	movq	%r8, 32(%rsp)
	movq	%r11, 24(%rsp)
	callq	ouro.sixteen.i32
	movq	16(%rsp), %rsi
	movq	120(%rsp), %rax
	movq	24(%rsp), %r11
	movq	48(%rsp), %r10
	movq	8(%rsp), %rdi
	movq	32(%rsp), %r8
	movq	40(%rsp), %r9
	movaps	%xmm0, %xmm1
	jmp	.LBB0_14
.LBB0_15:
	movq	%rdi, 8(%rsp)
	movq	%r10, %rdi
	movq	%rsi, 16(%rsp)
	movq	8(%rsp), %rsi
	movq	%r9, 40(%rsp)
	movq	%r8, 32(%rsp)
	movq	%r11, 24(%rsp)
	movaps	%xmm1, 64(%rsp)
	callq	ouro.sixteen.i32
	movaps	64(%rsp), %xmm1
	movq	16(%rsp), %rsi
	movq	120(%rsp), %rax
	movq	24(%rsp), %r11
	movq	8(%rsp), %rdi
	movq	32(%rsp), %r8
	movq	40(%rsp), %r9
	movaps	%xmm0, %xmm2
	jmp	.LBB0_17
.LBB0_18:
	movq	%rdi, 8(%rsp)
	movq	48(%rsp), %rdi
	movq	%rsi, 16(%rsp)
	movq	8(%rsp), %rsi
	movq	%r9, 40(%rsp)
	movq	%r8, 32(%rsp)
	movq	%r11, 24(%rsp)
	movaps	%xmm1, 64(%rsp)
	movaps	%xmm2, 96(%rsp)
	callq	ouro.sixteen.i32
	movaps	96(%rsp), %xmm2
	movaps	64(%rsp), %xmm1
	movq	16(%rsp), %rsi
	movq	56(%rsp), %rcx
	movq	120(%rsp), %rax
	movq	24(%rsp), %r11
	movq	8(%rsp), %rdi
	movq	32(%rsp), %r8
	movq	40(%rsp), %r9
	movaps	%xmm0, %xmm3
	jmp	.LBB0_20
.LBB0_21:
	movq	%rdi, 8(%rsp)
	movq	48(%rsp), %rdi
	movq	%rsi, 16(%rsp)
	movq	8(%rsp), %rsi
	movq	%r9, 40(%rsp)
	movq	%r8, 32(%rsp)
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
	movq	32(%rsp), %r8
	movq	40(%rsp), %r9
	movaps	%xmm0, %xmm4
	jmp	.LBB0_23
.LBB0_24:
	movq	%rdi, 8(%rsp)
	movq	%r8, %rdi
	movq	%rsi, 16(%rsp)
	movq	%r9, %rsi
	movq	%r9, 40(%rsp)
	movq	%r8, 32(%rsp)
	movq	%r11, 24(%rsp)
	movaps	%xmm1, 64(%rsp)
	movaps	%xmm2, 96(%rsp)
	movaps	%xmm3, 128(%rsp)
	movaps	%xmm4, 160(%rsp)
	movaps	%xmm5, 304(%rsp)
	movaps	%xmm6, 288(%rsp)
	callq	ouro.lay.sixteen.i32
	movaps	288(%rsp), %xmm6
	movaps	304(%rsp), %xmm5
	movaps	160(%rsp), %xmm4
	movaps	128(%rsp), %xmm3
	movaps	96(%rsp), %xmm2
	movaps	64(%rsp), %xmm1
	movq	88(%rsp), %rax
	movq	16(%rsp), %rsi
	movq	56(%rsp), %rcx
	movq	24(%rsp), %r11
	movq	8(%rsp), %rdi
	movq	32(%rsp), %r8
	movq	40(%rsp), %r9
	jmp	.LBB0_26
.LBB0_27:
	movq	%rdi, 8(%rsp)
	movq	%r8, %rdi
	movq	%rsi, 16(%rsp)
	movq	%r9, %rsi
	movaps	%xmm5, %xmm0
	movq	%r9, 40(%rsp)
	movq	%r8, 32(%rsp)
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
	movq	88(%rsp), %rax
	movq	16(%rsp), %rsi
	movq	56(%rsp), %rcx
	movq	24(%rsp), %r11
	movq	48(%rsp), %r10
	movq	8(%rsp), %rdi
	movq	32(%rsp), %r8
	movq	40(%rsp), %r9
	jmp	.LBB0_29
.LBB0_30:
	movq	%rdi, 8(%rsp)
	movq	%r8, %rdi
	movq	%rsi, 16(%rsp)
	movq	%r9, %rsi
	movq	%rax, %rdx
	movq	%r9, 40(%rsp)
	movq	%r8, 32(%rsp)
	movq	%r11, 24(%rsp)
	movaps	%xmm1, 64(%rsp)
	movaps	%xmm2, 96(%rsp)
	callq	ouro.lay.sixteen.i32
	movaps	96(%rsp), %xmm2
	movaps	64(%rsp), %xmm1
	movq	88(%rsp), %rax
	movq	16(%rsp), %rsi
	movq	56(%rsp), %rcx
	movq	24(%rsp), %r11
	movq	48(%rsp), %r10
	movq	8(%rsp), %rdi
	movq	32(%rsp), %r8
	movq	40(%rsp), %r9
	jmp	.LBB0_32
.LBB0_33:
	movq	%rdi, 8(%rsp)
	movq	%r8, %rdi
	movq	%rsi, 16(%rsp)
	movq	%r9, %rsi
	movaps	%xmm1, %xmm0
	movq	%r9, 40(%rsp)
	movq	%r8, 32(%rsp)
	movq	%r11, 24(%rsp)
	callq	ouro.lay.sixteen.i32
	movq	88(%rsp), %rax
	movq	16(%rsp), %rsi
	movq	24(%rsp), %r11
	movq	48(%rsp), %r10
	movq	8(%rsp), %rdi
	movq	32(%rsp), %r8
	movq	40(%rsp), %r9
	jmp	.LBB0_35
.LBB0_37:
	addq	$328, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_bilturn_any, .Lfunc_end0-ouro_bilturn_any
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
