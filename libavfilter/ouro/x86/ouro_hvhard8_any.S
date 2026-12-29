/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_hvhard8_any
	.p2align	4
	.type	ouro_hvhard8_any,@function
ouro_hvhard8_any:
	testq	%rsi, %rsi
	je	.LBB0_8
	movq	24(%rsp), %rax
	movq	8(%rsp), %rcx
	movss	(%rcx), %xmm1
	movss	4(%rcx), %xmm10
	cvtss2sd	%xmm1, %xmm1
	movss	8(%rcx), %xmm2
	movss	12(%rcx), %xmm3
	movss	16(%rcx), %xmm4
	movaps	%xmm2, %xmm6
	mulss	%xmm2, %xmm6
	movaps	%xmm3, %xmm5
	mulss	%xmm3, %xmm5
	mulss	%xmm6, %xmm5
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %rcx
	andq	%rsi, %rcx
	movaps	%xmm1, %xmm6
	movlhps	%xmm1, %xmm6
	movaps	%xmm10, -24(%rsp)
	movaps	%xmm10, %xmm7
	shufps	$0, %xmm10, %xmm7
	movaps	%xmm3, %xmm8
	shufps	$0, %xmm3, %xmm8
	movaps	%xmm5, %xmm9
	shufps	$0, %xmm5, %xmm9
	movaps	%xmm2, %xmm10
	shufps	$0, %xmm2, %xmm10
	movaps	%xmm4, %xmm11
	shufps	$0, %xmm4, %xmm11
	xorl	%r9d, %r9d
	pxor	%xmm12, %xmm12
	.p2align	4
.LBB0_4:
	movd	(%rdi,%r9), %xmm13
	punpcklbw	%xmm12, %xmm13
	punpcklwd	%xmm12, %xmm13
	cvtdq2pd	%xmm13, %xmm14
	pshufd	$238, %xmm13, %xmm13
	cvtdq2pd	%xmm13, %xmm13
	mulpd	%xmm6, %xmm13
	mulpd	%xmm6, %xmm14
	cvtpd2ps	%xmm14, %xmm14
	cvtpd2ps	%xmm13, %xmm13
	movups	(%rdx,%r9,4), %xmm15
	unpcklpd	%xmm13, %xmm14
	addps	%xmm7, %xmm14
	movaps	%xmm15, %xmm13
	movaps	%xmm14, %xmm0
	addps	%xmm15, %xmm15
	mulps	%xmm14, %xmm15
	subps	%xmm8, %xmm14
	mulps	%xmm13, %xmm13
	mulps	%xmm0, %xmm0
	mulps	%xmm13, %xmm0
	addps	%xmm9, %xmm0
	mulps	%xmm10, %xmm15
	mulps	%xmm8, %xmm15
	xorps	%xmm13, %xmm13
	subps	%xmm15, %xmm13
	movups	(%r8,%r9,4), %xmm15
	mulps	%xmm13, %xmm15
	addps	%xmm0, %xmm15
	mulps	%xmm14, %xmm14
	addps	%xmm15, %xmm14
	cvtps2pd	%xmm14, %xmm0
	movhlps	%xmm14, %xmm14
	cvtps2pd	%xmm14, %xmm13
	xorps	%xmm14, %xmm14
	cmpltpd	%xmm13, %xmm14
	xorps	%xmm15, %xmm15
	cmpltpd	%xmm0, %xmm15
	andpd	%xmm0, %xmm15
	andpd	%xmm13, %xmm14
	sqrtpd	%xmm14, %xmm0
	sqrtpd	%xmm15, %xmm13
	cvtpd2ps	%xmm13, %xmm13
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm13
	cmpnltps	%xmm11, %xmm13
	packssdw	%xmm13, %xmm13
	packsswb	%xmm13, %xmm13
	movd	%xmm13, (%rax,%r9)
	addq	$4, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_4
	cmpq	%rcx, %rsi
	movaps	-24(%rsp), %xmm10
	je	.LBB0_8
.LBB0_6:
	xorpd	%xmm6, %xmm6
	.p2align	4
.LBB0_7:
	movss	(%rdx,%rcx,4), %xmm7
	movzbl	(%rdi,%rcx), %r9d
	xorps	%xmm0, %xmm0
	cvtsi2sd	%r9d, %xmm0
	mulsd	%xmm1, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	addss	%xmm10, %xmm0
	movaps	%xmm7, %xmm8
	movaps	%xmm0, %xmm9
	addss	%xmm7, %xmm7
	mulss	%xmm0, %xmm7
	subss	%xmm3, %xmm0
	mulss	%xmm8, %xmm8
	mulss	%xmm9, %xmm9
	mulss	%xmm8, %xmm9
	addss	%xmm5, %xmm9
	mulss	%xmm2, %xmm7
	mulss	%xmm3, %xmm7
	xorps	%xmm8, %xmm8
	subss	%xmm7, %xmm8
	mulss	(%r8,%rcx,4), %xmm8
	addss	%xmm9, %xmm8
	mulss	%xmm0, %xmm0
	addss	%xmm8, %xmm0
	cvtss2sd	%xmm0, %xmm0
	maxsd	%xmm6, %xmm0
	sqrtsd	%xmm0, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	ucomiss	%xmm0, %xmm4
	setbe	%r9b
	negb	%r9b
	movb	%r9b, (%rax,%rcx)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_7
.LBB0_8:
	retq
.Lfunc_end0:
	.size	ouro_hvhard8_any, .Lfunc_end0-ouro_hvhard8_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
