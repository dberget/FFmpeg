/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	1065353216
	.text
	.globl	ouro_bilrow_avx2
	.p2align	4
	.type	ouro_bilrow_avx2,@function
ouro_bilrow_avx2:
	pushq	%r14
	pushq	%rbx
	movq	72(%rsp), %rax
	movq	56(%rsp), %rcx
	movq	40(%rsp), %r9
	movq	24(%rsp), %r10
	vmovss	(%r8), %xmm0
	vmovups	(%rdx), %ymm1
	vmovups	32(%rdx), %ymm2
	vmovups	%ymm2, 32(%rcx)
	vmovups	%ymm1, (%rcx)
	vmovups	(%rdx), %ymm1
	vmovups	32(%rdx), %ymm2
	vmovups	%ymm2, 32(%r10)
	vmovups	%ymm1, (%r10)
	vbroadcastss	.LCPI0_0(%rip), %ymm1
	vmovups	%ymm1, (%rax)
	vmovups	%ymm1, (%r9)
	vmovups	%ymm1, 32(%rax)
	vmovups	%ymm1, 32(%r9)
	movq	%rsi, %r8
	shrq	$4, %r8
	leaq	-1(%r8), %r11
	cmpq	$32, %rsi
	jb	.LBB0_4
	vmovups	(%rcx), %ymm4
	vmovups	32(%rcx), %ymm5
	vmovups	(%rax), %ymm2
	vmovups	32(%rax), %ymm3
	vbroadcastss	%xmm0, %ymm6
	movl	$96, %ebx
	movq	%r11, %r14
	.p2align	4
.LBB0_2:
	vmulps	-32(%rdi,%rbx), %ymm4, %ymm4
	vmulps	-32(%rdx,%rbx), %ymm6, %ymm7
	vaddps	%ymm4, %ymm7, %ymm4
	vmovups	%ymm4, -32(%r10,%rbx)
	vmulps	(%rdi,%rbx), %ymm5, %ymm5
	vmulps	(%rdx,%rbx), %ymm6, %ymm7
	vaddps	%ymm5, %ymm7, %ymm5
	vmovups	%ymm5, (%r10,%rbx)
	vmulps	-32(%rdi,%rbx), %ymm2, %ymm2
	vaddps	%ymm2, %ymm6, %ymm2
	vmovups	%ymm2, -32(%r9,%rbx)
	vmulps	(%rdi,%rbx), %ymm3, %ymm3
	vaddps	%ymm3, %ymm6, %ymm3
	vmovups	%ymm3, (%r9,%rbx)
	addq	$64, %rbx
	decq	%r14
	jne	.LBB0_2
	vmovups	%ymm4, (%rcx)
	vmovups	%ymm5, 32(%rcx)
	vmovups	%ymm2, (%rax)
	vmovups	%ymm3, 32(%rax)
.LBB0_4:
	shlq	$6, %r8
	movq	%r11, %rbx
	shlq	$6, %rbx
	vmovups	-64(%rdx,%r8), %ymm2
	vmovups	-32(%rdx,%r8), %ymm3
	vmovups	%ymm3, 32(%rcx)
	vmovups	%ymm2, (%rcx)
	vmovups	(%r10,%rbx), %ymm2
	vaddps	(%rdx,%rbx), %ymm2, %ymm2
	vmovups	%ymm1, (%rax)
	vmovups	%ymm2, (%r10,%rbx)
	vbroadcastss	.LCPI0_0(%rip), %ymm2
	vaddps	(%r9,%rbx), %ymm2, %ymm3
	vmovups	%ymm3, (%r9,%rbx)
	vmovups	%ymm1, 32(%rax)
	vmovups	32(%r10,%rbx), %ymm1
	vaddps	32(%rdx,%rbx), %ymm1, %ymm1
	vmovups	%ymm1, 32(%r10,%rbx)
	vaddps	32(%r9,%rbx), %ymm2, %ymm1
	vmovups	%ymm1, 32(%r9,%rbx)
	cmpq	$32, %rsi
	jb	.LBB0_8
	vmovups	(%rcx), %ymm2
	vmovups	32(%rcx), %ymm4
	vmovups	(%rax), %ymm1
	vmovups	32(%rax), %ymm3
	vbroadcastss	%xmm0, %ymm0
	.p2align	4
.LBB0_6:
	vmulps	-64(%rdi,%r8), %ymm2, %ymm2
	vmulps	-128(%rdx,%r8), %ymm0, %ymm5
	vaddps	%ymm2, %ymm5, %ymm2
	vaddps	-128(%r10,%r8), %ymm2, %ymm5
	vmulps	-32(%rdi,%r8), %ymm4, %ymm4
	vmulps	-96(%rdx,%r8), %ymm0, %ymm6
	vmovups	%ymm5, -128(%r10,%r8)
	vaddps	%ymm4, %ymm6, %ymm4
	vaddps	-96(%r10,%r8), %ymm4, %ymm5
	vmulps	-64(%rdi,%r8), %ymm1, %ymm1
	vaddps	%ymm1, %ymm0, %ymm1
	vaddps	-128(%r9,%r8), %ymm1, %ymm6
	vmulps	-32(%rdi,%r8), %ymm3, %ymm3
	vmovups	%ymm6, -128(%r9,%r8)
	vaddps	%ymm3, %ymm0, %ymm3
	vaddps	-96(%r9,%r8), %ymm3, %ymm6
	vmovups	%ymm5, -96(%r10,%r8)
	vmovups	%ymm6, -96(%r9,%r8)
	addq	$-64, %r8
	decq	%r11
	jne	.LBB0_6
	vmovups	%ymm2, (%rcx)
	vmovups	%ymm4, 32(%rcx)
	vmovups	%ymm1, (%rax)
	vmovups	%ymm3, 32(%rax)
.LBB0_8:
	popq	%rbx
	popq	%r14
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_bilrow_avx2, .Lfunc_end0-ouro_bilrow_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
