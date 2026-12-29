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
	.globl	ouro_xffade8_any
	.p2align	4
	.type	ouro_xffade8_any,@function
ouro_xffade8_any:
	testq	%rsi, %rsi
	je	.LBB0_14
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$200, %rsp
	movq	%rdx, %rbx
	movq	%rsi, %r14
	movq	%rdi, %r15
	movq	256(%rsp), %r12
	cvtps2pd	(%r8), %xmm0
	cmpq	$4, %rsi
	movapd	%xmm0, 128(%rsp)
	jae	.LBB0_3
	xorl	%r13d, %r13d
	movapd	%xmm0, %xmm1
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %rax
	movapd	%xmm0, %xmm12
	unpckhpd	%xmm0, %xmm12
	movapd	%xmm0, %xmm13
	unpcklpd	%xmm0, %xmm13
	cmpq	$16, %r14
	movapd	%xmm12, 160(%rsp)
	movapd	%xmm13, 144(%rsp)
	jae	.LBB0_5
	xorl	%r13d, %r13d
	jmp	.LBB0_9
.LBB0_5:
	movq	%r14, %r13
	andq	%rax, %r13
	xorl	%ebp, %ebp
	.p2align	4
.LBB0_6:
	movdqu	(%r15,%rbp), %xmm0
	movdqa	%xmm0, %xmm2
	pxor	%xmm14, %xmm14
	punpcklbw	%xmm14, %xmm2
	movdqa	%xmm2, %xmm1
	punpckhwd	%xmm14, %xmm1
	cvtdq2pd	%xmm1, %xmm3
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm4
	punpcklwd	%xmm14, %xmm2
	cvtdq2pd	%xmm2, %xmm1
	pshufd	$238, %xmm2, %xmm2
	cvtdq2pd	%xmm2, %xmm2
	movdqu	(%rbx,%rbp), %xmm5
	movdqa	%xmm5, %xmm7
	punpcklbw	%xmm14, %xmm7
	movdqa	%xmm7, %xmm6
	punpckhwd	%xmm14, %xmm6
	cvtdq2pd	%xmm6, %xmm8
	pshufd	$238, %xmm6, %xmm6
	cvtdq2pd	%xmm6, %xmm9
	punpcklwd	%xmm14, %xmm7
	cvtdq2pd	%xmm7, %xmm6
	pshufd	$238, %xmm7, %xmm7
	cvtdq2pd	%xmm7, %xmm7
	punpckhbw	%xmm14, %xmm5
	movdqa	%xmm5, %xmm10
	punpcklwd	%xmm14, %xmm10
	mulpd	%xmm12, %xmm9
	mulpd	%xmm12, %xmm8
	cvtpd2ps	%xmm8, %xmm8
	cvtpd2ps	%xmm9, %xmm9
	unpcklpd	%xmm9, %xmm8
	cvtdq2pd	%xmm10, %xmm9
	pshufd	$238, %xmm10, %xmm10
	cvtdq2pd	%xmm10, %xmm10
	mulpd	%xmm12, %xmm7
	mulpd	%xmm12, %xmm6
	cvtpd2ps	%xmm6, %xmm6
	cvtpd2ps	%xmm7, %xmm7
	punpckhwd	%xmm14, %xmm5
	unpcklpd	%xmm7, %xmm6
	cvtdq2pd	%xmm5, %xmm11
	punpckhbw	%xmm14, %xmm0
	mulpd	%xmm12, %xmm9
	cvtpd2ps	%xmm9, %xmm7
	mulpd	%xmm12, %xmm10
	cvtpd2ps	%xmm10, %xmm9
	unpcklpd	%xmm9, %xmm7
	movdqa	%xmm0, %xmm10
	pshufd	$238, %xmm5, %xmm5
	cvtdq2pd	%xmm5, %xmm9
	punpcklwd	%xmm14, %xmm10
	mulpd	%xmm12, %xmm11
	cvtpd2ps	%xmm11, %xmm5
	mulpd	%xmm12, %xmm9
	cvtpd2ps	%xmm9, %xmm9
	unpcklpd	%xmm9, %xmm5
	cvtdq2pd	%xmm10, %xmm9
	mulpd	%xmm13, %xmm4
	mulpd	%xmm13, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm4, %xmm4
	unpcklpd	%xmm4, %xmm3
	pshufd	$238, %xmm10, %xmm4
	cvtdq2pd	%xmm4, %xmm10
	addps	%xmm8, %xmm3
	punpckhwd	%xmm14, %xmm0
	mulpd	%xmm13, %xmm2
	mulpd	%xmm13, %xmm1
	cvtpd2ps	%xmm1, %xmm4
	cvtpd2ps	%xmm2, %xmm1
	unpcklpd	%xmm1, %xmm4
	cvtdq2pd	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	mulpd	%xmm13, %xmm0
	mulpd	%xmm13, %xmm1
	mulpd	%xmm13, %xmm10
	mulpd	%xmm13, %xmm9
	cvtpd2ps	%xmm9, %xmm8
	addps	%xmm6, %xmm4
	cvtpd2ps	%xmm10, %xmm2
	unpcklpd	%xmm2, %xmm8
	cvtpd2ps	%xmm1, %xmm6
	cvtpd2ps	%xmm0, %xmm9
	addps	%xmm7, %xmm8
	cvtps2pd	%xmm3, %xmm1
	movhlps	%xmm3, %xmm3
	cvtps2pd	%xmm3, %xmm10
	cvtps2pd	%xmm4, %xmm2
	unpcklpd	%xmm9, %xmm6
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm3
	addps	%xmm5, %xmm6
	cvtps2pd	%xmm8, %xmm5
	movhlps	%xmm8, %xmm8
	cvtps2pd	%xmm8, %xmm4
	cvtps2pd	%xmm6, %xmm7
	movhlps	%xmm6, %xmm6
	cvtps2pd	%xmm6, %xmm6
	movapd	.LCPI0_0(%rip), %xmm8
	minpd	%xmm8, %xmm7
	minpd	%xmm8, %xmm6
	minpd	%xmm8, %xmm5
	minpd	%xmm8, %xmm4
	minpd	%xmm8, %xmm2
	minpd	%xmm8, %xmm3
	minpd	%xmm8, %xmm1
	minpd	%xmm8, %xmm10
	xorpd	%xmm8, %xmm8
	cmpltpd	%xmm7, %xmm8
	andpd	%xmm7, %xmm8
	movapd	%xmm8, 176(%rsp)
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm6, %xmm7
	andpd	%xmm6, %xmm7
	movapd	%xmm7, 112(%rsp)
	xorpd	%xmm6, %xmm6
	cmpltpd	%xmm5, %xmm6
	andpd	%xmm5, %xmm6
	movapd	%xmm6, 48(%rsp)
	xorpd	%xmm5, %xmm5
	cmpltpd	%xmm4, %xmm5
	andpd	%xmm4, %xmm5
	movapd	%xmm5, 64(%rsp)
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm2, %xmm4
	andpd	%xmm2, %xmm4
	movapd	%xmm4, 80(%rsp)
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm2
	movapd	%xmm2, 96(%rsp)
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, (%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm10, %xmm0
	andpd	%xmm10, %xmm0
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
	movaps	96(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 96(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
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
	movaps	48(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 64(%rsp)
	pshufd	$238, 48(%rsp), %xmm0
	callq	floor@PLT
	movdqa	64(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 64(%rsp)
	movaps	112(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 48(%rsp)
	pshufd	$238, 112(%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 48(%rsp)
	movaps	176(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 112(%rsp)
	pshufd	$238, 176(%rsp), %xmm0
	callq	floor@PLT
	movapd	144(%rsp), %xmm13
	movapd	160(%rsp), %xmm12
	movdqa	112(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	48(%rsp), %xmm1
	cvttpd2dq	64(%rsp), %xmm2
	unpcklpd	%xmm1, %xmm0
	cvttpd2dq	80(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm2
	cvttpd2dq	96(%rsp), %xmm1
	cvttpd2dq	(%rsp), %xmm3
	cvttpd2dq	16(%rsp), %xmm4
	cvttpd2dq	32(%rsp), %xmm5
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
	movdqu	%xmm1, (%r12,%rbp)
	addq	$16, %rbp
	cmpq	%rbp, %r13
	jne	.LBB0_6
	cmpq	%r13, %r14
	movapd	128(%rsp), %xmm1
	movabsq	$281474976710640, %rax
	je	.LBB0_13
	testb	$12, %r14b
	je	.LBB0_12
.LBB0_9:
	movq	%r13, %rbp
	addq	$12, %rax
	movq	%rax, %r13
	andq	%r14, %r13
	.p2align	4
.LBB0_10:
	movd	(%r15,%rbp), %xmm0
	xorpd	%xmm3, %xmm3
	punpcklbw	%xmm3, %xmm0
	punpcklwd	%xmm3, %xmm0
	cvtdq2pd	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movd	(%rbx,%rbp), %xmm2
	punpcklbw	%xmm3, %xmm2
	punpcklwd	%xmm3, %xmm2
	cvtdq2pd	%xmm2, %xmm3
	pshufd	$238, %xmm2, %xmm2
	cvtdq2pd	%xmm2, %xmm2
	mulpd	%xmm12, %xmm2
	mulpd	%xmm12, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm2, %xmm2
	unpcklpd	%xmm2, %xmm3
	mulpd	%xmm13, %xmm0
	mulpd	%xmm13, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm1
	addps	%xmm3, %xmm1
	cvtps2pd	%xmm1, %xmm3
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	movapd	.LCPI0_0(%rip), %xmm2
	minpd	%xmm2, %xmm3
	minpd	%xmm2, %xmm1
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm2
	movapd	%xmm2, 16(%rsp)
	andpd	%xmm1, %xmm0
	movapd	%xmm0, (%rsp)
	callq	floor@PLT
	movapd	%xmm0, 32(%rsp)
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
	movapd	144(%rsp), %xmm13
	movapd	160(%rsp), %xmm12
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	32(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	andpd	.LCPI0_1(%rip), %xmm0
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	movd	%xmm0, (%r12,%rbp)
	addq	$4, %rbp
	cmpq	%rbp, %r13
	jne	.LBB0_10
	cmpq	%r13, %r14
	movapd	128(%rsp), %xmm1
	je	.LBB0_13
	.p2align	4
.LBB0_12:
	movzbl	(%r15,%r13), %eax
	movzbl	(%rbx,%r13), %ecx
	movd	%eax, %xmm0
	pinsrw	$2, %ecx, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	mulpd	%xmm1, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	movapd	%xmm0, %xmm1
	shufps	$85, %xmm0, %xmm1
	addss	%xmm0, %xmm1
	xorps	%xmm0, %xmm0
	cvtss2sd	%xmm1, %xmm0
	minsd	.LCPI0_2(%rip), %xmm0
	xorps	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	callq	floor@PLT
	movapd	128(%rsp), %xmm1
	cvttsd2si	%xmm0, %eax
	movb	%al, (%r12,%r13)
	incq	%r13
	cmpq	%r13, %r14
	jne	.LBB0_12
.LBB0_13:
	addq	$200, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_14:
	retq
.Lfunc_end0:
	.size	ouro_xffade8_any, .Lfunc_end0-ouro_xffade8_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
