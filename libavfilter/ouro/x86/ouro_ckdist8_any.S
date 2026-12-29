/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.quad	0x7fffffffffffffff
	.quad	0x7fffffffffffffff
	.text
	.globl	ouro_ckdist8_any
	.p2align	4
	.type	ouro_ckdist8_any,@function
ouro_ckdist8_any:
	testq	%rsi, %rsi
	je	.LBB0_14
	movq	8(%rsp), %rax
	movupd	(%r8), %xmm7
	movsd	16(%r8), %xmm8
	cmpq	$1, %rsi
	jne	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %r8
	movapd	%xmm7, %xmm13
	unpcklpd	%xmm7, %xmm13
	movapd	%xmm7, %xmm3
	unpckhpd	%xmm7, %xmm3
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%ecx, %ecx
	jmp	.LBB0_9
.LBB0_5:
	movapd	%xmm7, -40(%rsp)
	movq	%rsi, %rcx
	andq	%r8, %rcx
	movapd	%xmm8, -56(%rsp)
	unpcklpd	%xmm8, %xmm8
	movapd	%xmm8, -24(%rsp)
	xorl	%r9d, %r9d
	.p2align	4
.LBB0_6:
	movdqu	(%rdi,%r9), %xmm10
	movdqa	%xmm10, %xmm9
	pxor	%xmm2, %xmm2
	punpckhbw	%xmm2, %xmm9
	movdqa	%xmm9, %xmm0
	punpckhwd	%xmm2, %xmm0
	pshufd	$238, %xmm0, %xmm1
	cvtdq2pd	%xmm1, %xmm6
	cvtdq2pd	%xmm0, %xmm14
	punpcklbw	%xmm2, %xmm10
	movdqa	%xmm10, %xmm1
	punpcklwd	%xmm2, %xmm1
	pshufd	$238, %xmm1, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	punpckhwd	%xmm2, %xmm10
	pshufd	$238, %xmm10, %xmm5
	cvtdq2pd	%xmm5, %xmm15
	punpcklwd	%xmm2, %xmm9
	pshufd	$238, %xmm9, %xmm5
	cvtdq2pd	%xmm5, %xmm12
	cvtdq2pd	%xmm1, %xmm11
	subpd	%xmm13, %xmm15
	subpd	%xmm13, %xmm0
	subpd	%xmm13, %xmm14
	subpd	%xmm13, %xmm6
	movdqu	(%rdx,%r9), %xmm1
	movdqa	%xmm1, %xmm5
	punpckhbw	%xmm2, %xmm5
	movdqa	%xmm5, %xmm8
	punpckhwd	%xmm2, %xmm8
	pshufd	$238, %xmm8, %xmm7
	cvtdq2pd	%xmm7, %xmm7
	cvtdq2pd	%xmm8, %xmm8
	punpcklbw	%xmm2, %xmm1
	subpd	%xmm3, %xmm7
	mulpd	%xmm6, %xmm6
	mulpd	%xmm7, %xmm7
	addpd	%xmm6, %xmm7
	movapd	%xmm13, %xmm4
	movdqa	%xmm1, %xmm13
	punpcklwd	%xmm2, %xmm13
	subpd	%xmm3, %xmm8
	mulpd	%xmm14, %xmm14
	mulpd	%xmm8, %xmm8
	addpd	%xmm14, %xmm8
	pshufd	$238, %xmm13, %xmm6
	cvtdq2pd	%xmm6, %xmm14
	punpckhwd	%xmm2, %xmm1
	subpd	%xmm3, %xmm14
	mulpd	%xmm0, %xmm0
	mulpd	%xmm14, %xmm14
	addpd	%xmm0, %xmm14
	pshufd	$238, %xmm1, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	punpcklwd	%xmm2, %xmm5
	subpd	%xmm3, %xmm0
	mulpd	%xmm15, %xmm15
	mulpd	%xmm0, %xmm0
	addpd	%xmm15, %xmm0
	pshufd	$238, %xmm5, %xmm6
	cvtdq2pd	%xmm6, %xmm6
	subpd	%xmm4, %xmm12
	subpd	%xmm3, %xmm6
	mulpd	%xmm12, %xmm12
	mulpd	%xmm6, %xmm6
	addpd	%xmm12, %xmm6
	subpd	%xmm4, %xmm11
	cvtdq2pd	%xmm13, %xmm12
	movapd	%xmm4, %xmm13
	subpd	%xmm3, %xmm12
	mulpd	%xmm11, %xmm11
	mulpd	%xmm12, %xmm12
	addpd	%xmm11, %xmm12
	cvtdq2pd	%xmm10, %xmm11
	cvtdq2pd	%xmm1, %xmm10
	subpd	%xmm4, %xmm11
	subpd	%xmm3, %xmm10
	mulpd	%xmm11, %xmm11
	mulpd	%xmm10, %xmm10
	addpd	%xmm11, %xmm10
	cvtdq2pd	%xmm9, %xmm9
	subpd	%xmm4, %xmm9
	cvtdq2pd	%xmm5, %xmm1
	subpd	%xmm3, %xmm1
	mulpd	%xmm9, %xmm9
	mulpd	%xmm1, %xmm1
	addpd	%xmm9, %xmm1
	movapd	-24(%rsp), %xmm2
	divpd	%xmm2, %xmm1
	movapd	.LCPI0_0(%rip), %xmm4
	andpd	%xmm4, %xmm1
	sqrtpd	%xmm1, %xmm1
	movupd	%xmm1, 64(%rax,%r9,8)
	divpd	%xmm2, %xmm10
	andpd	%xmm4, %xmm10
	sqrtpd	%xmm10, %xmm1
	movupd	%xmm1, 32(%rax,%r9,8)
	divpd	%xmm2, %xmm12
	andpd	%xmm4, %xmm12
	sqrtpd	%xmm12, %xmm1
	movupd	%xmm1, (%rax,%r9,8)
	divpd	%xmm2, %xmm6
	andpd	%xmm4, %xmm6
	sqrtpd	%xmm6, %xmm1
	movupd	%xmm1, 80(%rax,%r9,8)
	divpd	%xmm2, %xmm0
	andpd	%xmm4, %xmm0
	sqrtpd	%xmm0, %xmm0
	movupd	%xmm0, 48(%rax,%r9,8)
	divpd	%xmm2, %xmm14
	andpd	%xmm4, %xmm14
	sqrtpd	%xmm14, %xmm0
	movupd	%xmm0, 16(%rax,%r9,8)
	divpd	%xmm2, %xmm8
	andpd	%xmm4, %xmm8
	sqrtpd	%xmm8, %xmm0
	movupd	%xmm0, 96(%rax,%r9,8)
	divpd	%xmm2, %xmm7
	andpd	%xmm4, %xmm7
	sqrtpd	%xmm7, %xmm0
	movupd	%xmm0, 112(%rax,%r9,8)
	addq	$16, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_6
	cmpq	%rcx, %rsi
	movapd	-40(%rsp), %xmm7
	movapd	-56(%rsp), %xmm8
	je	.LBB0_14
	testb	$14, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%rcx, %r9
	addq	$14, %r8
	movq	%r8, %rcx
	andq	%rsi, %rcx
	movapd	%xmm8, %xmm0
	unpcklpd	%xmm8, %xmm0
	xorpd	%xmm1, %xmm1
	movapd	.LCPI0_0(%rip), %xmm4
	.p2align	4
.LBB0_10:
	movzwl	(%rdi,%r9), %r8d
	movd	%r8d, %xmm5
	punpcklbw	%xmm1, %xmm5
	punpcklwd	%xmm1, %xmm5
	cvtdq2pd	%xmm5, %xmm5
	subpd	%xmm13, %xmm5
	movzwl	(%rdx,%r9), %r8d
	movd	%r8d, %xmm6
	punpcklbw	%xmm1, %xmm6
	punpcklwd	%xmm1, %xmm6
	cvtdq2pd	%xmm6, %xmm6
	subpd	%xmm3, %xmm6
	mulpd	%xmm5, %xmm5
	mulpd	%xmm6, %xmm6
	addpd	%xmm5, %xmm6
	divpd	%xmm0, %xmm6
	andpd	%xmm4, %xmm6
	sqrtpd	%xmm6, %xmm5
	movupd	%xmm5, (%rax,%r9,8)
	addq	$2, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_10
	cmpq	%rcx, %rsi
	je	.LBB0_14
.LBB0_12:
	movapd	.LCPI0_0(%rip), %xmm0
	.p2align	4
.LBB0_13:
	movzbl	(%rdi,%rcx), %r8d
	movzbl	(%rdx,%rcx), %r9d
	movd	%r8d, %xmm1
	pinsrw	$2, %r9d, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	subpd	%xmm7, %xmm1
	mulpd	%xmm1, %xmm1
	movapd	%xmm1, %xmm2
	unpckhpd	%xmm1, %xmm2
	addsd	%xmm1, %xmm2
	divsd	%xmm8, %xmm2
	andpd	%xmm0, %xmm2
	xorps	%xmm1, %xmm1
	sqrtsd	%xmm2, %xmm1
	movsd	%xmm1, (%rax,%rcx,8)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_13
.LBB0_14:
	retq
.Lfunc_end0:
	.size	ouro_ckdist8_any, .Lfunc_end0-ouro_ckdist8_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
