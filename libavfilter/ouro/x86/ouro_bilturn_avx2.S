/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.text.unlikely.,"ax",@progbits
	.globl	ouro_bilturn_avx2
	.p2align	4
	.type	ouro_bilturn_avx2,@function
ouro_bilturn_avx2:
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
	leaq	192(%r8), %rbp
	pushq	$32
	popq	%rax
	xorl	%r14d, %r14d
	movq	%r10, %r15
	xorl	%r13d, %r13d
.LBB0_2:
	movq	%rax, 152(%rsp)
	movq	280(%rsp), %rax
	leaq	(%rax,%r13,4), %rax
	cmpq	%r9, %rax
	ja	.LBB0_10
	leaq	(,%r13,4), %rax
	imulq	%r12, %rax
	movq	256(%rsp), %rcx
	addq	%rax, %rcx
	cmpq	%rdi, %rcx
	jg	.LBB0_10
	cmpq	248(%rsp), %rax
	jle	.LBB0_10
	movq	240(%rsp), %rcx
	addq	%rax, %rcx
	cmpq	%rdi, %rcx
	jg	.LBB0_10
	cmpq	232(%rsp), %rax
	jle	.LBB0_10
	leaq	(%rax,%r12), %rcx
	orq	%rax, %rcx
	js	.LBB0_10
	movq	224(%rsp), %rcx
	addq	%rax, %rcx
	cmpq	%rdi, %rcx
	jg	.LBB0_10
	addq	216(%rsp), %rax
	movq	%r11, %rcx
	movq	%r15, %rdx
	movq	%rbp, %rsi
	cmpq	%rdi, %rax
	jg	.LBB0_10
.LBB0_38:
	vmovups	(%rdx), %xmm0
	vmovups	(%rdx,%r12,4), %xmm1
	vmovups	(%rdx,%r12,8), %xmm2
	vmovups	(%rdx,%rbx), %xmm3
	vunpcklps	%xmm2, %xmm0, %xmm4
	vunpckhps	%xmm2, %xmm0, %xmm0
	vunpcklps	%xmm3, %xmm1, %xmm2
	vunpckhps	%xmm3, %xmm1, %xmm1
	vunpcklps	%xmm2, %xmm4, %xmm3
	vmovups	%xmm3, -192(%rsi)
	vunpckhps	%xmm2, %xmm4, %xmm2
	vmovups	%xmm2, -128(%rsi)
	vunpcklps	%xmm1, %xmm0, %xmm2
	vmovups	%xmm2, -64(%rsi)
	vunpckhps	%xmm1, %xmm0, %xmm0
	vmovups	%xmm0, (%rsi)
	addq	$256, %rsi
	addq	$16, %rdx
	decq	%rcx
	jne	.LBB0_38
.LBB0_36:
	incq	%r13
	movq	152(%rsp), %rax
	addq	$4, %rax
	addq	272(%rsp), %r14
	addq	$16, %rbp
	addq	264(%rsp), %r15
	cmpq	$4, %r13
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
	vmovups	(%r10,%rsi,4), %xmm1
.LBB0_14:
	leaq	(%r12,%rsi), %rdx
	cmpq	%rax, %rdx
	jae	.LBB0_15
	movq	176(%rsp), %rcx
	vmovups	(%rcx,%rsi,4), %xmm2
.LBB0_17:
	movq	208(%rsp), %rcx
	leaq	(%rcx,%rsi), %rdx
	cmpq	%rax, %rdx
	movq	56(%rsp), %rcx
	jae	.LBB0_18
	movq	184(%rsp), %rdx
	vmovups	(%rdx,%rsi,4), %xmm3
.LBB0_20:
	movq	200(%rsp), %rdx
	addq	%rsi, %rdx
	cmpq	%rax, %rdx
	jae	.LBB0_21
	movq	192(%rsp), %rax
	vmovups	(%rax,%rsi,4), %xmm4
.LBB0_23:
	movq	88(%rsp), %rax
	leaq	-32(%rax), %rdx
	vunpcklps	%xmm3, %xmm1, %xmm5
	vunpcklps	%xmm4, %xmm2, %xmm6
	vunpcklps	%xmm6, %xmm5, %xmm0
	cmpq	%rcx, %rdx
	jae	.LBB0_24
	vmovups	%xmm0, -128(%r8,%rax,4)
.LBB0_26:
	leaq	-16(%rax), %rdx
	vunpckhps	%xmm6, %xmm5, %xmm0
	cmpq	%rcx, %rdx
	movq	48(%rsp), %r10
	jae	.LBB0_27
	vmovups	%xmm0, -64(%r8,%rax,4)
.LBB0_29:
	vunpckhps	%xmm3, %xmm1, %xmm1
	vunpckhps	%xmm4, %xmm2, %xmm2
	vunpcklps	%xmm2, %xmm1, %xmm0
	cmpq	%rcx, %rax
	jae	.LBB0_30
	vmovups	%xmm0, (%r8,%rax,4)
.LBB0_32:
	leaq	16(%rax), %rdx
	vunpckhps	%xmm2, %xmm1, %xmm0
	cmpq	%rcx, %rdx
	jae	.LBB0_33
	vmovups	%xmm0, 64(%r8,%rax,4)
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
	vmovaps	%xmm0, %xmm1
	jmp	.LBB0_14
.LBB0_15:
	movq	%rdi, 8(%rsp)
	movq	%r10, %rdi
	movq	%rsi, 16(%rsp)
	movq	8(%rsp), %rsi
	movq	%r9, 40(%rsp)
	movq	%r8, 32(%rsp)
	movq	%r11, 24(%rsp)
	vmovaps	%xmm1, 64(%rsp)
	callq	ouro.sixteen.i32
	vmovaps	64(%rsp), %xmm1
	movq	16(%rsp), %rsi
	movq	120(%rsp), %rax
	movq	24(%rsp), %r11
	movq	8(%rsp), %rdi
	movq	32(%rsp), %r8
	movq	40(%rsp), %r9
	vmovaps	%xmm0, %xmm2
	jmp	.LBB0_17
.LBB0_18:
	movq	%rdi, 8(%rsp)
	movq	48(%rsp), %rdi
	movq	%rsi, 16(%rsp)
	movq	8(%rsp), %rsi
	movq	%r9, 40(%rsp)
	movq	%r8, 32(%rsp)
	movq	%r11, 24(%rsp)
	vmovaps	%xmm1, 64(%rsp)
	vmovaps	%xmm2, 96(%rsp)
	callq	ouro.sixteen.i32
	vmovaps	96(%rsp), %xmm2
	vmovaps	64(%rsp), %xmm1
	movq	16(%rsp), %rsi
	movq	56(%rsp), %rcx
	movq	120(%rsp), %rax
	movq	24(%rsp), %r11
	movq	8(%rsp), %rdi
	movq	32(%rsp), %r8
	movq	40(%rsp), %r9
	vmovaps	%xmm0, %xmm3
	jmp	.LBB0_20
.LBB0_21:
	movq	%rdi, 8(%rsp)
	movq	48(%rsp), %rdi
	movq	%rsi, 16(%rsp)
	movq	8(%rsp), %rsi
	movq	%r9, 40(%rsp)
	movq	%r8, 32(%rsp)
	movq	%r11, 24(%rsp)
	vmovaps	%xmm1, 64(%rsp)
	vmovaps	%xmm2, 96(%rsp)
	vmovaps	%xmm3, 128(%rsp)
	callq	ouro.sixteen.i32
	vmovaps	128(%rsp), %xmm3
	vmovaps	96(%rsp), %xmm2
	vmovaps	64(%rsp), %xmm1
	movq	16(%rsp), %rsi
	movq	56(%rsp), %rcx
	movq	24(%rsp), %r11
	movq	8(%rsp), %rdi
	movq	32(%rsp), %r8
	movq	40(%rsp), %r9
	vmovaps	%xmm0, %xmm4
	jmp	.LBB0_23
.LBB0_24:
	movq	%rdi, 8(%rsp)
	movq	%r8, %rdi
	movq	%rsi, 16(%rsp)
	movq	%r9, %rsi
	movq	%r9, 40(%rsp)
	movq	%r8, 32(%rsp)
	movq	%r11, 24(%rsp)
	vmovaps	%xmm1, 64(%rsp)
	vmovaps	%xmm2, 96(%rsp)
	vmovaps	%xmm3, 128(%rsp)
	vmovaps	%xmm4, 160(%rsp)
	vmovaps	%xmm5, 304(%rsp)
	vmovaps	%xmm6, 288(%rsp)
	callq	ouro.lay.sixteen.i32
	vmovaps	288(%rsp), %xmm6
	vmovaps	304(%rsp), %xmm5
	vmovaps	160(%rsp), %xmm4
	vmovaps	128(%rsp), %xmm3
	vmovaps	96(%rsp), %xmm2
	vmovaps	64(%rsp), %xmm1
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
	movq	%r9, 40(%rsp)
	movq	%r8, 32(%rsp)
	movq	%r11, 24(%rsp)
	vmovaps	%xmm1, 64(%rsp)
	vmovaps	%xmm2, 96(%rsp)
	vmovaps	%xmm3, 128(%rsp)
	vmovaps	%xmm4, 160(%rsp)
	callq	ouro.lay.sixteen.i32
	vmovaps	160(%rsp), %xmm4
	vmovaps	128(%rsp), %xmm3
	vmovaps	96(%rsp), %xmm2
	vmovaps	64(%rsp), %xmm1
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
	vmovaps	%xmm1, 64(%rsp)
	vmovaps	%xmm2, 96(%rsp)
	callq	ouro.lay.sixteen.i32
	vmovaps	96(%rsp), %xmm2
	vmovaps	64(%rsp), %xmm1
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
	.size	ouro_bilturn_avx2, .Lfunc_end0-ouro_bilturn_avx2
	.p2align	4
	.type	ouro.sixteen.i32,@function
ouro.sixteen.i32:
	vpxor	%xmm0, %xmm0, %xmm0
	cmpq	%rsi, %rdx
	jae	.LBB1_2
	vmovd	(%rdi,%rdx,4), %xmm0
.LBB1_2:
	leaq	1(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_4
	vpinsrd	$1, 4(%rdi,%rdx,4), %xmm0, %xmm0
.LBB1_4:
	leaq	2(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_6
	vpinsrd	$2, 8(%rdi,%rdx,4), %xmm0, %xmm0
.LBB1_6:
	leaq	3(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_8
	vpinsrd	$3, 12(%rdi,%rdx,4), %xmm0, %xmm0
.LBB1_8:
	retq
.Lfunc_end1:
	.size	ouro.sixteen.i32, .Lfunc_end1-ouro.sixteen.i32
	.p2align	4
	.type	ouro.lay.sixteen.i32,@function
ouro.lay.sixteen.i32:
	cmpq	%rsi, %rdx
	jae	.LBB2_2
	vmovss	%xmm0, (%rdi,%rdx,4)
.LBB2_2:
	leaq	1(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_4
	vextractps	$1, %xmm0, 4(%rdi,%rdx,4)
.LBB2_4:
	leaq	2(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_6
	vextractps	$2, %xmm0, 8(%rdi,%rdx,4)
.LBB2_6:
	leaq	3(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_8
	vextractps	$3, %xmm0, 12(%rdi,%rdx,4)
.LBB2_8:
	retq
.Lfunc_end2:
	.size	ouro.lay.sixteen.i32, .Lfunc_end2-ouro.lay.sixteen.i32
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
