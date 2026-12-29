/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.quad	0x406fe00000000000
	.quad	0x406fe00000000000
.LCPI0_1:
	.long	0x437f0000
	.long	0x437f0000
	.long	0x437f0000
	.long	0x437f0000
.LCPI0_2:
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
.LCPI0_3:
	.quad	0x3ff0000000000000
	.quad	0x3ff0000000000000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_4:
	.quad	0x406fe00000000000
.LCPI0_5:
	.quad	0x3ff0000000000000
	.text
	.globl	ouro_dsrow_any
	.p2align	4
	.type	ouro_dsrow_any,@function
ouro_dsrow_any:
	testq	%rsi, %rsi
	je	.LBB0_14
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$648, %rsp
	movq	%r8, %rbx
	movq	%rdx, %r14
	movq	%rdi, %r12
	movq	704(%rsp), %rax
	movsd	(%rax), %xmm1
	movsd	8(%rax), %xmm0
	shufps	$225, %xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm2
	movss	16(%rax), %xmm0
	cvtss2sd	%xmm0, %xmm5
	movss	20(%rax), %xmm0
	cvtss2sd	%xmm0, %xmm4
	xorl	%ebp, %ebp
	cmpq	$4, %rsi
	movq	%rsi, 280(%rsp)
	movaps	%xmm5, 384(%rsp)
	movaps	%xmm4, 368(%rsp)
	movaps	%xmm1, 624(%rsp)
	movdqa	%xmm2, 400(%rsp)
	jae	.LBB0_3
	xorl	%r15d, %r15d
	movdqa	%xmm2, %xmm8
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %rax
	movaps	%xmm1, %xmm0
	shufps	$85, %xmm1, %xmm0
	movaps	%xmm1, %xmm6
	shufps	$0, %xmm1, %xmm6
	movdqa	%xmm2, %xmm7
	punpckhqdq	%xmm2, %xmm7
	punpcklqdq	%xmm2, %xmm2
	movdqa	%xmm2, 416(%rsp)
	cmpq	$16, %rsi
	movaps	%xmm0, 432(%rsp)
	movaps	%xmm6, 352(%rsp)
	movdqa	%xmm7, 336(%rsp)
	jae	.LBB0_5
	xorl	%r15d, %r15d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r15
	andq	%rax, %r15
	movlhps	%xmm4, %xmm4
	movaps	%xmm4, 496(%rsp)
	movlhps	%xmm5, %xmm5
	movaps	%xmm5, 480(%rsp)
	xorl	%r13d, %r13d
	.p2align	4
.LBB0_6:
	movdqu	(%r12,%r13), %xmm4
	movdqa	%xmm4, %xmm3
	pxor	%xmm7, %xmm7
	punpckhbw	%xmm7, %xmm3
	movdqa	%xmm3, %xmm1
	punpckhwd	%xmm7, %xmm1
	cvtdq2pd	%xmm1, %xmm0
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm2
	punpcklwd	%xmm7, %xmm3
	cvtdq2pd	%xmm3, %xmm1
	pshufd	$238, %xmm3, %xmm3
	cvtdq2pd	%xmm3, %xmm3
	punpcklbw	%xmm7, %xmm4
	movdqa	%xmm4, %xmm5
	punpckhwd	%xmm7, %xmm5
	cvtdq2pd	%xmm5, %xmm6
	pshufd	$238, %xmm5, %xmm5
	cvtdq2pd	%xmm5, %xmm5
	punpcklwd	%xmm7, %xmm4
	cvtdq2pd	%xmm4, %xmm7
	pshufd	$238, %xmm4, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	movapd	.LCPI0_0(%rip), %xmm15
	divpd	%xmm15, %xmm4
	divpd	%xmm15, %xmm7
	divpd	%xmm15, %xmm5
	divpd	%xmm15, %xmm6
	divpd	%xmm15, %xmm3
	divpd	%xmm15, %xmm1
	divpd	%xmm15, %xmm2
	divpd	%xmm15, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	cvtpd2ps	%xmm2, %xmm10
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm3, %xmm11
	cvtpd2ps	%xmm6, %xmm3
	cvtpd2ps	%xmm5, %xmm5
	cvtpd2ps	%xmm7, %xmm2
	movapd	%xmm2, 48(%rsp)
	cvtpd2ps	%xmm4, %xmm4
	movdqu	(%r14,%r13), %xmm14
	movdqa	%xmm14, %xmm9
	xorpd	%xmm2, %xmm2
	punpckhbw	%xmm2, %xmm9
	movdqa	%xmm9, %xmm7
	punpckhwd	%xmm2, %xmm7
	cvtdq2pd	%xmm7, %xmm6
	pshufd	$238, %xmm7, %xmm7
	cvtdq2pd	%xmm7, %xmm8
	punpcklwd	%xmm2, %xmm9
	cvtdq2pd	%xmm9, %xmm7
	pshufd	$238, %xmm9, %xmm9
	cvtdq2pd	%xmm9, %xmm9
	punpcklbw	%xmm2, %xmm14
	movdqa	%xmm14, %xmm13
	punpckhwd	%xmm2, %xmm13
	cvtdq2pd	%xmm13, %xmm12
	pshufd	$238, %xmm13, %xmm13
	cvtdq2pd	%xmm13, %xmm13
	unpcklpd	%xmm10, %xmm0
	movapd	%xmm0, 128(%rsp)
	punpcklwd	%xmm2, %xmm14
	cvtdq2pd	%xmm14, %xmm10
	unpcklpd	%xmm11, %xmm1
	movapd	%xmm1, 32(%rsp)
	pshufd	$238, %xmm14, %xmm11
	cvtdq2pd	%xmm11, %xmm11
	divpd	%xmm15, %xmm11
	divpd	%xmm15, %xmm10
	divpd	%xmm15, %xmm13
	divpd	%xmm15, %xmm12
	divpd	%xmm15, %xmm9
	divpd	%xmm15, %xmm7
	divpd	%xmm15, %xmm8
	divpd	%xmm15, %xmm6
	cvtpd2ps	%xmm6, %xmm14
	cvtpd2ps	%xmm8, %xmm6
	cvtpd2ps	%xmm7, %xmm2
	cvtpd2ps	%xmm9, %xmm9
	cvtpd2ps	%xmm12, %xmm12
	cvtpd2ps	%xmm13, %xmm15
	cvtpd2ps	%xmm10, %xmm1
	cvtpd2ps	%xmm11, %xmm11
	unpcklpd	%xmm5, %xmm3
	movapd	%xmm3, 16(%rsp)
	movdqu	(%rbx,%r13), %xmm13
	movdqa	%xmm13, %xmm7
	xorpd	%xmm0, %xmm0
	punpckhbw	%xmm0, %xmm7
	movdqa	%xmm7, %xmm8
	punpckhwd	%xmm0, %xmm8
	cvtdq2pd	%xmm8, %xmm5
	movapd	48(%rsp), %xmm3
	unpcklpd	%xmm4, %xmm3
	pshufd	$238, %xmm8, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	unpcklpd	%xmm6, %xmm14
	movapd	%xmm14, 288(%rsp)
	punpcklwd	%xmm0, %xmm7
	cvtdq2pd	%xmm7, %xmm6
	pshufd	$238, %xmm7, %xmm7
	cvtdq2pd	%xmm7, %xmm7
	punpcklbw	%xmm0, %xmm13
	movdqa	%xmm13, %xmm10
	punpckhwd	%xmm0, %xmm10
	xorpd	%xmm14, %xmm14
	cvtdq2pd	%xmm10, %xmm8
	unpcklpd	%xmm9, %xmm2
	movapd	%xmm2, 512(%rsp)
	pshufd	$238, %xmm10, %xmm9
	cvtdq2pd	%xmm9, %xmm9
	movapd	%xmm12, %xmm0
	unpcklpd	%xmm15, %xmm0
	movapd	%xmm0, 528(%rsp)
	punpcklwd	%xmm14, %xmm13
	cvtdq2pd	%xmm13, %xmm10
	unpcklpd	%xmm11, %xmm1
	movapd	%xmm1, 544(%rsp)
	pshufd	$238, %xmm13, %xmm11
	cvtdq2pd	%xmm11, %xmm11
	movapd	.LCPI0_0(%rip), %xmm15
	divpd	%xmm15, %xmm11
	divpd	%xmm15, %xmm10
	divpd	%xmm15, %xmm9
	divpd	%xmm15, %xmm8
	divpd	%xmm15, %xmm7
	divpd	%xmm15, %xmm6
	divpd	%xmm15, %xmm4
	divpd	%xmm15, %xmm5
	cvtpd2ps	%xmm5, %xmm12
	cvtpd2ps	%xmm4, %xmm4
	cvtpd2ps	%xmm6, %xmm6
	cvtpd2ps	%xmm7, %xmm5
	unpcklpd	%xmm4, %xmm12
	movapd	%xmm12, 560(%rsp)
	unpcklpd	%xmm5, %xmm6
	movapd	%xmm6, %xmm7
	movapd	%xmm6, 608(%rsp)
	cvtpd2ps	%xmm8, %xmm6
	cvtpd2ps	%xmm9, %xmm4
	cvtpd2ps	%xmm10, %xmm5
	unpcklpd	%xmm4, %xmm6
	movapd	%xmm6, 592(%rsp)
	cvtpd2ps	%xmm11, %xmm4
	unpcklpd	%xmm4, %xmm5
	movapd	%xmm5, 576(%rsp)
	movaps	432(%rsp), %xmm10
	movaps	%xmm10, %xmm4
	mulps	%xmm5, %xmm4
	movaps	%xmm10, %xmm5
	mulps	%xmm6, %xmm5
	movaps	%xmm10, %xmm6
	mulps	%xmm7, %xmm6
	movaps	352(%rsp), %xmm11
	movaps	%xmm11, %xmm7
	mulps	%xmm1, %xmm7
	addps	%xmm4, %xmm7
	movaps	%xmm11, %xmm8
	mulps	%xmm0, %xmm8
	addps	%xmm5, %xmm8
	movaps	%xmm11, %xmm9
	mulps	%xmm2, %xmm9
	addps	%xmm6, %xmm9
	movaps	%xmm10, %xmm4
	mulps	%xmm12, %xmm4
	movaps	%xmm11, %xmm10
	mulps	288(%rsp), %xmm10
	addps	%xmm4, %xmm10
	movapd	%xmm3, %xmm4
	subps	%xmm7, %xmm4
	movaps	16(%rsp), %xmm2
	movaps	%xmm2, %xmm5
	subps	%xmm8, %xmm5
	movaps	32(%rsp), %xmm1
	movaps	%xmm1, %xmm6
	subps	%xmm9, %xmm6
	movaps	128(%rsp), %xmm0
	movaps	%xmm0, %xmm7
	subps	%xmm10, %xmm7
	cvtps2pd	%xmm7, %xmm8
	xorps	%xmm9, %xmm9
	cmpltpd	%xmm8, %xmm9
	andpd	%xmm8, %xmm9
	movapd	%xmm9, %xmm10
	movhlps	%xmm7, %xmm7
	cvtps2pd	%xmm7, %xmm7
	xorpd	%xmm9, %xmm9
	cmpltpd	%xmm7, %xmm9
	cvtps2pd	%xmm6, %xmm8
	andpd	%xmm7, %xmm9
	movapd	%xmm9, %xmm11
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm8, %xmm7
	andpd	%xmm8, %xmm7
	movapd	%xmm7, 160(%rsp)
	movhlps	%xmm6, %xmm6
	cvtps2pd	%xmm6, %xmm6
	xorpd	%xmm8, %xmm8
	cmpltpd	%xmm6, %xmm8
	andpd	%xmm6, %xmm8
	movapd	%xmm8, 48(%rsp)
	cvtps2pd	%xmm5, %xmm6
	xorpd	%xmm9, %xmm9
	cmpltpd	%xmm6, %xmm9
	andpd	%xmm6, %xmm9
	movapd	%xmm9, %xmm12
	movhlps	%xmm5, %xmm5
	cvtps2pd	%xmm5, %xmm5
	xorpd	%xmm6, %xmm6
	cmpltpd	%xmm5, %xmm6
	andpd	%xmm5, %xmm6
	movapd	%xmm6, %xmm13
	cvtps2pd	%xmm4, %xmm5
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm4
	xorpd	%xmm6, %xmm6
	cmpltpd	%xmm5, %xmm6
	andpd	%xmm5, %xmm6
	movapd	%xmm6, %xmm14
	xorpd	%xmm5, %xmm5
	cmpltpd	%xmm4, %xmm5
	andpd	%xmm4, %xmm5
	movapd	%xmm5, %xmm15
	movapd	%xmm8, %xmm6
	movapd	336(%rsp), %xmm9
	mulpd	%xmm9, %xmm6
	movapd	%xmm7, %xmm5
	mulpd	%xmm9, %xmm5
	movapd	%xmm11, %xmm7
	movapd	%xmm11, 176(%rsp)
	mulpd	%xmm9, %xmm7
	movapd	%xmm10, %xmm4
	movapd	%xmm10, 224(%rsp)
	mulpd	%xmm9, %xmm4
	cvtpd2ps	%xmm4, %xmm4
	cvtpd2ps	%xmm7, %xmm7
	cvtpd2ps	%xmm5, %xmm5
	cvtpd2ps	%xmm6, %xmm6
	unpcklpd	%xmm7, %xmm4
	unpcklpd	%xmm6, %xmm5
	movapd	%xmm13, (%rsp)
	movapd	%xmm13, %xmm7
	mulpd	%xmm9, %xmm7
	movapd	%xmm12, 192(%rsp)
	movapd	%xmm12, %xmm6
	mulpd	%xmm9, %xmm6
	cvtpd2ps	%xmm6, %xmm6
	cvtpd2ps	%xmm7, %xmm7
	unpcklpd	%xmm7, %xmm6
	movapd	%xmm14, 144(%rsp)
	movapd	%xmm14, %xmm7
	mulpd	%xmm9, %xmm7
	cvtpd2ps	%xmm7, %xmm7
	movapd	%xmm15, %xmm8
	movapd	%xmm15, 208(%rsp)
	mulpd	%xmm9, %xmm8
	cvtpd2ps	%xmm8, %xmm8
	unpcklpd	%xmm8, %xmm7
	addps	%xmm3, %xmm7
	addps	%xmm2, %xmm6
	addps	%xmm1, %xmm5
	addps	%xmm0, %xmm4
	movapd	%xmm13, %xmm0
	movapd	496(%rsp), %xmm8
	mulpd	%xmm8, %xmm0
	movapd	%xmm12, %xmm1
	mulpd	%xmm8, %xmm1
	movapd	%xmm15, %xmm2
	mulpd	%xmm8, %xmm2
	movapd	%xmm14, %xmm3
	mulpd	%xmm8, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm2, %xmm3
	movapd	%xmm3, 304(%rsp)
	unpcklpd	%xmm0, %xmm1
	movapd	%xmm1, %xmm2
	movapd	%xmm1, 256(%rsp)
	movapd	48(%rsp), %xmm0
	mulpd	%xmm8, %xmm0
	movapd	160(%rsp), %xmm1
	mulpd	%xmm8, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm1
	movapd	%xmm1, 464(%rsp)
	movapd	%xmm10, %xmm0
	mulpd	%xmm8, %xmm0
	cvtpd2ps	%xmm0, %xmm9
	movapd	%xmm11, %xmm0
	mulpd	%xmm8, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm9
	movapd	%xmm9, 448(%rsp)
	addps	%xmm3, %xmm7
	movaps	.LCPI0_1(%rip), %xmm8
	mulps	%xmm8, %xmm7
	cvtps2pd	%xmm7, %xmm0
	movapd	.LCPI0_0(%rip), %xmm3
	minpd	%xmm3, %xmm0
	xorpd	%xmm10, %xmm10
	cmpltpd	%xmm0, %xmm10
	andpd	%xmm0, %xmm10
	movapd	%xmm10, 240(%rsp)
	movhlps	%xmm7, %xmm7
	cvtps2pd	%xmm7, %xmm0
	minpd	%xmm3, %xmm0
	xorps	%xmm7, %xmm7
	cmpltpd	%xmm0, %xmm7
	andpd	%xmm0, %xmm7
	movapd	%xmm7, 320(%rsp)
	addps	%xmm2, %xmm6
	mulps	%xmm8, %xmm6
	cvtps2pd	%xmm6, %xmm0
	minpd	%xmm3, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm0, %xmm2
	andpd	%xmm0, %xmm2
	movapd	%xmm2, 64(%rsp)
	movhlps	%xmm6, %xmm6
	cvtps2pd	%xmm6, %xmm0
	minpd	%xmm3, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm0, %xmm2
	andpd	%xmm0, %xmm2
	movapd	%xmm2, 80(%rsp)
	addps	%xmm1, %xmm5
	mulps	%xmm8, %xmm5
	cvtps2pd	%xmm5, %xmm0
	minpd	%xmm3, %xmm0
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm0, %xmm1
	andpd	%xmm0, %xmm1
	movapd	%xmm1, 96(%rsp)
	addps	%xmm9, %xmm4
	mulps	%xmm8, %xmm4
	movhlps	%xmm5, %xmm5
	cvtps2pd	%xmm5, %xmm0
	minpd	%xmm3, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm0, %xmm2
	cvtps2pd	%xmm4, %xmm1
	andpd	%xmm0, %xmm2
	movapd	%xmm2, 112(%rsp)
	minpd	%xmm3, %xmm1
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	andpd	%xmm1, %xmm0
	movapd	%xmm0, 16(%rsp)
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm1
	minpd	%xmm3, %xmm1
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	andpd	%xmm1, %xmm0
	movapd	%xmm0, 32(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 128(%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movdqa	128(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 128(%rsp)
	movaps	16(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 32(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 32(%rsp)
	movaps	112(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 16(%rsp)
	pshufd	$238, 112(%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 16(%rsp)
	movaps	96(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 112(%rsp)
	pshufd	$238, 96(%rsp), %xmm0
	callq	floor@PLT
	movdqa	112(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 112(%rsp)
	movaps	80(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 96(%rsp)
	pshufd	$238, 80(%rsp), %xmm0
	callq	floor@PLT
	movdqa	96(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 96(%rsp)
	movaps	64(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 80(%rsp)
	pshufd	$238, 64(%rsp), %xmm0
	callq	floor@PLT
	movdqa	80(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 80(%rsp)
	movaps	320(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 64(%rsp)
	pshufd	$238, 320(%rsp), %xmm0
	callq	floor@PLT
	movdqa	64(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 64(%rsp)
	movaps	240(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 320(%rsp)
	pshufd	$238, 240(%rsp), %xmm0
	callq	floor@PLT
	movdqa	320(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	64(%rsp), %xmm1
	cvttpd2dq	80(%rsp), %xmm2
	cvttpd2dq	96(%rsp), %xmm3
	unpcklpd	%xmm1, %xmm0
	unpcklpd	%xmm3, %xmm2
	cvttpd2dq	112(%rsp), %xmm1
	cvttpd2dq	16(%rsp), %xmm3
	cvttpd2dq	32(%rsp), %xmm4
	unpcklpd	%xmm3, %xmm1
	cvttpd2dq	128(%rsp), %xmm3
	unpcklpd	%xmm3, %xmm4
	movapd	.LCPI0_2(%rip), %xmm3
	andpd	%xmm3, %xmm4
	andpd	%xmm3, %xmm1
	packuswb	%xmm4, %xmm1
	andpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm0
	packuswb	%xmm2, %xmm0
	packuswb	%xmm1, %xmm0
	movapd	208(%rsp), %xmm2
	movapd	416(%rsp), %xmm6
	mulpd	%xmm6, %xmm2
	movapd	(%rsp), %xmm3
	movapd	48(%rsp), %xmm5
	movapd	176(%rsp), %xmm4
	movapd	224(%rsp), %xmm1
	mulpd	%xmm6, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	mulpd	%xmm6, %xmm4
	cvtpd2ps	%xmm4, %xmm4
	unpcklpd	%xmm4, %xmm1
	movapd	160(%rsp), %xmm4
	mulpd	%xmm6, %xmm4
	cvtpd2ps	%xmm4, %xmm4
	mulpd	%xmm6, %xmm5
	cvtpd2ps	%xmm5, %xmm5
	unpcklpd	%xmm5, %xmm4
	movapd	192(%rsp), %xmm5
	mulpd	%xmm6, %xmm5
	cvtpd2ps	%xmm5, %xmm5
	mulpd	%xmm6, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	unpcklpd	%xmm3, %xmm5
	movapd	144(%rsp), %xmm3
	mulpd	%xmm6, %xmm3
	cvtpd2ps	%xmm3, %xmm7
	cvtpd2ps	%xmm2, %xmm2
	unpcklpd	%xmm2, %xmm7
	addps	544(%rsp), %xmm7
	addps	528(%rsp), %xmm5
	addps	512(%rsp), %xmm4
	addps	288(%rsp), %xmm1
	addps	448(%rsp), %xmm1
	addps	464(%rsp), %xmm4
	addps	256(%rsp), %xmm5
	addps	304(%rsp), %xmm7
	movaps	.LCPI0_1(%rip), %xmm6
	mulps	%xmm6, %xmm4
	mulps	%xmm6, %xmm1
	cvtps2pd	%xmm1, %xmm2
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	cvtps2pd	%xmm4, %xmm3
	mulps	%xmm6, %xmm7
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm4
	mulps	%xmm6, %xmm5
	cvtps2pd	%xmm5, %xmm6
	movhlps	%xmm5, %xmm5
	cvtps2pd	%xmm5, %xmm5
	cvtps2pd	%xmm7, %xmm8
	movdqu	%xmm0, (%r12,%r13)
	movhlps	%xmm7, %xmm7
	cvtps2pd	%xmm7, %xmm0
	movapd	.LCPI0_0(%rip), %xmm7
	minpd	%xmm7, %xmm8
	minpd	%xmm7, %xmm0
	minpd	%xmm7, %xmm6
	minpd	%xmm7, %xmm5
	minpd	%xmm7, %xmm3
	minpd	%xmm7, %xmm4
	minpd	%xmm7, %xmm2
	minpd	%xmm7, %xmm1
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm8, %xmm7
	andpd	%xmm8, %xmm7
	movapd	%xmm7, 288(%rsp)
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm0, %xmm7
	andpd	%xmm0, %xmm7
	movapd	%xmm7, 240(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm6, %xmm0
	andpd	%xmm6, %xmm0
	movapd	%xmm0, 64(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm5, %xmm0
	andpd	%xmm5, %xmm0
	movapd	%xmm0, 80(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm3, %xmm0
	andpd	%xmm3, %xmm0
	movapd	%xmm0, 96(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm4, %xmm0
	andpd	%xmm4, %xmm0
	movapd	%xmm0, 112(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm2, %xmm0
	andpd	%xmm2, %xmm0
	movapd	%xmm0, 16(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	andpd	%xmm1, %xmm0
	movapd	%xmm0, 32(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 128(%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movdqa	128(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 128(%rsp)
	movaps	16(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 32(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 32(%rsp)
	movaps	112(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 16(%rsp)
	pshufd	$238, 112(%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 16(%rsp)
	movaps	96(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 112(%rsp)
	pshufd	$238, 96(%rsp), %xmm0
	callq	floor@PLT
	movdqa	112(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 112(%rsp)
	movaps	80(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 96(%rsp)
	pshufd	$238, 80(%rsp), %xmm0
	callq	floor@PLT
	movdqa	96(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 96(%rsp)
	movaps	64(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 80(%rsp)
	pshufd	$238, 64(%rsp), %xmm0
	callq	floor@PLT
	movdqa	80(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 80(%rsp)
	movaps	240(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 64(%rsp)
	pshufd	$238, 240(%rsp), %xmm0
	callq	floor@PLT
	movdqa	64(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 64(%rsp)
	movaps	288(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 240(%rsp)
	pshufd	$238, 288(%rsp), %xmm0
	callq	floor@PLT
	movdqa	240(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	64(%rsp), %xmm1
	cvttpd2dq	80(%rsp), %xmm2
	cvttpd2dq	96(%rsp), %xmm3
	unpcklpd	%xmm1, %xmm0
	unpcklpd	%xmm3, %xmm2
	cvttpd2dq	112(%rsp), %xmm1
	cvttpd2dq	16(%rsp), %xmm3
	cvttpd2dq	32(%rsp), %xmm4
	unpcklpd	%xmm3, %xmm1
	cvttpd2dq	128(%rsp), %xmm3
	unpcklpd	%xmm3, %xmm4
	movapd	.LCPI0_2(%rip), %xmm3
	andpd	%xmm3, %xmm4
	andpd	%xmm3, %xmm1
	packuswb	%xmm4, %xmm1
	andpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm0
	packuswb	%xmm2, %xmm0
	packuswb	%xmm1, %xmm0
	movapd	208(%rsp), %xmm2
	movapd	480(%rsp), %xmm6
	mulpd	%xmm6, %xmm2
	movapd	(%rsp), %xmm3
	movapd	48(%rsp), %xmm5
	movapd	176(%rsp), %xmm4
	movapd	224(%rsp), %xmm1
	mulpd	%xmm6, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	mulpd	%xmm6, %xmm4
	cvtpd2ps	%xmm4, %xmm4
	unpcklpd	%xmm4, %xmm1
	movapd	160(%rsp), %xmm4
	mulpd	%xmm6, %xmm4
	cvtpd2ps	%xmm4, %xmm4
	mulpd	%xmm6, %xmm5
	cvtpd2ps	%xmm5, %xmm5
	unpcklpd	%xmm5, %xmm4
	movapd	192(%rsp), %xmm5
	mulpd	%xmm6, %xmm5
	cvtpd2ps	%xmm5, %xmm5
	mulpd	%xmm6, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	unpcklpd	%xmm3, %xmm5
	movapd	144(%rsp), %xmm3
	mulpd	%xmm6, %xmm3
	cvtpd2ps	%xmm3, %xmm7
	cvtpd2ps	%xmm2, %xmm2
	unpcklpd	%xmm2, %xmm7
	addps	576(%rsp), %xmm7
	addps	592(%rsp), %xmm5
	addps	608(%rsp), %xmm4
	addps	560(%rsp), %xmm1
	addps	448(%rsp), %xmm1
	addps	464(%rsp), %xmm4
	addps	256(%rsp), %xmm5
	addps	304(%rsp), %xmm7
	movaps	.LCPI0_1(%rip), %xmm6
	mulps	%xmm6, %xmm4
	mulps	%xmm6, %xmm1
	cvtps2pd	%xmm1, %xmm2
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	cvtps2pd	%xmm4, %xmm3
	mulps	%xmm6, %xmm7
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm4
	mulps	%xmm6, %xmm5
	cvtps2pd	%xmm5, %xmm6
	movhlps	%xmm5, %xmm5
	cvtps2pd	%xmm5, %xmm5
	cvtps2pd	%xmm7, %xmm8
	movdqu	%xmm0, (%r14,%r13)
	movhlps	%xmm7, %xmm7
	cvtps2pd	%xmm7, %xmm0
	movapd	.LCPI0_0(%rip), %xmm7
	minpd	%xmm7, %xmm8
	minpd	%xmm7, %xmm0
	minpd	%xmm7, %xmm6
	minpd	%xmm7, %xmm5
	minpd	%xmm7, %xmm3
	minpd	%xmm7, %xmm4
	minpd	%xmm7, %xmm2
	minpd	%xmm7, %xmm1
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm8, %xmm7
	andpd	%xmm8, %xmm7
	movapd	%xmm7, 304(%rsp)
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm0, %xmm7
	andpd	%xmm0, %xmm7
	movapd	%xmm7, 256(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm6, %xmm0
	andpd	%xmm6, %xmm0
	movapd	%xmm0, 64(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm5, %xmm0
	andpd	%xmm5, %xmm0
	movapd	%xmm0, 80(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm3, %xmm0
	andpd	%xmm3, %xmm0
	movapd	%xmm0, 96(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm4, %xmm0
	andpd	%xmm4, %xmm0
	movapd	%xmm0, 112(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm2, %xmm0
	andpd	%xmm2, %xmm0
	movapd	%xmm0, 16(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	andpd	%xmm1, %xmm0
	movapd	%xmm0, 32(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 128(%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movdqa	128(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 128(%rsp)
	movaps	16(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 32(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 32(%rsp)
	movaps	112(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 16(%rsp)
	pshufd	$238, 112(%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 16(%rsp)
	movaps	96(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 112(%rsp)
	pshufd	$238, 96(%rsp), %xmm0
	callq	floor@PLT
	movdqa	112(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 112(%rsp)
	movaps	80(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 96(%rsp)
	pshufd	$238, 80(%rsp), %xmm0
	callq	floor@PLT
	movdqa	96(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 96(%rsp)
	movaps	64(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 80(%rsp)
	pshufd	$238, 64(%rsp), %xmm0
	callq	floor@PLT
	movdqa	80(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 80(%rsp)
	movaps	256(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 64(%rsp)
	pshufd	$238, 256(%rsp), %xmm0
	callq	floor@PLT
	movdqa	64(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 64(%rsp)
	movaps	304(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 256(%rsp)
	pshufd	$238, 304(%rsp), %xmm0
	callq	floor@PLT
	movdqa	256(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	64(%rsp), %xmm1
	cvttpd2dq	80(%rsp), %xmm2
	cvttpd2dq	96(%rsp), %xmm3
	unpcklpd	%xmm1, %xmm0
	unpcklpd	%xmm3, %xmm2
	cvttpd2dq	112(%rsp), %xmm1
	cvttpd2dq	16(%rsp), %xmm3
	cvttpd2dq	32(%rsp), %xmm4
	unpcklpd	%xmm3, %xmm1
	cvttpd2dq	128(%rsp), %xmm3
	unpcklpd	%xmm3, %xmm4
	movapd	.LCPI0_2(%rip), %xmm3
	andpd	%xmm3, %xmm4
	andpd	%xmm3, %xmm1
	packuswb	%xmm4, %xmm1
	andpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm0
	packuswb	%xmm2, %xmm0
	packuswb	%xmm1, %xmm0
	movapd	.LCPI0_3(%rip), %xmm8
	movapd	%xmm8, %xmm1
	subpd	208(%rsp), %xmm1
	movapd	%xmm8, %xmm2
	subpd	144(%rsp), %xmm2
	movapd	%xmm8, %xmm3
	subpd	(%rsp), %xmm3
	movapd	%xmm8, %xmm4
	subpd	192(%rsp), %xmm4
	movapd	%xmm8, %xmm5
	subpd	48(%rsp), %xmm5
	movapd	%xmm8, %xmm6
	subpd	160(%rsp), %xmm6
	movapd	%xmm8, %xmm7
	subpd	224(%rsp), %xmm7
	cvtpd2ps	%xmm7, %xmm7
	subpd	176(%rsp), %xmm8
	cvtpd2ps	%xmm8, %xmm8
	unpcklpd	%xmm8, %xmm7
	cvtpd2ps	%xmm6, %xmm6
	cvtpd2ps	%xmm5, %xmm5
	cvtpd2ps	%xmm4, %xmm8
	cvtpd2ps	%xmm3, %xmm3
	unpcklpd	%xmm5, %xmm6
	unpcklpd	%xmm3, %xmm8
	cvtpd2ps	%xmm2, %xmm9
	cvtpd2ps	%xmm1, %xmm1
	unpcklpd	%xmm1, %xmm9
	movaps	.LCPI0_1(%rip), %xmm5
	mulps	%xmm5, %xmm6
	mulps	%xmm5, %xmm7
	cvtps2pd	%xmm7, %xmm2
	movhlps	%xmm7, %xmm7
	cvtps2pd	%xmm7, %xmm1
	cvtps2pd	%xmm6, %xmm3
	mulps	%xmm5, %xmm9
	movhlps	%xmm6, %xmm6
	cvtps2pd	%xmm6, %xmm4
	mulps	%xmm5, %xmm8
	cvtps2pd	%xmm8, %xmm6
	movhlps	%xmm8, %xmm8
	cvtps2pd	%xmm8, %xmm5
	cvtps2pd	%xmm9, %xmm7
	movdqu	%xmm0, (%rbx,%r13)
	movhlps	%xmm9, %xmm9
	cvtps2pd	%xmm9, %xmm0
	movapd	.LCPI0_0(%rip), %xmm8
	minpd	%xmm8, %xmm7
	minpd	%xmm8, %xmm0
	minpd	%xmm8, %xmm6
	minpd	%xmm8, %xmm5
	minpd	%xmm8, %xmm3
	minpd	%xmm8, %xmm4
	minpd	%xmm8, %xmm2
	minpd	%xmm8, %xmm1
	xorpd	%xmm8, %xmm8
	cmpltpd	%xmm7, %xmm8
	andpd	%xmm7, %xmm8
	movapd	%xmm8, 224(%rsp)
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm0, %xmm7
	andpd	%xmm0, %xmm7
	movapd	%xmm7, 128(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm6, %xmm0
	andpd	%xmm6, %xmm0
	movapd	%xmm0, 176(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm5, %xmm0
	andpd	%xmm5, %xmm0
	movapd	%xmm0, 208(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm3, %xmm0
	andpd	%xmm3, %xmm0
	movapd	%xmm0, 144(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm4, %xmm0
	andpd	%xmm4, %xmm0
	movapd	%xmm0, 192(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm2, %xmm0
	andpd	%xmm2, %xmm0
	movapd	%xmm0, (%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	andpd	%xmm1, %xmm0
	movapd	%xmm0, 160(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 48(%rsp)
	pshufd	$238, 160(%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 48(%rsp)
	movaps	(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 160(%rsp)
	pshufd	$238, (%rsp), %xmm0
	callq	floor@PLT
	movdqa	160(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 160(%rsp)
	movaps	192(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 192(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	144(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 192(%rsp)
	pshufd	$238, 144(%rsp), %xmm0
	callq	floor@PLT
	movdqa	192(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 192(%rsp)
	movaps	208(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 144(%rsp)
	pshufd	$238, 208(%rsp), %xmm0
	callq	floor@PLT
	movdqa	144(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 144(%rsp)
	movaps	176(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 208(%rsp)
	pshufd	$238, 176(%rsp), %xmm0
	callq	floor@PLT
	movdqa	208(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 208(%rsp)
	movaps	128(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 176(%rsp)
	pshufd	$238, 128(%rsp), %xmm0
	callq	floor@PLT
	movdqa	176(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 176(%rsp)
	movaps	224(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 128(%rsp)
	pshufd	$238, 224(%rsp), %xmm0
	callq	floor@PLT
	movdqa	128(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	176(%rsp), %xmm1
	cvttpd2dq	208(%rsp), %xmm2
	unpcklpd	%xmm1, %xmm0
	cvttpd2dq	144(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm2
	cvttpd2dq	192(%rsp), %xmm1
	cvttpd2dq	(%rsp), %xmm3
	cvttpd2dq	160(%rsp), %xmm4
	cvttpd2dq	48(%rsp), %xmm5
	unpcklpd	%xmm3, %xmm1
	unpcklpd	%xmm5, %xmm4
	movapd	.LCPI0_2(%rip), %xmm3
	andpd	%xmm3, %xmm4
	andpd	%xmm3, %xmm1
	packuswb	%xmm4, %xmm1
	andpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm0
	packuswb	%xmm2, %xmm0
	packuswb	%xmm1, %xmm0
	movq	720(%rsp), %rax
	movdqu	%xmm0, (%rax,%r13)
	addq	$16, %r13
	cmpq	%r13, %r15
	jne	.LBB0_6
	movq	280(%rsp), %rsi
	cmpq	%r15, %rsi
	movaps	400(%rsp), %xmm8
	movaps	384(%rsp), %xmm5
	movaps	368(%rsp), %xmm4
	movaps	352(%rsp), %xmm6
	movdqa	336(%rsp), %xmm7
	movabsq	$281474976710640, %rax
	je	.LBB0_13
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%r15, %r13
	addq	$12, %rax
	movq	%rax, %r15
	andq	%rsi, %r15
	movlhps	%xmm4, %xmm4
	movaps	%xmm4, 128(%rsp)
	movlhps	%xmm5, %xmm5
	movaps	%xmm5, 32(%rsp)
	.p2align	4
.LBB0_10:
	movd	(%r12,%r13), %xmm0
	xorps	%xmm4, %xmm4
	punpcklbw	%xmm4, %xmm0
	punpcklwd	%xmm4, %xmm0
	cvtdq2pd	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm2
	movapd	.LCPI0_0(%rip), %xmm5
	divpd	%xmm5, %xmm1
	cvtpd2ps	%xmm1, %xmm0
	divpd	%xmm5, %xmm2
	cvtpd2ps	%xmm2, %xmm1
	movd	(%r14,%r13), %xmm2
	punpcklbw	%xmm4, %xmm2
	punpcklwd	%xmm4, %xmm2
	cvtdq2pd	%xmm2, %xmm3
	unpcklpd	%xmm1, %xmm0
	pshufd	$238, %xmm2, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	divpd	%xmm5, %xmm1
	divpd	%xmm5, %xmm3
	cvtpd2ps	%xmm3, %xmm8
	cvtpd2ps	%xmm1, %xmm1
	movd	(%rbx,%r13), %xmm2
	punpcklbw	%xmm4, %xmm2
	punpcklwd	%xmm4, %xmm2
	cvtdq2pd	%xmm2, %xmm3
	pshufd	$238, %xmm2, %xmm2
	cvtdq2pd	%xmm2, %xmm2
	divpd	%xmm5, %xmm2
	divpd	%xmm5, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm2, %xmm2
	unpcklpd	%xmm1, %xmm8
	movapd	%xmm8, 176(%rsp)
	unpcklpd	%xmm2, %xmm3
	movapd	%xmm3, 208(%rsp)
	movaps	432(%rsp), %xmm1
	mulps	%xmm3, %xmm1
	movaps	%xmm6, %xmm2
	mulps	%xmm8, %xmm2
	addps	%xmm1, %xmm2
	movapd	%xmm0, %xmm1
	subps	%xmm2, %xmm1
	cvtps2pd	%xmm1, %xmm2
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	cmpltpd	%xmm1, %xmm4
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm2, %xmm3
	andpd	%xmm2, %xmm3
	andpd	%xmm1, %xmm4
	movapd	%xmm4, %xmm1
	movapd	%xmm4, 160(%rsp)
	mulpd	%xmm7, %xmm1
	movapd	%xmm3, %xmm2
	movapd	%xmm3, 48(%rsp)
	mulpd	%xmm7, %xmm2
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm1, %xmm1
	unpcklpd	%xmm1, %xmm2
	addps	%xmm0, %xmm2
	movapd	%xmm4, %xmm0
	movapd	%xmm3, %xmm1
	movapd	128(%rsp), %xmm3
	mulpd	%xmm3, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	mulpd	%xmm3, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm1
	movapd	%xmm1, 192(%rsp)
	addps	%xmm1, %xmm2
	movaps	.LCPI0_1(%rip), %xmm0
	mulps	%xmm0, %xmm2
	cvtps2pd	%xmm2, %xmm3
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm1
	minpd	%xmm5, %xmm3
	minpd	%xmm5, %xmm1
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	xorps	%xmm2, %xmm2
	cmpltpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm2
	movapd	%xmm2, 144(%rsp)
	andpd	%xmm1, %xmm0
	movapd	%xmm0, 224(%rsp)
	callq	floor@PLT
	movapd	%xmm0, (%rsp)
	pshufd	$238, 224(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	144(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 224(%rsp)
	pshufd	$238, 144(%rsp), %xmm0
	callq	floor@PLT
	movdqa	224(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	movapd	.LCPI0_2(%rip), %xmm1
	andpd	%xmm1, %xmm0
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	movapd	160(%rsp), %xmm1
	movapd	416(%rsp), %xmm3
	mulpd	%xmm3, %xmm1
	movapd	48(%rsp), %xmm2
	mulpd	%xmm3, %xmm2
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm1, %xmm1
	unpcklpd	%xmm1, %xmm2
	addps	176(%rsp), %xmm2
	addps	192(%rsp), %xmm2
	mulps	.LCPI0_1(%rip), %xmm2
	cvtps2pd	%xmm2, %xmm1
	movd	%xmm0, (%r12,%r13)
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm3
	movapd	.LCPI0_0(%rip), %xmm2
	minpd	%xmm2, %xmm1
	minpd	%xmm2, %xmm3
	pxor	%xmm0, %xmm0
	cmpltpd	%xmm3, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, 144(%rsp)
	andpd	%xmm3, %xmm0
	movapd	%xmm0, 176(%rsp)
	callq	floor@PLT
	movapd	%xmm0, (%rsp)
	pshufd	$238, 176(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	144(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 176(%rsp)
	pshufd	$238, 144(%rsp), %xmm0
	callq	floor@PLT
	movdqa	176(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	andpd	.LCPI0_2(%rip), %xmm0
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	movapd	160(%rsp), %xmm1
	movapd	32(%rsp), %xmm3
	mulpd	%xmm3, %xmm1
	movapd	48(%rsp), %xmm2
	mulpd	%xmm3, %xmm2
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm1, %xmm1
	unpcklpd	%xmm1, %xmm2
	addps	208(%rsp), %xmm2
	addps	192(%rsp), %xmm2
	mulps	.LCPI0_1(%rip), %xmm2
	cvtps2pd	%xmm2, %xmm1
	movd	%xmm0, (%r14,%r13)
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm3
	movapd	.LCPI0_0(%rip), %xmm2
	minpd	%xmm2, %xmm1
	minpd	%xmm2, %xmm3
	pxor	%xmm0, %xmm0
	cmpltpd	%xmm3, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, 192(%rsp)
	andpd	%xmm3, %xmm0
	movapd	%xmm0, 144(%rsp)
	callq	floor@PLT
	movapd	%xmm0, (%rsp)
	pshufd	$238, 144(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	192(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 144(%rsp)
	pshufd	$238, 192(%rsp), %xmm0
	callq	floor@PLT
	movdqa	144(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	andpd	.LCPI0_2(%rip), %xmm0
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	movapd	.LCPI0_3(%rip), %xmm2
	movapd	%xmm2, %xmm1
	subpd	160(%rsp), %xmm1
	subpd	48(%rsp), %xmm2
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm1, %xmm1
	unpcklpd	%xmm1, %xmm2
	mulps	.LCPI0_1(%rip), %xmm2
	cvtps2pd	%xmm2, %xmm1
	movd	%xmm0, (%rbx,%r13)
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm3
	movapd	.LCPI0_0(%rip), %xmm2
	minpd	%xmm2, %xmm1
	minpd	%xmm2, %xmm3
	pxor	%xmm0, %xmm0
	cmpltpd	%xmm3, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, 160(%rsp)
	andpd	%xmm3, %xmm0
	movapd	%xmm0, (%rsp)
	callq	floor@PLT
	movapd	%xmm0, 48(%rsp)
	pshufd	$238, (%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 48(%rsp)
	movaps	160(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 160(%rsp), %xmm0
	callq	floor@PLT
	movapd	336(%rsp), %xmm7
	movaps	352(%rsp), %xmm6
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	48(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	andpd	.LCPI0_2(%rip), %xmm0
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	movq	720(%rsp), %rax
	movd	%xmm0, (%rax,%r13)
	addq	$4, %r13
	cmpq	%r13, %r15
	jne	.LBB0_10
	cmpq	%r15, 280(%rsp)
	movdqa	400(%rsp), %xmm8
	movaps	384(%rsp), %xmm5
	movaps	368(%rsp), %xmm4
	je	.LBB0_13
	.p2align	4
.LBB0_12:
	movzbl	(%r12,%r15), %eax
	xorps	%xmm0, %xmm0
	cvtsi2sd	%eax, %xmm0
	divsd	.LCPI0_4(%rip), %xmm0
	xorps	%xmm1, %xmm1
	cvtsd2ss	%xmm0, %xmm1
	movzbl	(%r14,%r15), %eax
	movzbl	(%rbx,%r15), %ecx
	movd	%eax, %xmm0
	pinsrw	$2, %ecx, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movapd	.LCPI0_0(%rip), %xmm6
	divpd	%xmm6, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	movaps	624(%rsp), %xmm3
	mulps	%xmm0, %xmm3
	movaps	%xmm3, %xmm2
	shufps	$85, %xmm3, %xmm2
	addss	%xmm3, %xmm2
	movaps	%xmm0, %xmm3
	unpcklps	%xmm1, %xmm0
	subss	%xmm2, %xmm1
	cvtss2sd	%xmm1, %xmm1
	xorps	%xmm2, %xmm2
	maxsd	%xmm2, %xmm1
	movapd	%xmm1, %xmm2
	mulsd	%xmm4, %xmm2
	cvtsd2ss	%xmm2, %xmm2
	movapd	%xmm1, %xmm4
	mulsd	%xmm5, %xmm4
	cvtsd2ss	%xmm4, %xmm4
	shufps	$85, %xmm3, %xmm3
	addss	%xmm4, %xmm3
	addss	%xmm2, %xmm3
	movsd	.LCPI0_5(%rip), %xmm4
	subsd	%xmm1, %xmm4
	cvtsd2ss	%xmm4, %xmm4
	unpcklps	%xmm3, %xmm4
	unpcklpd	%xmm1, %xmm1
	mulpd	%xmm8, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	addps	%xmm1, %xmm0
	unpcklps	%xmm2, %xmm2
	addps	%xmm0, %xmm2
	movlhps	%xmm2, %xmm4
	mulps	.LCPI0_1(%rip), %xmm4
	cvtps2pd	%xmm4, %xmm1
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm2
	minpd	%xmm6, %xmm2
	movapd	%xmm2, 160(%rsp)
	minpd	%xmm6, %xmm1
	movapd	%xmm1, 48(%rsp)
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm2, %xmm1
	shufps	$136, %xmm1, %xmm0
	movmskps	%xmm0, %r13d
	movapd	%xmm2, %xmm0
	unpckhpd	%xmm2, %xmm0
	callq	floor@PLT
	cvttsd2si	%xmm0, %eax
	testb	$8, %r13b
	cmovel	%ebp, %eax
	movb	%al, (%r12,%r15)
	movapd	160(%rsp), %xmm0
	callq	floor@PLT
	cvttsd2si	%xmm0, %eax
	testb	$4, %r13b
	cmovel	%ebp, %eax
	movb	%al, (%r14,%r15)
	movapd	48(%rsp), %xmm0
	unpckhpd	%xmm0, %xmm0
	callq	floor@PLT
	cvttsd2si	%xmm0, %eax
	testb	$2, %r13b
	cmovel	%ebp, %eax
	movb	%al, (%rbx,%r15)
	movapd	48(%rsp), %xmm0
	callq	floor@PLT
	movapd	400(%rsp), %xmm8
	movaps	368(%rsp), %xmm4
	movaps	384(%rsp), %xmm5
	cvttsd2si	%xmm0, %eax
	testb	$1, %r13b
	cmovel	%ebp, %eax
	movq	720(%rsp), %rcx
	movb	%al, (%rcx,%r15)
	incq	%r15
	cmpq	%r15, 280(%rsp)
	jne	.LBB0_12
.LBB0_13:
	addq	$648, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_14:
	retq
.Lfunc_end0:
	.size	ouro_dsrow_any, .Lfunc_end0-ouro_dsrow_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
