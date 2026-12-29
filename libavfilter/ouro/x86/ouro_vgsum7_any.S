/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_vgsum7_any
	.p2align	4
	.type	ouro_vgsum7_any,@function
ouro_vgsum7_any:
	testq	%rsi, %rsi
	je	.LBB0_9
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	56(%rsp), %rax
	movss	(%rax), %xmm0
	movsd	4(%rax), %xmm1
	movsd	12(%rax), %xmm2
	movsd	20(%rax), %xmm3
	movslq	24(%r8), %r14
	movslq	20(%r8), %rbx
	movslq	16(%r8), %rbp
	movslq	12(%r8), %r11
	movslq	8(%r8), %rcx
	movslq	4(%r8), %r9
	movslq	(%r8), %r10
	cmpq	$4, %rsi
	movq	%r10, -8(%rsp)
	movq	%r9, -16(%rsp)
	movq	%r11, -24(%rsp)
	jae	.LBB0_3
	xorl	%r8d, %r8d
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %r8
	andq	%rsi, %r8
	movaps	%xmm0, %xmm4
	shufps	$0, %xmm0, %xmm4
	movaps	%xmm1, %xmm5
	shufps	$0, %xmm1, %xmm5
	movaps	%xmm1, %xmm6
	shufps	$85, %xmm1, %xmm6
	movaps	%xmm2, %xmm7
	shufps	$0, %xmm2, %xmm7
	movaps	%xmm2, %xmm8
	shufps	$85, %xmm2, %xmm8
	movaps	%xmm3, %xmm9
	shufps	$0, %xmm3, %xmm9
	movaps	%xmm3, %xmm10
	shufps	$85, %xmm3, %xmm10
	leaq	(,%rsi,4), %rax
	movabsq	$1125899906842608, %r15
	andq	%rax, %r15
	leaq	(%rdx,%r14,4), %r12
	leaq	(%rdx,%rbx,4), %r13
	movq	%rbp, -40(%rsp)
	leaq	(%rdx,%rbp,4), %rbp
	leaq	(%rdx,%r11,4), %rax
	movq	%rcx, -32(%rsp)
	leaq	(%rdx,%rcx,4), %rcx
	leaq	(%rdx,%r9,4), %r9
	leaq	(%rdx,%r10,4), %r10
	xorl	%r11d, %r11d
	.p2align	4
.LBB0_4:
	movups	(%r10,%r11), %xmm11
	mulps	%xmm4, %xmm11
	movups	(%r9,%r11), %xmm12
	mulps	%xmm5, %xmm12
	addps	%xmm11, %xmm12
	movups	(%rcx,%r11), %xmm11
	mulps	%xmm6, %xmm11
	addps	%xmm12, %xmm11
	movups	(%rax,%r11), %xmm12
	mulps	%xmm7, %xmm12
	addps	%xmm11, %xmm12
	movups	(%rbp,%r11), %xmm11
	mulps	%xmm8, %xmm11
	addps	%xmm12, %xmm11
	movups	(%r13,%r11), %xmm12
	mulps	%xmm9, %xmm12
	addps	%xmm11, %xmm12
	movups	(%r12,%r11), %xmm11
	mulps	%xmm10, %xmm11
	addps	%xmm12, %xmm11
	movups	%xmm11, (%rdi,%r11)
	addq	$16, %r11
	cmpq	%r11, %r15
	jne	.LBB0_4
	cmpq	%r8, %rsi
	movq	-32(%rsp), %rcx
	movq	-40(%rsp), %rbp
	je	.LBB0_8
.LBB0_6:
	subq	%r8, %rsi
	leaq	(%rdi,%r8,4), %rdi
	shlq	$2, %r14
	leaq	(%r14,%r8,4), %r14
	addq	%rdx, %r14
	shlq	$2, %rbx
	leaq	(%rbx,%r8,4), %rbx
	addq	%rdx, %rbx
	shlq	$2, %rbp
	leaq	(,%r8,4), %r11
	addq	%rbp, %r11
	addq	%rdx, %r11
	movq	-24(%rsp), %rax
	shlq	$2, %rax
	leaq	(%rax,%r8,4), %r10
	addq	%rdx, %r10
	shlq	$2, %rcx
	leaq	(%rcx,%r8,4), %r9
	addq	%rdx, %r9
	movq	-16(%rsp), %rax
	shlq	$2, %rax
	leaq	(%rax,%r8,4), %rcx
	addq	%rdx, %rcx
	movq	-8(%rsp), %rax
	shlq	$2, %rax
	leaq	(%rax,%r8,4), %rax
	addq	%rdx, %rax
	xorl	%edx, %edx
	.p2align	4
.LBB0_7:
	movss	(%rax,%rdx,4), %xmm4
	mulss	%xmm0, %xmm4
	movss	(%r9,%rdx,4), %xmm5
	movss	(%rcx,%rdx,4), %xmm6
	unpcklps	%xmm5, %xmm6
	mulps	%xmm1, %xmm6
	addss	%xmm6, %xmm4
	shufps	$85, %xmm6, %xmm6
	addss	%xmm4, %xmm6
	movss	(%r11,%rdx,4), %xmm4
	movss	(%r10,%rdx,4), %xmm5
	unpcklps	%xmm4, %xmm5
	mulps	%xmm2, %xmm5
	addss	%xmm5, %xmm6
	shufps	$85, %xmm5, %xmm5
	addss	%xmm6, %xmm5
	movss	(%r14,%rdx,4), %xmm4
	movss	(%rbx,%rdx,4), %xmm6
	unpcklps	%xmm4, %xmm6
	mulps	%xmm3, %xmm6
	addss	%xmm6, %xmm5
	shufps	$85, %xmm6, %xmm6
	addss	%xmm5, %xmm6
	movss	%xmm6, (%rdi,%rdx,4)
	incq	%rdx
	cmpq	%rdx, %rsi
	jne	.LBB0_7
.LBB0_8:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_9:
	retq
.Lfunc_end0:
	.size	ouro_vgsum7_any, .Lfunc_end0-ouro_vgsum7_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
