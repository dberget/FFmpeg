/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.quad	0x406fe00000000000
	.quad	0x406fe00000000000
.LCPI0_1:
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
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_2:
	.quad	0x406fe00000000000
	.text
	.globl	ouro_xfover8_any
	.p2align	4
	.type	ouro_xfover8_any,@function
ouro_xfover8_any:
	testq	%rsi, %rsi
	je	.LBB0_15
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$328, %rsp
	movq	416(%rsp), %rbp
	movq	384(%rsp), %rbx
	movq	400(%rsp), %rax
	movss	8(%rax), %xmm2
	cvtps2pd	(%rax), %xmm0
	movss	20(%rax), %xmm3
	cvtps2pd	12(%rax), %xmm1
	cmpq	$4, %rsi
	movdqa	%xmm0, 240(%rsp)
	movdqa	%xmm1, 224(%rsp)
	jae	.LBB0_3
	xorl	%r15d, %r15d
	movq	%rdx, %r14
	movdqa	%xmm0, %xmm8
	movdqa	%xmm1, %xmm9
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %rcx
	movdqa	%xmm1, %xmm4
	punpcklqdq	%xmm1, %xmm4
	movdqa	%xmm0, %xmm5
	punpcklqdq	%xmm0, %xmm5
	movdqa	%xmm1, %xmm6
	punpckhqdq	%xmm1, %xmm6
	movdqa	%xmm0, %xmm7
	punpckhqdq	%xmm0, %xmm7
	cmpq	$16, %rsi
	movq	%rsi, 120(%rsp)
	movaps	%xmm2, 144(%rsp)
	movaps	%xmm3, 256(%rsp)
	movdqa	%xmm4, 208(%rsp)
	movdqa	%xmm5, 192(%rsp)
	movdqa	%xmm6, 176(%rsp)
	movdqa	%xmm7, 160(%rsp)
	jae	.LBB0_5
	xorl	%r15d, %r15d
	movq	%rdx, %r14
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r15
	andq	%rcx, %r15
	shufps	$0, %xmm3, %xmm3
	movaps	%xmm3, 304(%rsp)
	shufps	$0, %xmm2, %xmm2
	movaps	%xmm2, 288(%rsp)
	xorl	%ebp, %ebp
	movq	%rbx, %r13
	movq	%r8, %rbx
	movq	%rdx, %r14
	movq	%rdi, %r12
	.p2align	4
.LBB0_6:
	movdqu	(%r12,%rbp), %xmm4
	movdqa	%xmm4, %xmm2
	pxor	%xmm0, %xmm0
	punpcklbw	%xmm0, %xmm2
	movdqa	%xmm2, %xmm1
	punpckhwd	%xmm0, %xmm1
	cvtdq2pd	%xmm1, %xmm5
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm7
	punpcklwd	%xmm0, %xmm2
	cvtdq2pd	%xmm2, %xmm1
	movaps	%xmm1, (%rsp)
	pshufd	$238, %xmm2, %xmm2
	cvtdq2pd	%xmm2, %xmm1
	movaps	%xmm1, 32(%rsp)
	punpckhbw	%xmm0, %xmm4
	movdqa	%xmm4, %xmm3
	punpcklwd	%xmm0, %xmm3
	cvtdq2pd	%xmm3, %xmm2
	pshufd	$238, %xmm3, %xmm3
	cvtdq2pd	%xmm3, %xmm6
	punpckhwd	%xmm0, %xmm4
	cvtdq2pd	%xmm4, %xmm3
	pshufd	$238, %xmm4, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	movdqu	(%rbx,%rbp), %xmm9
	movdqa	%xmm9, %xmm12
	punpcklbw	%xmm0, %xmm12
	movdqa	%xmm12, %xmm10
	punpckhwd	%xmm0, %xmm10
	cvtdq2pd	%xmm10, %xmm8
	pshufd	$238, %xmm10, %xmm10
	cvtdq2pd	%xmm10, %xmm11
	punpcklwd	%xmm0, %xmm12
	cvtdq2pd	%xmm12, %xmm10
	pshufd	$238, %xmm12, %xmm12
	cvtdq2pd	%xmm12, %xmm12
	punpckhbw	%xmm0, %xmm9
	movdqa	%xmm9, %xmm14
	punpcklwd	%xmm0, %xmm14
	cvtdq2pd	%xmm14, %xmm13
	pshufd	$238, %xmm14, %xmm14
	cvtdq2pd	%xmm14, %xmm14
	punpckhwd	%xmm0, %xmm9
	movapd	208(%rsp), %xmm0
	mulpd	%xmm0, %xmm11
	mulpd	%xmm0, %xmm8
	cvtpd2ps	%xmm8, %xmm8
	cvtpd2ps	%xmm11, %xmm11
	unpcklpd	%xmm11, %xmm8
	cvtdq2pd	%xmm9, %xmm15
	pshufd	$238, %xmm9, %xmm9
	cvtdq2pd	%xmm9, %xmm1
	mulpd	%xmm0, %xmm1
	mulpd	%xmm0, %xmm15
	mulpd	%xmm0, %xmm14
	mulpd	%xmm0, %xmm13
	mulpd	%xmm0, %xmm12
	mulpd	%xmm0, %xmm10
	cvtpd2ps	%xmm10, %xmm11
	cvtpd2ps	%xmm12, %xmm9
	cvtpd2ps	%xmm13, %xmm10
	cvtpd2ps	%xmm14, %xmm12
	unpcklpd	%xmm9, %xmm11
	unpcklpd	%xmm12, %xmm10
	cvtpd2ps	%xmm15, %xmm9
	cvtpd2ps	%xmm1, %xmm0
	unpcklpd	%xmm0, %xmm9
	movapd	192(%rsp), %xmm12
	mulpd	%xmm12, %xmm4
	mulpd	%xmm12, %xmm3
	mulpd	%xmm12, %xmm6
	mulpd	%xmm12, %xmm2
	movapd	32(%rsp), %xmm13
	mulpd	%xmm12, %xmm13
	movapd	(%rsp), %xmm1
	mulpd	%xmm12, %xmm1
	mulpd	%xmm12, %xmm5
	cvtpd2ps	%xmm5, %xmm0
	mulpd	%xmm12, %xmm7
	cvtpd2ps	%xmm7, %xmm5
	unpcklpd	%xmm5, %xmm0
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm13, %xmm5
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm6, %xmm6
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm4, %xmm12
	addps	%xmm8, %xmm0
	movaps	%xmm0, (%rsp)
	movdqu	(%r13,%rbp), %xmm4
	movdqa	%xmm4, %xmm13
	xorps	%xmm0, %xmm0
	punpcklbw	%xmm0, %xmm13
	movdqa	%xmm13, %xmm8
	punpckhwd	%xmm0, %xmm8
	cvtdq2pd	%xmm8, %xmm7
	unpcklpd	%xmm5, %xmm1
	pshufd	$238, %xmm8, %xmm5
	cvtdq2pd	%xmm5, %xmm8
	addps	%xmm11, %xmm1
	punpcklwd	%xmm0, %xmm13
	cvtdq2pd	%xmm13, %xmm5
	unpcklpd	%xmm6, %xmm2
	pshufd	$238, %xmm13, %xmm6
	cvtdq2pd	%xmm6, %xmm6
	addps	%xmm10, %xmm2
	movdqu	(%r14,%rbp), %xmm10
	movdqa	%xmm10, %xmm13
	punpcklbw	%xmm0, %xmm13
	movdqa	%xmm13, %xmm14
	punpckhwd	%xmm0, %xmm14
	cvtdq2pd	%xmm14, %xmm11
	unpcklpd	%xmm12, %xmm3
	pshufd	$238, %xmm14, %xmm12
	cvtdq2pd	%xmm12, %xmm14
	addps	%xmm9, %xmm3
	punpcklwd	%xmm0, %xmm13
	cvtdq2pd	%xmm13, %xmm9
	pshufd	$238, %xmm13, %xmm12
	cvtdq2pd	%xmm12, %xmm13
	punpckhbw	%xmm0, %xmm10
	movdqa	%xmm10, %xmm15
	punpcklwd	%xmm0, %xmm15
	movapd	176(%rsp), %xmm0
	mulpd	%xmm0, %xmm14
	mulpd	%xmm0, %xmm11
	cvtpd2ps	%xmm11, %xmm12
	cvtpd2ps	%xmm14, %xmm11
	unpcklpd	%xmm11, %xmm12
	cvtdq2pd	%xmm15, %xmm14
	pshufd	$238, %xmm15, %xmm11
	cvtdq2pd	%xmm11, %xmm15
	mulpd	%xmm0, %xmm13
	mulpd	%xmm0, %xmm9
	cvtpd2ps	%xmm9, %xmm11
	cvtpd2ps	%xmm13, %xmm9
	unpcklpd	%xmm9, %xmm11
	xorpd	%xmm9, %xmm9
	punpckhwd	%xmm9, %xmm10
	mulpd	%xmm0, %xmm15
	mulpd	%xmm0, %xmm14
	cvtpd2ps	%xmm14, %xmm9
	cvtpd2ps	%xmm15, %xmm13
	unpcklpd	%xmm13, %xmm9
	cvtdq2pd	%xmm10, %xmm13
	pshufd	$238, %xmm10, %xmm10
	cvtdq2pd	%xmm10, %xmm14
	mulpd	%xmm0, %xmm14
	mulpd	%xmm0, %xmm13
	cvtpd2ps	%xmm13, %xmm10
	cvtpd2ps	%xmm14, %xmm13
	unpcklpd	%xmm13, %xmm10
	xorpd	%xmm0, %xmm0
	punpckhbw	%xmm0, %xmm4
	movapd	160(%rsp), %xmm13
	mulpd	%xmm13, %xmm8
	mulpd	%xmm13, %xmm7
	cvtpd2ps	%xmm7, %xmm7
	cvtpd2ps	%xmm8, %xmm8
	unpcklpd	%xmm8, %xmm7
	movdqa	%xmm4, %xmm8
	punpcklwd	%xmm0, %xmm8
	addps	%xmm12, %xmm7
	cvtdq2pd	%xmm8, %xmm12
	mulpd	%xmm13, %xmm6
	mulpd	%xmm13, %xmm5
	cvtpd2ps	%xmm5, %xmm5
	cvtpd2ps	%xmm6, %xmm6
	unpcklpd	%xmm6, %xmm5
	pshufd	$238, %xmm8, %xmm6
	cvtdq2pd	%xmm6, %xmm6
	addps	%xmm11, %xmm5
	punpckhwd	%xmm0, %xmm4
	mulpd	%xmm13, %xmm6
	mulpd	%xmm13, %xmm12
	cvtpd2ps	%xmm12, %xmm8
	cvtpd2ps	%xmm6, %xmm6
	unpcklpd	%xmm6, %xmm8
	cvtdq2pd	%xmm4, %xmm6
	pshufd	$238, %xmm4, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	mulpd	%xmm13, %xmm4
	mulpd	%xmm13, %xmm6
	cvtpd2ps	%xmm6, %xmm6
	cvtpd2ps	%xmm4, %xmm4
	addps	%xmm9, %xmm8
	unpcklpd	%xmm4, %xmm6
	addps	%xmm10, %xmm6
	movaps	304(%rsp), %xmm4
	mulps	%xmm4, %xmm7
	mulps	%xmm4, %xmm5
	mulps	%xmm4, %xmm8
	mulps	%xmm4, %xmm6
	movaps	288(%rsp), %xmm9
	movaps	(%rsp), %xmm0
	mulps	%xmm9, %xmm0
	addps	%xmm7, %xmm0
	mulps	%xmm9, %xmm1
	addps	%xmm5, %xmm1
	mulps	%xmm9, %xmm2
	addps	%xmm8, %xmm2
	cvtps2pd	%xmm0, %xmm4
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm10
	cvtps2pd	%xmm1, %xmm5
	mulps	%xmm9, %xmm3
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	addps	%xmm6, %xmm3
	cvtps2pd	%xmm2, %xmm6
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm2
	cvtps2pd	%xmm3, %xmm7
	movhlps	%xmm3, %xmm3
	cvtps2pd	%xmm3, %xmm3
	movapd	.LCPI0_0(%rip), %xmm8
	minpd	%xmm8, %xmm7
	minpd	%xmm8, %xmm3
	minpd	%xmm8, %xmm6
	minpd	%xmm8, %xmm2
	minpd	%xmm8, %xmm5
	minpd	%xmm8, %xmm1
	minpd	%xmm8, %xmm4
	minpd	%xmm8, %xmm10
	xorpd	%xmm8, %xmm8
	cmpltpd	%xmm7, %xmm8
	andpd	%xmm7, %xmm8
	movapd	%xmm8, 272(%rsp)
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm3, %xmm7
	andpd	%xmm3, %xmm7
	movapd	%xmm7, 128(%rsp)
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm6, %xmm3
	andpd	%xmm6, %xmm3
	movapd	%xmm3, 80(%rsp)
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm2, %xmm3
	andpd	%xmm2, %xmm3
	movapd	%xmm3, 96(%rsp)
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm5, %xmm2
	andpd	%xmm5, %xmm2
	movapd	%xmm2, 48(%rsp)
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, 64(%rsp)
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm4, %xmm1
	andpd	%xmm4, %xmm1
	movapd	%xmm1, 16(%rsp)
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm10, %xmm0
	andpd	%xmm10, %xmm0
	movapd	%xmm0, 32(%rsp)
	callq	floor@PLT
	movapd	%xmm0, (%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	16(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 32(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 32(%rsp)
	movaps	64(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 16(%rsp)
	pshufd	$238, 64(%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 16(%rsp)
	movaps	48(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 64(%rsp)
	pshufd	$238, 48(%rsp), %xmm0
	callq	floor@PLT
	movdqa	64(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 64(%rsp)
	movaps	96(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 48(%rsp)
	pshufd	$238, 96(%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 48(%rsp)
	movaps	80(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 96(%rsp)
	pshufd	$238, 80(%rsp), %xmm0
	callq	floor@PLT
	movdqa	96(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 96(%rsp)
	movaps	128(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 80(%rsp)
	pshufd	$238, 128(%rsp), %xmm0
	callq	floor@PLT
	movdqa	80(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 80(%rsp)
	movaps	272(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 128(%rsp)
	pshufd	$238, 272(%rsp), %xmm0
	callq	floor@PLT
	movdqa	128(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	80(%rsp), %xmm1
	cvttpd2dq	96(%rsp), %xmm2
	unpcklpd	%xmm1, %xmm0
	cvttpd2dq	48(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm2
	cvttpd2dq	64(%rsp), %xmm1
	cvttpd2dq	16(%rsp), %xmm3
	cvttpd2dq	32(%rsp), %xmm4
	cvttpd2dq	(%rsp), %xmm5
	unpcklpd	%xmm3, %xmm1
	unpcklpd	%xmm5, %xmm4
	movapd	.LCPI0_1(%rip), %xmm3
	andpd	%xmm3, %xmm4
	andpd	%xmm3, %xmm1
	packuswb	%xmm4, %xmm1
	andpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm0
	packuswb	%xmm0, %xmm2
	packuswb	%xmm2, %xmm1
	movq	416(%rsp), %rax
	movdqu	%xmm1, (%rax,%rbp)
	addq	$16, %rbp
	cmpq	%rbp, %r15
	jne	.LBB0_6
	movq	120(%rsp), %rsi
	cmpq	%r15, %rsi
	movq	416(%rsp), %rbp
	movaps	144(%rsp), %xmm2
	movdqa	240(%rsp), %xmm8
	movdqa	224(%rsp), %xmm9
	movaps	256(%rsp), %xmm3
	movdqa	208(%rsp), %xmm4
	movdqa	192(%rsp), %xmm5
	movdqa	176(%rsp), %xmm6
	movdqa	160(%rsp), %xmm7
	movabsq	$281474976710640, %rcx
	je	.LBB0_14
	movq	%rbx, %r8
	movq	%r12, %rdi
	movq	%r13, %rbx
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%r15, %rbp
	addq	$12, %rcx
	movq	%rcx, %r15
	andq	%rsi, %r15
	shufps	$0, %xmm3, %xmm3
	movaps	%xmm3, 64(%rsp)
	shufps	$0, %xmm2, %xmm2
	movaps	%xmm2, 48(%rsp)
	.p2align	4
.LBB0_10:
	movd	(%rdi,%rbp), %xmm0
	pxor	%xmm8, %xmm8
	punpcklbw	%xmm8, %xmm0
	punpcklwd	%xmm8, %xmm0
	cvtdq2pd	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm2
	movd	(%r8,%rbp), %xmm0
	punpcklbw	%xmm8, %xmm0
	punpcklwd	%xmm8, %xmm0
	cvtdq2pd	%xmm0, %xmm3
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	mulpd	%xmm4, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	mulpd	%xmm4, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm3
	mulpd	%xmm5, %xmm2
	mulpd	%xmm5, %xmm1
	cvtpd2ps	%xmm1, %xmm0
	cvtpd2ps	%xmm2, %xmm1
	unpcklpd	%xmm1, %xmm0
	movd	(%rbx,%rbp), %xmm1
	punpcklbw	%xmm8, %xmm1
	punpcklwd	%xmm8, %xmm1
	cvtdq2pd	%xmm1, %xmm2
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	movd	(%r14,%rbp), %xmm4
	punpcklbw	%xmm8, %xmm4
	punpcklwd	%xmm8, %xmm4
	cvtdq2pd	%xmm4, %xmm5
	addps	%xmm3, %xmm0
	pshufd	$238, %xmm4, %xmm3
	cvtdq2pd	%xmm3, %xmm3
	mulps	48(%rsp), %xmm0
	mulpd	%xmm6, %xmm5
	cvtpd2ps	%xmm5, %xmm4
	mulpd	%xmm6, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	unpcklpd	%xmm3, %xmm4
	mulpd	%xmm7, %xmm1
	mulpd	%xmm7, %xmm2
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm1, %xmm1
	unpcklpd	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	64(%rsp), %xmm2
	addps	%xmm0, %xmm2
	cvtps2pd	%xmm2, %xmm3
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm1
	movapd	.LCPI0_0(%rip), %xmm2
	minpd	%xmm2, %xmm3
	minpd	%xmm2, %xmm1
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm2
	movapd	%xmm2, 32(%rsp)
	andpd	%xmm1, %xmm0
	movapd	%xmm0, 16(%rsp)
	movq	%rbx, %r13
	movq	%r14, %r12
	movq	%r8, %r14
	movq	%r15, %rbx
	movq	%rdi, %r15
	callq	floor@PLT
	movapd	%xmm0, (%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	32(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 16(%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movq	%r15, %rdi
	movq	%rbx, %r15
	movq	%r14, %r8
	movq	%r12, %r14
	movq	%r13, %rbx
	movapd	160(%rsp), %xmm7
	movapd	176(%rsp), %xmm6
	movapd	192(%rsp), %xmm5
	movapd	208(%rsp), %xmm4
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	andpd	.LCPI0_1(%rip), %xmm0
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	movq	416(%rsp), %rax
	movd	%xmm0, (%rax,%rbp)
	addq	$4, %rbp
	cmpq	%rbp, %r15
	jne	.LBB0_10
	movq	120(%rsp), %rsi
	cmpq	%r15, %rsi
	movq	416(%rsp), %rbp
	movaps	144(%rsp), %xmm2
	movdqa	240(%rsp), %xmm8
	movdqa	224(%rsp), %xmm9
	movaps	256(%rsp), %xmm3
	je	.LBB0_14
.LBB0_12:
	unpcklps	%xmm3, %xmm2
	movaps	%xmm2, 144(%rsp)
	.p2align	4
.LBB0_13:
	movq	%r15, (%rsp)
	movzbl	(%rdi,%r15), %eax
	movzbl	(%r8,%r15), %ecx
	movzbl	(%rbx,%r15), %edx
	shll	$8, %edx
	orl	%eax, %edx
	movd	%edx, %xmm0
	xorps	%xmm3, %xmm3
	punpcklbw	%xmm3, %xmm0
	punpcklwd	%xmm3, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movzbl	(%r14,%r15), %eax
	shll	$8, %eax
	orl	%ecx, %eax
	movd	%eax, %xmm1
	punpcklbw	%xmm3, %xmm1
	punpcklwd	%xmm3, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	mulpd	%xmm9, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	mulpd	%xmm8, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	addps	%xmm1, %xmm0
	mulps	%xmm2, %xmm0
	movaps	%xmm0, %xmm1
	shufps	$85, %xmm0, %xmm1
	addss	%xmm0, %xmm1
	xorps	%xmm0, %xmm0
	cvtss2sd	%xmm1, %xmm0
	minsd	.LCPI0_2(%rip), %xmm0
	xorps	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	movq	%r14, %r12
	movq	%r8, %r14
	movq	%rdi, %r15
	movq	%rsi, %r13
	callq	floor@PLT
	movapd	224(%rsp), %xmm9
	movapd	240(%rsp), %xmm8
	movq	%r13, %rsi
	movq	%r15, %rdi
	movq	(%rsp), %r15
	movq	%r14, %r8
	movq	%r12, %r14
	movaps	144(%rsp), %xmm2
	cvttsd2si	%xmm0, %eax
	movb	%al, (%rbp,%r15)
	incq	%r15
	cmpq	%r15, %r13
	jne	.LBB0_13
.LBB0_14:
	addq	$328, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_15:
	retq
.Lfunc_end0:
	.size	ouro_xfover8_any, .Lfunc_end0-ouro_xfover8_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
