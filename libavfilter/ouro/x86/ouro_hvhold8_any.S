/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	0x3f800000
	.long	0x3f800000
	.long	0x3f800000
	.long	0x3f800000
.LCPI0_1:
	.zero	16,128
.LCPI0_2:
	.long	0x43000000
	.long	0x43000000
	.long	0x43000000
	.long	0x43000000
.LCPI0_3:
	.quad	0x406fe00000000000
	.quad	0x406fe00000000000
.LCPI0_4:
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
.LCPI0_5:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_6:
	.long	0x3f800000
.LCPI0_7:
	.long	0x43000000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_8:
	.quad	0x406fe00000000000
	.text
	.globl	ouro_hvhold8_any
	.p2align	4
	.type	ouro_hvhold8_any,@function
ouro_hvhold8_any:
	testq	%rsi, %rsi
	je	.LBB0_14
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$184, %rsp
	movq	%rdx, %rbx
	movq	%rsi, %r14
	movq	%rdi, %r15
	movss	(%r8), %xmm2
	cmpq	$4, %rsi
	movaps	%xmm2, 128(%rsp)
	jae	.LBB0_3
	xorl	%r12d, %r12d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %r13
	cmpq	$16, %r14
	jae	.LBB0_5
	xorl	%r12d, %r12d
	jmp	.LBB0_9
.LBB0_5:
	movq	%r14, %r12
	andq	%r13, %r12
	shufps	$0, %xmm2, %xmm2
	movaps	%xmm2, 160(%rsp)
	xorl	%ebp, %ebp
	.p2align	4
.LBB0_6:
	movdqu	(%rbx,%rbp), %xmm1
	movdqa	%xmm1, %xmm2
	pxor	%xmm7, %xmm7
	punpcklbw	%xmm7, %xmm2
	movdqa	%xmm2, %xmm3
	punpcklwd	%xmm7, %xmm3
	cvtdq2pd	%xmm3, %xmm0
	pshufd	$238, %xmm3, %xmm3
	cvtdq2pd	%xmm3, %xmm4
	punpckhwd	%xmm7, %xmm2
	cvtdq2pd	%xmm2, %xmm5
	pshufd	$238, %xmm2, %xmm2
	cvtdq2pd	%xmm2, %xmm3
	punpckhbw	%xmm7, %xmm1
	movdqa	%xmm1, %xmm2
	punpcklwd	%xmm7, %xmm2
	cvtdq2pd	%xmm2, %xmm6
	pshufd	$238, %xmm2, %xmm2
	cvtdq2pd	%xmm2, %xmm2
	punpckhwd	%xmm7, %xmm1
	cvtdq2pd	%xmm1, %xmm7
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	xorpd	%xmm8, %xmm8
	subpd	%xmm1, %xmm8
	xorpd	%xmm9, %xmm9
	subpd	%xmm7, %xmm9
	xorpd	%xmm7, %xmm7
	subpd	%xmm2, %xmm7
	xorpd	%xmm10, %xmm10
	subpd	%xmm6, %xmm10
	xorpd	%xmm6, %xmm6
	xorpd	%xmm1, %xmm1
	subpd	%xmm5, %xmm1
	xorpd	%xmm2, %xmm2
	subpd	%xmm4, %xmm2
	xorpd	%xmm4, %xmm4
	subpd	%xmm0, %xmm4
	cvtpd2ps	%xmm4, %xmm0
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm1, %xmm1
	subpd	%xmm3, %xmm6
	cvtpd2ps	%xmm6, %xmm3
	unpcklpd	%xmm3, %xmm1
	cvtpd2ps	%xmm10, %xmm3
	cvtpd2ps	%xmm7, %xmm4
	cvtpd2ps	%xmm9, %xmm5
	cvtpd2ps	%xmm8, %xmm6
	unpcklpd	%xmm4, %xmm3
	unpcklpd	%xmm6, %xmm5
	movaps	160(%rsp), %xmm12
	mulps	%xmm12, %xmm5
	mulps	%xmm12, %xmm3
	mulps	%xmm12, %xmm1
	movaps	.LCPI0_0(%rip), %xmm13
	addps	%xmm13, %xmm5
	cvtps2pd	%xmm5, %xmm6
	addps	%xmm13, %xmm1
	movhlps	%xmm5, %xmm5
	cvtps2pd	%xmm5, %xmm7
	addps	%xmm13, %xmm3
	cvtps2pd	%xmm3, %xmm5
	movhlps	%xmm3, %xmm3
	cvtps2pd	%xmm3, %xmm4
	cvtps2pd	%xmm1, %xmm3
	unpcklpd	%xmm2, %xmm0
	movdqu	(%r15,%rbp), %xmm8
	pxor	.LCPI0_1(%rip), %xmm8
	punpckhbw	%xmm8, %xmm9
	punpckhwd	%xmm9, %xmm10
	psrad	$24, %xmm10
	cvtdq2pd	%xmm10, %xmm2
	mulpd	%xmm6, %xmm2
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm11
	mulps	%xmm12, %xmm0
	pshufd	$238, %xmm10, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	addps	%xmm13, %xmm0
	mulpd	%xmm7, %xmm1
	punpcklwd	%xmm9, %xmm7
	psrad	$24, %xmm7
	cvtdq2pd	%xmm7, %xmm6
	mulpd	%xmm5, %xmm6
	pshufd	$238, %xmm7, %xmm5
	cvtdq2pd	%xmm5, %xmm5
	mulpd	%xmm4, %xmm5
	punpcklbw	%xmm8, %xmm4
	punpckhwd	%xmm4, %xmm7
	psrad	$24, %xmm7
	cvtdq2pd	%xmm7, %xmm8
	mulpd	%xmm3, %xmm8
	cvtps2pd	%xmm0, %xmm3
	pshufd	$238, %xmm7, %xmm7
	cvtdq2pd	%xmm7, %xmm7
	mulpd	%xmm11, %xmm7
	punpcklwd	%xmm4, %xmm4
	psrad	$24, %xmm4
	cvtdq2pd	%xmm4, %xmm9
	mulpd	%xmm3, %xmm9
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm0
	pshufd	$238, %xmm4, %xmm3
	cvtdq2pd	%xmm3, %xmm3
	cvtpd2ps	%xmm2, %xmm2
	mulpd	%xmm0, %xmm3
	cvtpd2ps	%xmm1, %xmm0
	unpcklpd	%xmm0, %xmm2
	cvtpd2ps	%xmm6, %xmm4
	cvtpd2ps	%xmm5, %xmm0
	cvtpd2ps	%xmm8, %xmm6
	cvtpd2ps	%xmm7, %xmm1
	unpcklpd	%xmm0, %xmm4
	unpcklpd	%xmm1, %xmm6
	cvtpd2ps	%xmm9, %xmm8
	cvtpd2ps	%xmm3, %xmm0
	unpcklpd	%xmm0, %xmm8
	movaps	.LCPI0_2(%rip), %xmm5
	addps	%xmm5, %xmm4
	addps	%xmm5, %xmm2
	cvtps2pd	%xmm2, %xmm1
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm9
	cvtps2pd	%xmm4, %xmm2
	addps	%xmm5, %xmm8
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm3
	addps	%xmm5, %xmm6
	cvtps2pd	%xmm6, %xmm5
	movhlps	%xmm6, %xmm6
	cvtps2pd	%xmm6, %xmm4
	cvtps2pd	%xmm8, %xmm7
	movhlps	%xmm8, %xmm8
	cvtps2pd	%xmm8, %xmm6
	movapd	.LCPI0_3(%rip), %xmm8
	minpd	%xmm8, %xmm7
	minpd	%xmm8, %xmm6
	minpd	%xmm8, %xmm5
	minpd	%xmm8, %xmm4
	minpd	%xmm8, %xmm2
	minpd	%xmm8, %xmm3
	minpd	%xmm8, %xmm1
	minpd	%xmm8, %xmm9
	xorpd	%xmm8, %xmm8
	cmpltpd	%xmm7, %xmm8
	andpd	%xmm7, %xmm8
	movapd	%xmm8, 144(%rsp)
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm6, %xmm7
	andpd	%xmm6, %xmm7
	movapd	%xmm7, 112(%rsp)
	xorpd	%xmm6, %xmm6
	cmpltpd	%xmm5, %xmm6
	andpd	%xmm5, %xmm6
	movapd	%xmm6, 64(%rsp)
	xorpd	%xmm5, %xmm5
	cmpltpd	%xmm4, %xmm5
	andpd	%xmm4, %xmm5
	movapd	%xmm5, 80(%rsp)
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm2, %xmm4
	andpd	%xmm2, %xmm4
	movapd	%xmm4, 96(%rsp)
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm2
	movapd	%xmm2, 16(%rsp)
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, (%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm9, %xmm0
	andpd	%xmm9, %xmm0
	movapd	%xmm0, 32(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 48(%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 48(%rsp)
	movaps	(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 32(%rsp)
	pshufd	$238, (%rsp), %xmm0
	callq	floor@PLT
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 32(%rsp)
	movaps	16(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	96(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 16(%rsp)
	pshufd	$238, 96(%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 16(%rsp)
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
	movaps	112(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 64(%rsp)
	pshufd	$238, 112(%rsp), %xmm0
	callq	floor@PLT
	movdqa	64(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 64(%rsp)
	movaps	144(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 112(%rsp)
	pshufd	$238, 144(%rsp), %xmm0
	callq	floor@PLT
	movdqa	112(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	64(%rsp), %xmm1
	cvttpd2dq	80(%rsp), %xmm2
	unpcklpd	%xmm1, %xmm0
	cvttpd2dq	96(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm2
	cvttpd2dq	16(%rsp), %xmm1
	cvttpd2dq	(%rsp), %xmm3
	cvttpd2dq	32(%rsp), %xmm4
	cvttpd2dq	48(%rsp), %xmm5
	unpcklpd	%xmm3, %xmm1
	unpcklpd	%xmm5, %xmm4
	movapd	.LCPI0_4(%rip), %xmm3
	andpd	%xmm3, %xmm4
	andpd	%xmm3, %xmm1
	packuswb	%xmm4, %xmm1
	andpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm0
	packuswb	%xmm2, %xmm0
	packuswb	%xmm1, %xmm0
	movdqu	%xmm0, (%r15,%rbp)
	addq	$16, %rbp
	cmpq	%rbp, %r12
	jne	.LBB0_6
	cmpq	%r12, %r14
	movaps	128(%rsp), %xmm2
	je	.LBB0_13
	testb	$12, %r14b
	je	.LBB0_12
.LBB0_9:
	movq	%r12, %rbp
	addq	$12, %r13
	movq	%r13, %r12
	andq	%r14, %r12
	shufps	$0, %xmm2, %xmm2
	movaps	%xmm2, 16(%rsp)
	.p2align	4
.LBB0_10:
	movd	(%rbx,%rbp), %xmm0
	pxor	%xmm1, %xmm1
	punpcklbw	%xmm1, %xmm0
	punpcklwd	%xmm1, %xmm0
	cvtdq2pd	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	xorps	%xmm2, %xmm2
	xorpd	%xmm3, %xmm3
	subpd	%xmm1, %xmm3
	cvtpd2ps	%xmm3, %xmm1
	subpd	%xmm0, %xmm2
	cvtpd2ps	%xmm2, %xmm0
	unpcklpd	%xmm0, %xmm1
	mulps	16(%rsp), %xmm1
	addps	.LCPI0_0(%rip), %xmm1
	cvtps2pd	%xmm1, %xmm0
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	movd	(%r15,%rbp), %xmm2
	pxor	.LCPI0_5(%rip), %xmm2
	punpcklbw	%xmm2, %xmm2
	punpcklwd	%xmm2, %xmm2
	psrad	$24, %xmm2
	cvtdq2pd	%xmm2, %xmm3
	mulpd	%xmm0, %xmm3
	pshufd	$238, %xmm2, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	mulpd	%xmm1, %xmm0
	cvtpd2ps	%xmm3, %xmm1
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm1
	addps	.LCPI0_2(%rip), %xmm1
	cvtps2pd	%xmm1, %xmm3
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	movapd	.LCPI0_3(%rip), %xmm2
	minpd	%xmm2, %xmm3
	minpd	%xmm2, %xmm1
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm2
	movapd	%xmm2, 32(%rsp)
	andpd	%xmm1, %xmm0
	movapd	%xmm0, (%rsp)
	callq	floor@PLT
	movapd	%xmm0, 48(%rsp)
	pshufd	$238, (%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 48(%rsp)
	movaps	32(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	48(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	andpd	.LCPI0_4(%rip), %xmm0
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	movd	%xmm0, (%r15,%rbp)
	addq	$4, %rbp
	cmpq	%rbp, %r12
	jne	.LBB0_10
	cmpq	%r12, %r14
	movaps	128(%rsp), %xmm2
	je	.LBB0_13
	.p2align	4
.LBB0_12:
	movzbl	(%rbx,%r12), %eax
	xorps	%xmm0, %xmm0
	cvtsi2sd	%eax, %xmm0
	pxor	%xmm1, %xmm1
	subsd	%xmm0, %xmm1
	xorps	%xmm0, %xmm0
	cvtsd2ss	%xmm1, %xmm0
	mulss	%xmm2, %xmm0
	addss	.LCPI0_6(%rip), %xmm0
	cvtss2sd	%xmm0, %xmm0
	movzbl	(%r15,%r12), %eax
	addb	$-128, %al
	movsbl	%al, %eax
	xorps	%xmm1, %xmm1
	cvtsi2sd	%eax, %xmm1
	mulsd	%xmm0, %xmm1
	xorps	%xmm0, %xmm0
	cvtsd2ss	%xmm1, %xmm0
	addss	.LCPI0_7(%rip), %xmm0
	cvtss2sd	%xmm0, %xmm0
	minsd	.LCPI0_8(%rip), %xmm0
	xorpd	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	callq	floor@PLT
	movaps	128(%rsp), %xmm2
	cvttsd2si	%xmm0, %eax
	movb	%al, (%r15,%r12)
	incq	%r12
	cmpq	%r12, %r14
	jne	.LBB0_12
.LBB0_13:
	addq	$184, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_14:
	retq
.Lfunc_end0:
	.size	ouro_hvhold8_any, .Lfunc_end0-ouro_hvhold8_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
