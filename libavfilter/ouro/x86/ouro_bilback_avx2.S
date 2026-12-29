/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.text.unlikely.,"ax",@progbits
	.globl	ouro_bilback_avx2
	.p2align	4
	.type	ouro_bilback_avx2,@function
ouro_bilback_avx2:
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
	imulq	$12, %r14, %r13
	leaq	(%r8,%r13), %rax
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
	xorl	%ebp, %ebp
.LBB0_2:
	movq	%rax, 152(%rsp)
	leaq	(,%rbp,4), %rax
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
	leaq	(%rcx,%rbp,4), %rcx
	cmpq	%rdi, %rcx
	ja	.LBB0_11
	addq	224(%rsp), %rax
	movq	%r11, %rcx
	movq	%r15, %rdx
	movq	%rbx, %rsi
	cmpq	%r9, %rax
	jg	.LBB0_11
.LBB0_39:
	vmovups	-192(%rdx), %xmm0
	vmovups	-128(%rdx), %xmm1
	vmovups	-64(%rdx), %xmm2
	vmovups	(%rdx), %xmm3
	vunpcklps	%xmm2, %xmm0, %xmm4
	vunpckhps	%xmm2, %xmm0, %xmm0
	vunpcklps	%xmm3, %xmm1, %xmm2
	vunpckhps	%xmm3, %xmm1, %xmm1
	vunpcklps	%xmm2, %xmm4, %xmm3
	vmovups	%xmm3, (%rsi)
	vunpckhps	%xmm2, %xmm4, %xmm2
	vmovups	%xmm2, (%rsi,%r14,4)
	vunpcklps	%xmm1, %xmm0, %xmm2
	vmovups	%xmm2, (%rsi,%r14,8)
	vunpckhps	%xmm1, %xmm0, %xmm0
	vmovups	%xmm0, (%rsi,%r13)
	addq	$16, %rsi
	addq	$256, %rdx
	decq	%rcx
	jne	.LBB0_39
.LBB0_37:
	incq	%rbp
	movq	152(%rsp), %rax
	addq	$4, %rax
	addq	288(%rsp), %r12
	addq	280(%rsp), %rbx
	addq	$16, %r15
	cmpq	$4, %rbp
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
	vmovups	-128(%rcx,%r10,4), %xmm1
	movq	%r10, %rcx
.LBB0_15:
	leaq	-16(%rcx), %rdx
	cmpq	%rax, %rdx
	jae	.LBB0_16
	movq	%rcx, %r10
	movq	40(%rsp), %rcx
	vmovups	-64(%rcx,%r10,4), %xmm2
	movq	%r10, %rdx
.LBB0_18:
	cmpq	%rax, %rdx
	movq	56(%rsp), %rcx
	jae	.LBB0_19
	movq	40(%rsp), %r10
	vmovups	(%r10,%rdx,4), %xmm3
.LBB0_21:
	leaq	16(%rdx), %r10
	cmpq	%rax, %r10
	jae	.LBB0_22
	movq	40(%rsp), %rax
	vmovups	64(%rax,%rdx,4), %xmm4
.LBB0_24:
	vunpcklps	%xmm3, %xmm1, %xmm5
	vunpcklps	%xmm4, %xmm2, %xmm6
	vunpcklps	%xmm6, %xmm5, %xmm0
	cmpq	%rcx, %rsi
	jae	.LBB0_25
	vmovups	%xmm0, (%r8,%rsi,4)
.LBB0_27:
	leaq	(%r14,%rsi), %rdx
	vunpckhps	%xmm6, %xmm5, %xmm0
	cmpq	%rcx, %rdx
	jae	.LBB0_28
	movq	184(%rsp), %rax
	vmovups	%xmm0, (%rax,%rsi,4)
.LBB0_30:
	vunpckhps	%xmm3, %xmm1, %xmm1
	vunpckhps	%xmm4, %xmm2, %xmm2
	movq	216(%rsp), %rax
	leaq	(%rax,%rsi), %rdx
	vunpcklps	%xmm2, %xmm1, %xmm0
	cmpq	%rcx, %rdx
	jae	.LBB0_31
	movq	192(%rsp), %rax
	vmovups	%xmm0, (%rax,%rsi,4)
.LBB0_33:
	movq	208(%rsp), %rax
	leaq	(%rax,%rsi), %rdx
	vunpckhps	%xmm2, %xmm1, %xmm0
	cmpq	%rcx, %rdx
	jae	.LBB0_34
	movq	200(%rsp), %rax
	vmovups	%xmm0, (%rax,%rsi,4)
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
	vmovaps	%xmm0, %xmm1
	movq	88(%rsp), %rcx
	jmp	.LBB0_15
.LBB0_16:
	movq	%rdi, 8(%rsp)
	movq	40(%rsp), %rdi
	movq	%rsi, 16(%rsp)
	movq	8(%rsp), %rsi
	movq	%r9, 32(%rsp)
	movq	%r11, 24(%rsp)
	vmovaps	%xmm1, 64(%rsp)
	callq	ouro.sixteen.i32
	vmovaps	64(%rsp), %xmm1
	movq	16(%rsp), %rsi
	movq	120(%rsp), %rax
	movq	24(%rsp), %r11
	movq	8(%rsp), %rdi
	movq	48(%rsp), %r8
	movq	32(%rsp), %r9
	vmovaps	%xmm0, %xmm2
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
	vmovaps	%xmm1, 64(%rsp)
	vmovaps	%xmm2, 96(%rsp)
	callq	ouro.sixteen.i32
	vmovaps	96(%rsp), %xmm2
	vmovaps	64(%rsp), %xmm1
	movq	88(%rsp), %rdx
	movq	16(%rsp), %rsi
	movq	56(%rsp), %rcx
	movq	120(%rsp), %rax
	movq	24(%rsp), %r11
	movq	8(%rsp), %rdi
	movq	48(%rsp), %r8
	movq	32(%rsp), %r9
	vmovaps	%xmm0, %xmm3
	jmp	.LBB0_21
.LBB0_22:
	movq	%rdi, 8(%rsp)
	movq	40(%rsp), %rdi
	movq	%rsi, 16(%rsp)
	movq	8(%rsp), %rsi
	movq	%r10, %rdx
	movq	%r9, 32(%rsp)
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
	movq	48(%rsp), %r8
	movq	32(%rsp), %r9
	vmovaps	%xmm0, %xmm4
	jmp	.LBB0_24
.LBB0_25:
	movq	%rdi, 8(%rsp)
	movq	%r8, %rdi
	movq	%rsi, 16(%rsp)
	movq	%r9, %rsi
	movq	16(%rsp), %rdx
	movq	%r9, 32(%rsp)
	movq	%r11, 24(%rsp)
	vmovaps	%xmm1, 64(%rsp)
	vmovaps	%xmm2, 96(%rsp)
	vmovaps	%xmm3, 128(%rsp)
	vmovaps	%xmm4, 160(%rsp)
	vmovaps	%xmm5, 320(%rsp)
	vmovaps	%xmm6, 304(%rsp)
	callq	ouro.lay.sixteen.i32
	vmovaps	304(%rsp), %xmm6
	vmovaps	320(%rsp), %xmm5
	vmovaps	160(%rsp), %xmm4
	vmovaps	128(%rsp), %xmm3
	vmovaps	96(%rsp), %xmm2
	vmovaps	64(%rsp), %xmm1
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
	movq	%r9, 32(%rsp)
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
	vmovaps	%xmm1, 64(%rsp)
	vmovaps	%xmm2, 96(%rsp)
	callq	ouro.lay.sixteen.i32
	vmovaps	96(%rsp), %xmm2
	vmovaps	64(%rsp), %xmm1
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
	.size	ouro_bilback_avx2, .Lfunc_end0-ouro_bilback_avx2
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
