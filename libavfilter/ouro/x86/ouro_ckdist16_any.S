/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.quad	0x7fffffffffffffff
	.quad	0x7fffffffffffffff
	.text
	.globl	ouro_ckdist16_any
	.p2align	4
	.type	ouro_ckdist16_any,@function
ouro_ckdist16_any:
	testq	%rsi, %rsi
	je	.LBB0_8
	movq	8(%rsp), %rax
	movupd	(%r8), %xmm0
	movsd	16(%r8), %xmm1
	cmpq	$1, %rsi
	jne	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710654, %rcx
	andq	%rsi, %rcx
	movapd	%xmm0, %xmm2
	unpcklpd	%xmm0, %xmm2
	movapd	%xmm0, %xmm3
	unpckhpd	%xmm0, %xmm3
	movapd	%xmm1, %xmm4
	unpcklpd	%xmm1, %xmm4
	xorl	%r8d, %r8d
	pxor	%xmm5, %xmm5
	movapd	.LCPI0_0(%rip), %xmm6
	.p2align	4
.LBB0_4:
	movd	(%rdi,%r8,2), %xmm7
	punpcklwd	%xmm5, %xmm7
	cvtdq2pd	%xmm7, %xmm7
	subpd	%xmm2, %xmm7
	movd	(%rdx,%r8,2), %xmm8
	punpcklwd	%xmm5, %xmm8
	cvtdq2pd	%xmm8, %xmm8
	subpd	%xmm3, %xmm8
	mulpd	%xmm7, %xmm7
	mulpd	%xmm8, %xmm8
	addpd	%xmm7, %xmm8
	divpd	%xmm4, %xmm8
	andpd	%xmm6, %xmm8
	sqrtpd	%xmm8, %xmm7
	movupd	%xmm7, (%rax,%r8,8)
	addq	$2, %r8
	cmpq	%r8, %rcx
	jne	.LBB0_4
	cmpq	%rcx, %rsi
	je	.LBB0_8
.LBB0_6:
	movapd	.LCPI0_0(%rip), %xmm2
	.p2align	4
.LBB0_7:
	movzwl	(%rdi,%rcx,2), %r8d
	movd	%r8d, %xmm3
	pinsrw	$2, (%rdx,%rcx,2), %xmm3
	cvtdq2pd	%xmm3, %xmm3
	subpd	%xmm0, %xmm3
	mulpd	%xmm3, %xmm3
	movapd	%xmm3, %xmm4
	unpckhpd	%xmm3, %xmm4
	addsd	%xmm3, %xmm4
	divsd	%xmm1, %xmm4
	andpd	%xmm2, %xmm4
	xorps	%xmm3, %xmm3
	sqrtsd	%xmm4, %xmm3
	movsd	%xmm3, (%rax,%rcx,8)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_7
.LBB0_8:
	retq
.Lfunc_end0:
	.size	ouro_ckdist16_any, .Lfunc_end0-ouro_ckdist16_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
