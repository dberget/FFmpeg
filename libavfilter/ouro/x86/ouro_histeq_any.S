/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_1:
	.long	255
	.long	255
	.long	255
	.long	255
.LCPI0_2:
	.long	0x3a83126f
	.long	0x3a83126f
	.long	0x3a83126f
	.long	0x3a83126f
.LCPI0_3:
	.quad	0x406fe00000000000
	.quad	0x406fe00000000000
.LCPI0_6:
	.long	0x3a83126f
	.long	0x3a83126f
	.zero	4
	.zero	4
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_4:
	.long	0x3a83126f
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_5:
	.quad	0x406fe00000000000
	.text
	.globl	ouro_histeq_any
	.p2align	4
	.type	ouro_histeq_any,@function
ouro_histeq_any:
	testq	%rsi, %rsi
	je	.LBB0_16
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$216, %rsp
	movq	%r8, %rbx
	movq	%rdx, %r15
	movq	%rsi, %r13
	movq	%rdi, %r10
	movq	352(%rsp), %rbp
	movq	288(%rsp), %rax
	movq	272(%rsp), %r14
	movabsq	$281474976710648, %r9
	movl	%r13d, %ecx
	andl	$3, %ecx
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%edx, %edx
	jmp	.LBB0_5
.LBB0_3:
	leaq	4(%r9), %rsi
	andq	%r13, %rsi
	xorl	%edx, %edx
	.p2align	4
.LBB0_4:
	movzbl	(%r14,%rdx), %edi
	movzwl	(%rax,%rdi,2), %edi
	movw	%di, (%rbp,%rdx,2)
	movzbl	1(%r14,%rdx), %edi
	movzwl	(%rax,%rdi,2), %edi
	movw	%di, 2(%rbp,%rdx,2)
	movzbl	2(%r14,%rdx), %edi
	movzwl	(%rax,%rdi,2), %edi
	movw	%di, 4(%rbp,%rdx,2)
	movzbl	3(%r14,%rdx), %edi
	movzwl	(%rax,%rdi,2), %edi
	movw	%di, 6(%rbp,%rdx,2)
	addq	$4, %rdx
	cmpq	%rdx, %rsi
	jne	.LBB0_4
.LBB0_5:
	testq	%rcx, %rcx
	je	.LBB0_8
	leaq	(,%rdx,2), %rsi
	addq	%rbp, %rsi
	addq	%r14, %rdx
	xorl	%edi, %edi
	.p2align	4
.LBB0_7:
	movzbl	(%rdx,%rdi), %r8d
	movzwl	(%rax,%r8,2), %r8d
	movw	%r8w, (%rsi,%rdi,2)
	incq	%rdi
	cmpq	%rdi, %rcx
	jne	.LBB0_7
.LBB0_8:
	movq	336(%rsp), %rax
	movq	320(%rsp), %rcx
	movq	304(%rsp), %rdx
	cmpq	$8, %r13
	movq	%rcx, 136(%rsp)
	movq	%rdx, 128(%rsp)
	movq	%r10, 104(%rsp)
	jae	.LBB0_10
	xorl	%r9d, %r9d
	jmp	.LBB0_13
.LBB0_10:
	andq	%r13, %r9
	xorl	%r12d, %r12d
	.p2align	4
.LBB0_11:
	movq	104(%rsp), %rax
	movq	(%rax,%r12), %xmm0
	movq	(%r15,%r12), %xmm1
	movdqa	%xmm1, 176(%rsp)
	movq	(%rbx,%r12), %xmm2
	movdqa	%xmm2, 192(%rsp)
	pmaxub	%xmm2, %xmm1
	pmaxub	%xmm0, %xmm1
	movq	(%r14,%r12), %xmm2
	movdqa	%xmm2, %xmm3
	movdqa	.LCPI0_0(%rip), %xmm9
	pmaxub	%xmm9, %xmm3
	movdqu	(%rbp,%r12,2), %xmm6
	movdqa	%xmm6, %xmm4
	movdqa	%xmm1, %xmm5
	pxor	%xmm10, %xmm10
	punpcklbw	%xmm10, %xmm5
	movdqa	%xmm5, %xmm7
	pmulhuw	%xmm6, %xmm7
	pmullw	%xmm6, %xmm5
	punpcklwd	%xmm10, %xmm6
	punpckhwd	%xmm10, %xmm4
	movdqa	%xmm5, %xmm8
	punpcklwd	%xmm7, %xmm8
	punpckhwd	%xmm7, %xmm5
	punpcklbw	%xmm10, %xmm3
	movdqa	%xmm3, %xmm7
	punpckhwd	%xmm10, %xmm7
	punpcklwd	%xmm10, %xmm3
	pslld	$8, %xmm3
	pcmpgtd	%xmm8, %xmm3
	pslld	$8, %xmm7
	pcmpgtd	%xmm5, %xmm7
	movdqa	%xmm3, %xmm5
	packssdw	%xmm7, %xmm5
	packsswb	%xmm5, %xmm5
	pand	%xmm7, %xmm4
	pand	%xmm3, %xmm6
	movdqa	.LCPI0_1(%rip), %xmm8
	pandn	%xmm8, %xmm3
	por	%xmm6, %xmm3
	cvtdq2pd	%xmm3, %xmm6
	pandn	%xmm8, %xmm7
	pshufd	$238, %xmm3, %xmm3
	cvtdq2pd	%xmm3, %xmm8
	por	%xmm4, %xmm7
	cvtdq2pd	%xmm7, %xmm3
	pshufd	$238, %xmm7, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	pand	%xmm5, %xmm2
	pandn	%xmm1, %xmm5
	por	%xmm2, %xmm5
	pmaxub	%xmm9, %xmm5
	punpcklbw	%xmm10, %xmm5
	movdqa	%xmm5, %xmm1
	punpcklwd	%xmm10, %xmm1
	cvtdq2pd	%xmm1, %xmm2
	divpd	%xmm2, %xmm6
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	divpd	%xmm1, %xmm8
	punpckhwd	%xmm10, %xmm5
	cvtdq2pd	%xmm5, %xmm1
	divpd	%xmm1, %xmm3
	pshufd	$238, %xmm5, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	divpd	%xmm1, %xmm4
	cvtpd2ps	%xmm6, %xmm1
	cvtpd2ps	%xmm8, %xmm2
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm4, %xmm4
	unpcklpd	%xmm2, %xmm1
	unpcklpd	%xmm4, %xmm3
	cvtps2pd	%xmm3, %xmm6
	movapd	%xmm6, 160(%rsp)
	cvtps2pd	%xmm1, %xmm7
	movapd	%xmm7, 144(%rsp)
	cvtps2pd	%xmm4, %xmm4
	movapd	%xmm4, 64(%rsp)
	cvtps2pd	%xmm2, %xmm5
	movapd	%xmm5, 80(%rsp)
	punpcklbw	%xmm10, %xmm0
	movdqa	%xmm0, %xmm1
	punpckhwd	%xmm10, %xmm1
	pshufd	$238, %xmm1, %xmm2
	cvtdq2pd	%xmm2, %xmm2
	punpcklwd	%xmm10, %xmm0
	pshufd	$238, %xmm0, %xmm3
	cvtdq2pd	%xmm3, %xmm3
	cvtdq2pd	%xmm1, %xmm1
	cvtdq2pd	%xmm0, %xmm0
	mulpd	%xmm7, %xmm0
	mulpd	%xmm6, %xmm1
	mulpd	%xmm4, %xmm2
	cvtpd2ps	%xmm1, %xmm4
	cvtpd2ps	%xmm2, %xmm1
	mulpd	%xmm5, %xmm3
	unpcklpd	%xmm1, %xmm4
	cvtpd2ps	%xmm0, %xmm2
	cvtpd2ps	%xmm3, %xmm0
	unpcklpd	%xmm0, %xmm2
	movaps	.LCPI0_2(%rip), %xmm0
	addps	%xmm0, %xmm2
	addps	%xmm0, %xmm4
	cvtps2pd	%xmm4, %xmm1
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm5
	cvtps2pd	%xmm2, %xmm3
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm2
	movapd	.LCPI0_3(%rip), %xmm4
	minpd	%xmm4, %xmm3
	minpd	%xmm4, %xmm2
	minpd	%xmm4, %xmm1
	minpd	%xmm4, %xmm5
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm3, %xmm4
	andpd	%xmm3, %xmm4
	movapd	%xmm4, 112(%rsp)
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm2, %xmm3
	andpd	%xmm2, %xmm3
	movapd	%xmm3, 48(%rsp)
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, (%rsp)
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm5, %xmm0
	andpd	%xmm5, %xmm0
	movapd	%xmm0, 16(%rsp)
	movq	%r9, %r14
	callq	floor@PLT
	movapd	%xmm0, 32(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 32(%rsp)
	movaps	(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 16(%rsp)
	pshufd	$238, (%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 16(%rsp)
	movaps	48(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 48(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	112(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 48(%rsp)
	pshufd	$238, 112(%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	cvttpd2dq	16(%rsp), %xmm1
	cvttpd2dq	32(%rsp), %xmm2
	unpcklpd	%xmm2, %xmm1
	movapd	.LCPI0_1(%rip), %xmm2
	andpd	%xmm2, %xmm1
	andpd	%xmm2, %xmm0
	packuswb	%xmm1, %xmm0
	xorpd	%xmm3, %xmm3
	movdqa	176(%rsp), %xmm4
	punpcklbw	%xmm3, %xmm4
	movdqa	%xmm4, %xmm1
	punpckhwd	%xmm3, %xmm1
	pshufd	$238, %xmm1, %xmm2
	cvtdq2pd	%xmm2, %xmm2
	punpcklwd	%xmm3, %xmm4
	pshufd	$238, %xmm4, %xmm3
	cvtdq2pd	%xmm3, %xmm3
	cvtdq2pd	%xmm1, %xmm1
	cvtdq2pd	%xmm4, %xmm4
	packuswb	%xmm0, %xmm0
	mulpd	144(%rsp), %xmm4
	mulpd	160(%rsp), %xmm1
	mulpd	64(%rsp), %xmm2
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm2, %xmm2
	mulpd	80(%rsp), %xmm3
	unpcklpd	%xmm2, %xmm1
	cvtpd2ps	%xmm4, %xmm2
	cvtpd2ps	%xmm3, %xmm3
	unpcklpd	%xmm3, %xmm2
	movaps	.LCPI0_2(%rip), %xmm3
	addps	%xmm3, %xmm2
	addps	%xmm3, %xmm1
	cvtps2pd	%xmm1, %xmm3
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	cvtps2pd	%xmm2, %xmm4
	movq	304(%rsp), %rax
	movq	%xmm0, (%rax,%r12)
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm0
	movapd	.LCPI0_3(%rip), %xmm2
	minpd	%xmm2, %xmm4
	minpd	%xmm2, %xmm0
	minpd	%xmm2, %xmm3
	minpd	%xmm2, %xmm1
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm1, %xmm7
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm3, %xmm2
	movapd	%xmm2, %xmm6
	xorpd	%xmm5, %xmm5
	cmpltpd	%xmm0, %xmm5
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm4, %xmm2
	andpd	%xmm4, %xmm2
	movapd	%xmm2, 112(%rsp)
	andpd	%xmm0, %xmm5
	movapd	%xmm5, 48(%rsp)
	andpd	%xmm3, %xmm6
	movapd	%xmm6, (%rsp)
	movapd	%xmm7, %xmm0
	andpd	%xmm1, %xmm0
	movapd	%xmm0, 16(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 32(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 32(%rsp)
	movaps	(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 16(%rsp)
	pshufd	$238, (%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 16(%rsp)
	movaps	48(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 48(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	112(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 48(%rsp)
	pshufd	$238, 112(%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	cvttpd2dq	16(%rsp), %xmm1
	cvttpd2dq	32(%rsp), %xmm2
	unpcklpd	%xmm2, %xmm1
	movapd	.LCPI0_1(%rip), %xmm2
	andpd	%xmm2, %xmm1
	andpd	%xmm2, %xmm0
	packuswb	%xmm1, %xmm0
	movdqa	192(%rsp), %xmm4
	xorpd	%xmm2, %xmm2
	punpcklbw	%xmm2, %xmm4
	movdqa	%xmm4, %xmm1
	punpckhwd	%xmm2, %xmm1
	xorpd	%xmm3, %xmm3
	pshufd	$238, %xmm1, %xmm2
	cvtdq2pd	%xmm2, %xmm2
	punpcklwd	%xmm3, %xmm4
	pshufd	$238, %xmm4, %xmm3
	cvtdq2pd	%xmm3, %xmm3
	cvtdq2pd	%xmm1, %xmm1
	cvtdq2pd	%xmm4, %xmm4
	packuswb	%xmm0, %xmm0
	mulpd	144(%rsp), %xmm4
	mulpd	160(%rsp), %xmm1
	mulpd	64(%rsp), %xmm2
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm2, %xmm2
	mulpd	80(%rsp), %xmm3
	unpcklpd	%xmm2, %xmm1
	cvtpd2ps	%xmm4, %xmm2
	cvtpd2ps	%xmm3, %xmm3
	unpcklpd	%xmm3, %xmm2
	movaps	.LCPI0_2(%rip), %xmm3
	addps	%xmm3, %xmm2
	addps	%xmm3, %xmm1
	cvtps2pd	%xmm1, %xmm3
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	cvtps2pd	%xmm2, %xmm4
	movq	320(%rsp), %rax
	movq	%xmm0, (%rax,%r12)
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm0
	movapd	.LCPI0_3(%rip), %xmm2
	minpd	%xmm2, %xmm4
	minpd	%xmm2, %xmm0
	minpd	%xmm2, %xmm3
	minpd	%xmm2, %xmm1
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm1, %xmm7
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm3, %xmm2
	movapd	%xmm2, %xmm6
	xorpd	%xmm5, %xmm5
	cmpltpd	%xmm0, %xmm5
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm4, %xmm2
	andpd	%xmm4, %xmm2
	movapd	%xmm2, 80(%rsp)
	andpd	%xmm0, %xmm5
	movapd	%xmm5, 64(%rsp)
	andpd	%xmm3, %xmm6
	movapd	%xmm6, (%rsp)
	movapd	%xmm7, %xmm0
	andpd	%xmm1, %xmm0
	movapd	%xmm0, 16(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 32(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 32(%rsp)
	movaps	(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 16(%rsp)
	pshufd	$238, (%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 16(%rsp)
	movaps	64(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 64(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	80(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 64(%rsp)
	pshufd	$238, 80(%rsp), %xmm0
	callq	floor@PLT
	movq	%r14, %r9
	movq	336(%rsp), %rax
	movq	272(%rsp), %r14
	movdqa	64(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	cvttpd2dq	16(%rsp), %xmm1
	cvttpd2dq	32(%rsp), %xmm2
	unpcklpd	%xmm2, %xmm1
	movapd	.LCPI0_1(%rip), %xmm2
	andpd	%xmm2, %xmm1
	andpd	%xmm2, %xmm0
	packuswb	%xmm1, %xmm0
	packuswb	%xmm0, %xmm0
	movq	%xmm0, (%rax,%r12)
	addq	$8, %r12
	cmpq	%r12, %r9
	jne	.LBB0_11
	cmpq	%r9, %r13
	je	.LBB0_15
.LBB0_13:
	subq	%r9, %r13
	addq	%r9, %rax
	addq	%r9, 136(%rsp)
	addq	%r9, 128(%rsp)
	leaq	(,%r9,2), %rcx
	addq	%rbp, %rcx
	movq	%rcx, 80(%rsp)
	addq	%r9, %r14
	addq	%r9, %rbx
	addq	%r9, %r15
	addq	%r9, 104(%rsp)
	xorl	%ebp, %ebp
	movq	%r13, 16(%rsp)
	movq	%rax, (%rsp)
	.p2align	4
.LBB0_14:
	movq	104(%rsp), %rax
	movzbl	(%rax,%rbp), %eax
	movq	%r15, %r13
	movzbl	(%r15,%rbp), %r15d
	movq	%rbx, %r12
	movzbl	(%rbx,%rbp), %ebx
	cmpb	%bl, %r15b
	movl	%ebx, %ecx
	cmoval	%r15d, %ecx
	cmpb	%cl, %al
	cmoval	%eax, %ecx
	movzbl	(%r14,%rbp), %edx
	cmpb	$1, %dl
	movl	%edx, %esi
	adcl	$0, %esi
	movq	80(%rsp), %rdi
	movzwl	(%rdi,%rbp,2), %edi
	movl	%ecx, %r8d
	imull	%edi, %r8d
	movzbl	%sil, %esi
	shll	$8, %esi
	cmpl	%esi, %r8d
	movl	$255, %esi
	cmovael	%esi, %edi
	xorps	%xmm0, %xmm0
	cvtsi2sd	%edi, %xmm0
	cmovbl	%edx, %ecx
	cmpb	$1, %cl
	adcl	$0, %ecx
	movzbl	%cl, %ecx
	xorps	%xmm1, %xmm1
	cvtsi2sd	%ecx, %xmm1
	divsd	%xmm1, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	xorps	%xmm1, %xmm1
	cvtss2sd	%xmm0, %xmm1
	movaps	%xmm1, 32(%rsp)
	xorps	%xmm0, %xmm0
	cvtsi2sd	%eax, %xmm0
	mulsd	%xmm1, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	addss	.LCPI0_4(%rip), %xmm0
	cvtss2sd	%xmm0, %xmm0
	minsd	.LCPI0_5(%rip), %xmm0
	xorpd	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	callq	floor@PLT
	cvttsd2si	%xmm0, %eax
	movd	%ebx, %xmm0
	pinsrw	$2, %r15d, %xmm0
	movq	%r13, %r15
	movq	16(%rsp), %r13
	movq	128(%rsp), %rcx
	movb	%al, (%rcx,%rbp)
	cvtdq2pd	%xmm0, %xmm0
	movapd	32(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm1
	mulpd	%xmm0, %xmm1
	cvtpd2ps	%xmm1, %xmm0
	addps	.LCPI0_6(%rip), %xmm0
	cvtps2pd	%xmm0, %xmm1
	minpd	.LCPI0_3(%rip), %xmm1
	movapd	%xmm1, 32(%rsp)
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	movmskpd	%xmm0, %ebx
	movapd	%xmm1, %xmm0
	unpckhpd	%xmm1, %xmm0
	callq	floor@PLT
	cvttsd2si	%xmm0, %eax
	testb	$2, %bl
	movl	$0, %ecx
	cmovel	%ecx, %eax
	movq	136(%rsp), %rcx
	movb	%al, (%rcx,%rbp)
	movapd	32(%rsp), %xmm0
	callq	floor@PLT
	xorl	%ecx, %ecx
	cvttsd2si	%xmm0, %eax
	testb	$1, %bl
	movq	%r12, %rbx
	cmovel	%ecx, %eax
	movq	(%rsp), %rcx
	movb	%al, (%rcx,%rbp)
	incq	%rbp
	cmpq	%rbp, %r13
	jne	.LBB0_14
.LBB0_15:
	addq	$216, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_16:
	retq
.Lfunc_end0:
	.size	ouro_histeq_any, .Lfunc_end0-ouro_histeq_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
