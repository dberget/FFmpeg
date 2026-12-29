/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_vgsum7_avx2
	.p2align	4
	.type	ouro_vgsum7_avx2,@function
ouro_vgsum7_avx2:
	testq	%rsi, %rsi
	je	.LBB0_9
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	56(%rsp), %rax
	vmovss	(%rax), %xmm0
	vmovsd	4(%rax), %xmm1
	vmovsd	12(%rax), %xmm2
	vmovsd	20(%rax), %xmm3
	movslq	24(%r8), %r14
	movslq	20(%r8), %rbx
	movslq	16(%r8), %rbp
	movslq	12(%r8), %r11
	movslq	8(%r8), %rcx
	movslq	4(%r8), %r9
	movslq	(%r8), %r10
	cmpq	$8, %rsi
	movq	%r10, -8(%rsp)
	movq	%r9, -16(%rsp)
	movq	%r11, -24(%rsp)
	jae	.LBB0_3
	xorl	%r8d, %r8d
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %r8
	andq	%rsi, %r8
	vbroadcastss	%xmm0, %ymm4
	vbroadcastss	%xmm1, %ymm5
	vmovshdup	%xmm1, %xmm6
	vbroadcastss	%xmm6, %ymm6
	vbroadcastss	%xmm2, %ymm7
	vmovshdup	%xmm2, %xmm8
	vbroadcastss	%xmm8, %ymm8
	vbroadcastss	%xmm3, %ymm9
	vmovshdup	%xmm3, %xmm10
	vbroadcastss	%xmm10, %ymm10
	leaq	(,%rsi,4), %rax
	movabsq	$1125899906842592, %r15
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
	vmulps	(%r10,%r11), %ymm4, %ymm11
	vmulps	(%r9,%r11), %ymm5, %ymm12
	vaddps	%ymm12, %ymm11, %ymm11
	vmulps	(%rcx,%r11), %ymm6, %ymm12
	vaddps	%ymm12, %ymm11, %ymm11
	vmulps	(%rax,%r11), %ymm7, %ymm12
	vaddps	%ymm12, %ymm11, %ymm11
	vmulps	(%rbp,%r11), %ymm8, %ymm12
	vmulps	(%r13,%r11), %ymm9, %ymm13
	vaddps	%ymm12, %ymm11, %ymm11
	vaddps	%ymm13, %ymm11, %ymm11
	vmulps	(%r12,%r11), %ymm10, %ymm12
	vaddps	%ymm12, %ymm11, %ymm11
	vmovups	%ymm11, (%rdi,%r11)
	addq	$32, %r11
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
	vmulss	(%rax,%rdx,4), %xmm0, %xmm4
	vmovss	(%rcx,%rdx,4), %xmm5
	vinsertps	$16, (%r9,%rdx,4), %xmm5, %xmm5
	vmulps	%xmm5, %xmm1, %xmm5
	vaddss	%xmm5, %xmm4, %xmm4
	vmovshdup	%xmm5, %xmm5
	vaddss	%xmm5, %xmm4, %xmm4
	vmovss	(%r10,%rdx,4), %xmm5
	vinsertps	$16, (%r11,%rdx,4), %xmm5, %xmm5
	vmulps	%xmm5, %xmm2, %xmm5
	vaddss	%xmm5, %xmm4, %xmm4
	vmovshdup	%xmm5, %xmm5
	vmovss	(%rbx,%rdx,4), %xmm6
	vinsertps	$16, (%r14,%rdx,4), %xmm6, %xmm6
	vaddss	%xmm5, %xmm4, %xmm4
	vmulps	%xmm6, %xmm3, %xmm5
	vaddss	%xmm5, %xmm4, %xmm4
	vmovshdup	%xmm5, %xmm5
	vaddss	%xmm5, %xmm4, %xmm4
	vmovss	%xmm4, (%rdi,%rdx,4)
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
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_vgsum7_avx2, .Lfunc_end0-ouro_vgsum7_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
