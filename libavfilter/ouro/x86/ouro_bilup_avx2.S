/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_bilup_avx2
	.p2align	4
	.type	ouro_bilup_avx2,@function
ouro_bilup_avx2:
	testq	%rsi, %rsi
	je	.LBB0_9
	pushq	%r14
	pushq	%rbx
	movq	88(%rsp), %rcx
	movq	72(%rsp), %r10
	movq	56(%rsp), %rax
	movq	40(%rsp), %r9
	movq	24(%rsp), %r11
	vmovss	(%r11), %xmm0
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%r11d, %r11d
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %r11
	andq	%rsi, %r11
	vbroadcastss	%xmm0, %ymm1
	leaq	(,%rsi,4), %r14
	movabsq	$1125899906842592, %rbx
	andq	%r14, %rbx
	xorl	%r14d, %r14d
	.p2align	4
.LBB0_4:
	vmovups	(%rdi,%r14), %ymm2
	vmulps	(%rax,%r14), %ymm2, %ymm3
	vmulps	(%r8,%r14), %ymm1, %ymm4
	vaddps	%ymm3, %ymm4, %ymm3
	vmulps	(%r9,%r14), %ymm2, %ymm2
	vmulps	(%rdx,%r14), %ymm1, %ymm4
	vaddps	%ymm2, %ymm4, %ymm2
	vmovups	%ymm3, (%rax,%r14)
	vaddps	(%rcx,%r14), %ymm3, %ymm3
	vaddps	(%r10,%r14), %ymm2, %ymm4
	vmovups	%ymm2, (%r9,%r14)
	vdivps	%ymm3, %ymm4, %ymm2
	vmovups	%ymm3, (%rcx,%r14)
	vmovups	%ymm2, (%r10,%r14)
	addq	$32, %r14
	cmpq	%r14, %rbx
	jne	.LBB0_4
	cmpq	%r11, %rsi
	je	.LBB0_8
.LBB0_6:
	subq	%r11, %rsi
	leaq	(%r10,%r11,4), %r10
	leaq	(%rcx,%r11,4), %rcx
	leaq	(%r9,%r11,4), %r9
	leaq	(%rdx,%r11,4), %rdx
	leaq	(%rax,%r11,4), %rax
	leaq	(%rdi,%r11,4), %rdi
	leaq	(%r8,%r11,4), %r8
	xorl	%r11d, %r11d
	.p2align	4
.LBB0_7:
	vmovss	(%rdi,%r11,4), %xmm1
	vmulss	(%rax,%r11,4), %xmm1, %xmm2
	vmulss	(%r8,%r11,4), %xmm0, %xmm3
	vaddss	%xmm2, %xmm3, %xmm2
	vmulss	(%r9,%r11,4), %xmm1, %xmm1
	vmulss	(%rdx,%r11,4), %xmm0, %xmm3
	vaddss	%xmm1, %xmm3, %xmm1
	vmovss	%xmm2, (%rax,%r11,4)
	vaddss	(%rcx,%r11,4), %xmm2, %xmm2
	vmovss	%xmm1, (%r9,%r11,4)
	vmovss	%xmm2, (%rcx,%r11,4)
	vaddss	(%r10,%r11,4), %xmm1, %xmm1
	vdivss	%xmm2, %xmm1, %xmm1
	vmovss	%xmm1, (%r10,%r11,4)
	incq	%r11
	cmpq	%r11, %rsi
	jne	.LBB0_7
.LBB0_8:
	popq	%rbx
	popq	%r14
.LBB0_9:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_bilup_avx2, .Lfunc_end0-ouro_bilup_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
