/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_vgsum9_avx2
	.p2align	4
	.type	ouro_vgsum9_avx2,@function
ouro_vgsum9_avx2:
	testq	%rsi, %rsi
	je	.LBB0_9
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	56(%rsp), %rax
	vmovss	(%rax), %xmm7
	vmovsd	4(%rax), %xmm1
	vmovsd	12(%rax), %xmm2
	vmovsd	20(%rax), %xmm3
	vmovsd	28(%rax), %xmm4
	movslq	32(%r8), %rbp
	movslq	28(%r8), %r12
	movslq	24(%r8), %rcx
	movslq	20(%r8), %r9
	movslq	16(%r8), %r10
	movslq	12(%r8), %r11
	movslq	8(%r8), %rbx
	movslq	4(%r8), %r14
	movslq	(%r8), %r15
	cmpq	$8, %rsi
	movq	%r15, -32(%rsp)
	movq	%r14, -40(%rsp)
	movq	%rbx, -48(%rsp)
	movq	%r11, -56(%rsp)
	movq	%r12, -64(%rsp)
	jae	.LBB0_3
	xorl	%r8d, %r8d
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %r8
	andq	%rsi, %r8
	vmovaps	%xmm7, -24(%rsp)
	vbroadcastss	%xmm7, %ymm5
	vbroadcastss	%xmm1, %ymm6
	vmovshdup	%xmm1, %xmm7
	vbroadcastss	%xmm7, %ymm7
	vbroadcastss	%xmm2, %ymm8
	vmovshdup	%xmm2, %xmm9
	vbroadcastss	%xmm9, %ymm9
	vbroadcastss	%xmm3, %ymm10
	vmovshdup	%xmm3, %xmm11
	vbroadcastss	%xmm11, %ymm11
	vbroadcastss	%xmm4, %ymm12
	vmovshdup	%xmm4, %xmm13
	vbroadcastss	%xmm13, %ymm13
	leaq	(,%rsi,4), %rax
	movabsq	$1125899906842592, %r13
	andq	%rax, %r13
	movq	%rbp, -96(%rsp)
	leaq	(%rdx,%rbp,4), %rbp
	leaq	(%rdx,%r12,4), %rax
	movq	%rcx, -88(%rsp)
	leaq	(%rdx,%rcx,4), %rcx
	movq	%r9, -80(%rsp)
	leaq	(%rdx,%r9,4), %r9
	movq	%r10, -72(%rsp)
	leaq	(%rdx,%r10,4), %r10
	leaq	(%rdx,%r11,4), %r11
	leaq	(%rdx,%rbx,4), %rbx
	leaq	(%rdx,%r14,4), %r14
	leaq	(%rdx,%r15,4), %r15
	xorl	%r12d, %r12d
	.p2align	4
.LBB0_4:
	vmulps	(%r15,%r12), %ymm5, %ymm14
	vmulps	(%r14,%r12), %ymm6, %ymm15
	vaddps	%ymm15, %ymm14, %ymm14
	vmulps	(%rbx,%r12), %ymm7, %ymm15
	vmulps	(%r11,%r12), %ymm8, %ymm0
	vaddps	%ymm15, %ymm14, %ymm14
	vaddps	%ymm0, %ymm14, %ymm0
	vmulps	(%r10,%r12), %ymm9, %ymm14
	vaddps	%ymm0, %ymm14, %ymm0
	vmulps	(%r9,%r12), %ymm10, %ymm14
	vaddps	%ymm0, %ymm14, %ymm0
	vmulps	(%rcx,%r12), %ymm11, %ymm14
	vmulps	(%rax,%r12), %ymm12, %ymm15
	vaddps	%ymm0, %ymm14, %ymm0
	vaddps	%ymm0, %ymm15, %ymm0
	vmulps	(%rbp,%r12), %ymm13, %ymm14
	vaddps	%ymm0, %ymm14, %ymm0
	vmovups	%ymm0, (%rdi,%r12)
	addq	$32, %r12
	cmpq	%r12, %r13
	jne	.LBB0_4
	cmpq	%r8, %rsi
	vmovaps	-24(%rsp), %xmm7
	movq	-72(%rsp), %r10
	movq	-80(%rsp), %r9
	movq	-88(%rsp), %rcx
	movq	-96(%rsp), %rbp
	je	.LBB0_8
.LBB0_6:
	subq	%r8, %rsi
	leaq	(%rdi,%r8,4), %rdi
	shlq	$2, %rbp
	leaq	(,%r8,4), %r12
	addq	%rbp, %r12
	addq	%rdx, %r12
	movq	-64(%rsp), %rax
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
	movq	-56(%rsp), %rax
	shlq	$2, %rax
	leaq	(%rax,%r8,4), %r10
	addq	%rdx, %r10
	movq	-48(%rsp), %rax
	shlq	$2, %rax
	leaq	(%rax,%r8,4), %r9
	addq	%rdx, %r9
	movq	-40(%rsp), %rax
	shlq	$2, %rax
	leaq	(%rax,%r8,4), %rcx
	addq	%rdx, %rcx
	movq	-32(%rsp), %rax
	shlq	$2, %rax
	leaq	(%rax,%r8,4), %rax
	addq	%rdx, %rax
	xorl	%edx, %edx
	.p2align	4
.LBB0_7:
	vmulss	(%rax,%rdx,4), %xmm7, %xmm0
	vmovss	(%rcx,%rdx,4), %xmm5
	vinsertps	$16, (%r9,%rdx,4), %xmm5, %xmm5
	vmulps	%xmm5, %xmm1, %xmm5
	vaddss	%xmm5, %xmm0, %xmm0
	vmovshdup	%xmm5, %xmm5
	vaddss	%xmm5, %xmm0, %xmm0
	vmovss	(%r10,%rdx,4), %xmm5
	vinsertps	$16, (%r11,%rdx,4), %xmm5, %xmm5
	vmulps	%xmm5, %xmm2, %xmm5
	vaddss	%xmm5, %xmm0, %xmm0
	vmovshdup	%xmm5, %xmm5
	vaddss	%xmm5, %xmm0, %xmm0
	vmovss	(%rbx,%rdx,4), %xmm5
	vinsertps	$16, (%r14,%rdx,4), %xmm5, %xmm5
	vmulps	%xmm5, %xmm3, %xmm5
	vaddss	%xmm5, %xmm0, %xmm0
	vmovshdup	%xmm5, %xmm5
	vmovss	(%r15,%rdx,4), %xmm6
	vinsertps	$16, (%r12,%rdx,4), %xmm6, %xmm6
	vaddss	%xmm5, %xmm0, %xmm0
	vmulps	%xmm6, %xmm4, %xmm5
	vaddss	%xmm5, %xmm0, %xmm0
	vmovshdup	%xmm5, %xmm5
	vaddss	%xmm5, %xmm0, %xmm0
	vmovss	%xmm0, (%rdi,%rdx,4)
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
	.size	ouro_vgsum9_avx2, .Lfunc_end0-ouro_vgsum9_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
