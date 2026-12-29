/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_xfdist8_any
	.p2align	4
	.type	ouro_xfdist8_any,@function
ouro_xfdist8_any:
	testq	%rsi, %rsi
	je	.LBB0_8
	movq	8(%rsp), %rax
	movss	(%r8), %xmm0
	cvtss2sd	%xmm0, %xmm0
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %rcx
	andq	%rsi, %rcx
	movaps	%xmm0, %xmm1
	movlhps	%xmm0, %xmm1
	xorl	%r8d, %r8d
	pxor	%xmm2, %xmm2
	.p2align	4
.LBB0_4:
	movd	(%rdi,%r8), %xmm3
	punpcklbw	%xmm2, %xmm3
	punpcklwd	%xmm2, %xmm3
	cvtdq2pd	%xmm3, %xmm4
	pshufd	$238, %xmm3, %xmm3
	cvtdq2pd	%xmm3, %xmm3
	divpd	%xmm1, %xmm3
	divpd	%xmm1, %xmm4
	cvtpd2ps	%xmm4, %xmm4
	cvtpd2ps	%xmm3, %xmm3
	unpcklpd	%xmm3, %xmm4
	movd	(%rdx,%r8), %xmm3
	punpcklbw	%xmm2, %xmm3
	punpcklwd	%xmm2, %xmm3
	cvtdq2pd	%xmm3, %xmm5
	pshufd	$238, %xmm3, %xmm3
	cvtdq2pd	%xmm3, %xmm3
	divpd	%xmm1, %xmm3
	divpd	%xmm1, %xmm5
	cvtpd2ps	%xmm5, %xmm5
	cvtpd2ps	%xmm3, %xmm3
	unpcklpd	%xmm3, %xmm5
	subps	%xmm5, %xmm4
	movups	(%rax,%r8,4), %xmm3
	mulps	%xmm4, %xmm4
	addps	%xmm3, %xmm4
	movups	%xmm4, (%rax,%r8,4)
	addq	$4, %r8
	cmpq	%r8, %rcx
	jne	.LBB0_4
	cmpq	%rcx, %rsi
	je	.LBB0_8
.LBB0_6:
	movlhps	%xmm0, %xmm0
	.p2align	4
.LBB0_7:
	movzbl	(%rdi,%rcx), %r8d
	movzbl	(%rdx,%rcx), %r9d
	movd	%r8d, %xmm1
	pinsrw	$2, %r9d, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	divpd	%xmm0, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	movapd	%xmm1, %xmm2
	shufps	$85, %xmm1, %xmm2
	subss	%xmm2, %xmm1
	mulss	%xmm1, %xmm1
	addss	(%rax,%rcx,4), %xmm1
	movss	%xmm1, (%rax,%rcx,4)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_7
.LBB0_8:
	retq
.Lfunc_end0:
	.size	ouro_xfdist8_any, .Lfunc_end0-ouro_xfdist8_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
