/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_gfab_avx2
	.p2align	4
	.type	ouro_gfab_avx2,@function
ouro_gfab_avx2:
	testq	%rsi, %rsi
	je	.LBB0_9
	pushq	%rbx
	movq	64(%rsp), %r9
	movq	48(%rsp), %rcx
	movq	16(%rsp), %rax
	movq	32(%rsp), %r10
	vmovss	(%r10), %xmm0
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%r10d, %r10d
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %r10
	andq	%rsi, %r10
	vbroadcastss	%xmm0, %ymm1
	leaq	(,%rsi,4), %rbx
	movabsq	$1125899906842592, %r11
	andq	%rbx, %r11
	xorl	%ebx, %ebx
	vxorps	%xmm2, %xmm2, %xmm2
	.p2align	4
.LBB0_4:
	vmovups	(%rdi,%rbx), %ymm3
	vmovups	(%r8,%rbx), %ymm4
	vsubps	%ymm3, %ymm2, %ymm5
	vmulps	%ymm4, %ymm5, %ymm6
	vaddps	(%rax,%rbx), %ymm6, %ymm6
	vmulps	%ymm5, %ymm3, %ymm5
	vaddps	(%rdx,%rbx), %ymm5, %ymm5
	vaddps	%ymm5, %ymm1, %ymm5
	vdivps	%ymm5, %ymm6, %ymm5
	vmovups	%ymm5, (%rcx,%rbx)
	vsubps	%ymm5, %ymm2, %ymm5
	vmulps	%ymm5, %ymm3, %ymm3
	vaddps	%ymm3, %ymm4, %ymm3
	vmovups	%ymm3, (%r9,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r11
	jne	.LBB0_4
	cmpq	%r10, %rsi
	je	.LBB0_8
.LBB0_6:
	subq	%r10, %rsi
	leaq	(%r9,%r10,4), %r9
	leaq	(%rcx,%r10,4), %rcx
	leaq	(%rdx,%r10,4), %rdx
	leaq	(%rax,%r10,4), %rax
	leaq	(%r8,%r10,4), %r8
	leaq	(%rdi,%r10,4), %rdi
	xorl	%r10d, %r10d
	vxorps	%xmm1, %xmm1, %xmm1
	.p2align	4
.LBB0_7:
	vmovss	(%rdi,%r10,4), %xmm2
	vmovss	(%r8,%r10,4), %xmm3
	vsubss	%xmm2, %xmm1, %xmm4
	vmulss	%xmm3, %xmm4, %xmm5
	vaddss	(%rax,%r10,4), %xmm5, %xmm5
	vmulss	%xmm4, %xmm2, %xmm4
	vaddss	(%rdx,%r10,4), %xmm4, %xmm4
	vaddss	%xmm4, %xmm0, %xmm4
	vdivss	%xmm4, %xmm5, %xmm4
	vmovss	%xmm4, (%rcx,%r10,4)
	vsubss	%xmm4, %xmm1, %xmm4
	vmulss	%xmm4, %xmm2, %xmm2
	vaddss	%xmm2, %xmm3, %xmm2
	vmovss	%xmm2, (%r9,%r10,4)
	incq	%r10
	cmpq	%r10, %rsi
	jne	.LBB0_7
.LBB0_8:
	popq	%rbx
.LBB0_9:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_gfab_avx2, .Lfunc_end0-ouro_gfab_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
