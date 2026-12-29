/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_vgsum9_any
	.p2align	4
	.type	ouro_vgsum9_any,@function
ouro_vgsum9_any:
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
	movsd	28(%rax), %xmm4
	movslq	32(%r8), %rbp
	movslq	28(%r8), %r12
	movslq	24(%r8), %rcx
	movslq	20(%r8), %r9
	movslq	16(%r8), %r10
	movslq	12(%r8), %r11
	movslq	8(%r8), %rbx
	movslq	4(%r8), %r14
	movslq	(%r8), %r15
	cmpq	$4, %rsi
	movq	%r15, -8(%rsp)
	movq	%r14, -16(%rsp)
	movq	%rbx, -24(%rsp)
	movq	%r11, -32(%rsp)
	movq	%r12, -40(%rsp)
	jae	.LBB0_3
	xorl	%r8d, %r8d
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %r8
	andq	%rsi, %r8
	movaps	%xmm0, %xmm5
	shufps	$0, %xmm0, %xmm5
	movaps	%xmm1, %xmm6
	shufps	$0, %xmm1, %xmm6
	movaps	%xmm1, %xmm7
	shufps	$85, %xmm1, %xmm7
	movaps	%xmm2, %xmm8
	shufps	$0, %xmm2, %xmm8
	movaps	%xmm2, %xmm9
	shufps	$85, %xmm2, %xmm9
	movaps	%xmm3, %xmm10
	shufps	$0, %xmm3, %xmm10
	movaps	%xmm3, %xmm11
	shufps	$85, %xmm3, %xmm11
	movaps	%xmm4, %xmm12
	shufps	$0, %xmm4, %xmm12
	movaps	%xmm4, %xmm13
	shufps	$85, %xmm4, %xmm13
	leaq	(,%rsi,4), %rax
	movabsq	$1125899906842608, %r13
	andq	%rax, %r13
	movq	%rbp, -72(%rsp)
	leaq	(%rdx,%rbp,4), %rbp
	leaq	(%rdx,%r12,4), %rax
	movq	%rcx, -64(%rsp)
	leaq	(%rdx,%rcx,4), %rcx
	movq	%r9, -56(%rsp)
	leaq	(%rdx,%r9,4), %r9
	movq	%r10, -48(%rsp)
	leaq	(%rdx,%r10,4), %r10
	leaq	(%rdx,%r11,4), %r11
	leaq	(%rdx,%rbx,4), %rbx
	leaq	(%rdx,%r14,4), %r14
	leaq	(%rdx,%r15,4), %r15
	xorl	%r12d, %r12d
	.p2align	4
.LBB0_4:
	movups	(%r15,%r12), %xmm14
	mulps	%xmm5, %xmm14
	movups	(%r14,%r12), %xmm15
	mulps	%xmm6, %xmm15
	addps	%xmm14, %xmm15
	movups	(%rbx,%r12), %xmm14
	mulps	%xmm7, %xmm14
	addps	%xmm15, %xmm14
	movups	(%r11,%r12), %xmm15
	mulps	%xmm8, %xmm15
	addps	%xmm14, %xmm15
	movups	(%r10,%r12), %xmm14
	mulps	%xmm9, %xmm14
	addps	%xmm15, %xmm14
	movups	(%r9,%r12), %xmm15
	mulps	%xmm10, %xmm15
	addps	%xmm14, %xmm15
	movups	(%rcx,%r12), %xmm14
	mulps	%xmm11, %xmm14
	addps	%xmm15, %xmm14
	movups	(%rax,%r12), %xmm15
	mulps	%xmm12, %xmm15
	addps	%xmm14, %xmm15
	movups	(%rbp,%r12), %xmm14
	mulps	%xmm13, %xmm14
	addps	%xmm15, %xmm14
	movups	%xmm14, (%rdi,%r12)
	addq	$16, %r12
	cmpq	%r12, %r13
	jne	.LBB0_4
	cmpq	%r8, %rsi
	movq	-48(%rsp), %r10
	movq	-56(%rsp), %r9
	movq	-64(%rsp), %rcx
	movq	-72(%rsp), %rbp
	je	.LBB0_8
.LBB0_6:
	subq	%r8, %rsi
	leaq	(%rdi,%r8,4), %rdi
	shlq	$2, %rbp
	leaq	(,%r8,4), %r12
	addq	%rbp, %r12
	addq	%rdx, %r12
	movq	-40(%rsp), %rax
	shlq	$2, %rax
	leaq	(%rax,%r8,4), %r15
	addq	%rdx, %r15
	shlq	$2, %rcx
	leaq	(%rcx,%r8,4), %r14
	addq	%rdx, %r14
	shlq	$2, %r9
	leaq	(%r9,%r8,4), %rbx
	addq	%rdx, %rbx
	shlq	$2, %r10
	leaq	(%r10,%r8,4), %r11
	addq	%rdx, %r11
	movq	-32(%rsp), %rax
	shlq	$2, %rax
	leaq	(%rax,%r8,4), %r10
	addq	%rdx, %r10
	movq	-24(%rsp), %rax
	shlq	$2, %rax
	leaq	(%rax,%r8,4), %r9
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
	movss	(%rax,%rdx,4), %xmm5
	mulss	%xmm0, %xmm5
	movss	(%r9,%rdx,4), %xmm6
	movss	(%rcx,%rdx,4), %xmm7
	unpcklps	%xmm6, %xmm7
	mulps	%xmm1, %xmm7
	addss	%xmm7, %xmm5
	shufps	$85, %xmm7, %xmm7
	addss	%xmm5, %xmm7
	movss	(%r11,%rdx,4), %xmm5
	movss	(%r10,%rdx,4), %xmm6
	unpcklps	%xmm5, %xmm6
	mulps	%xmm2, %xmm6
	addss	%xmm6, %xmm7
	shufps	$85, %xmm6, %xmm6
	addss	%xmm7, %xmm6
	movss	(%r14,%rdx,4), %xmm5
	movss	(%rbx,%rdx,4), %xmm7
	unpcklps	%xmm5, %xmm7
	mulps	%xmm3, %xmm7
	addss	%xmm7, %xmm6
	shufps	$85, %xmm7, %xmm7
	addss	%xmm6, %xmm7
	movss	(%r12,%rdx,4), %xmm5
	movss	(%r15,%rdx,4), %xmm6
	unpcklps	%xmm5, %xmm6
	mulps	%xmm4, %xmm6
	addss	%xmm6, %xmm7
	shufps	$85, %xmm6, %xmm6
	addss	%xmm7, %xmm6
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
	.size	ouro_vgsum9_any, .Lfunc_end0-ouro_vgsum9_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
