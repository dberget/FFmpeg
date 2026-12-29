/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.quad	0x40efffe000000000
	.quad	0x40efffe000000000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_1:
	.quad	0x40efffe000000000
	.text
	.globl	ouro_xffade16_any
	.p2align	4
	.type	ouro_xffade16_any,@function
ouro_xffade16_any:
	testq	%rsi, %rsi
	je	.LBB0_8
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$136, %rsp
	movq	%rdx, %rbx
	movq	%rsi, %r14
	movq	%rdi, %r15
	movq	192(%rsp), %r12
	cvtps2pd	(%r8), %xmm0
	cmpq	$8, %rsi
	movdqa	%xmm0, 64(%rsp)
	jae	.LBB0_3
	xorl	%r13d, %r13d
	movdqa	%xmm0, %xmm1
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %r13
	andq	%r14, %r13
	movdqa	%xmm0, %xmm1
	punpckhqdq	%xmm0, %xmm1
	movdqa	%xmm1, 112(%rsp)
	punpcklqdq	%xmm0, %xmm0
	movdqa	%xmm0, 96(%rsp)
	leaq	(%r14,%r14), %rax
	movabsq	$562949953421296, %rbp
	andq	%rax, %rbp
	xorl	%r12d, %r12d
	.p2align	4
.LBB0_4:
	movdqu	(%r15,%r12), %xmm0
	movdqa	%xmm0, %xmm1
	pxor	%xmm7, %xmm7
	punpckhwd	%xmm7, %xmm1
	cvtdq2pd	%xmm1, %xmm2
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm3
	punpcklwd	%xmm7, %xmm0
	cvtdq2pd	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movdqu	(%rbx,%r12), %xmm4
	movdqa	%xmm4, %xmm5
	punpckhwd	%xmm7, %xmm5
	cvtdq2pd	%xmm5, %xmm6
	pshufd	$238, %xmm5, %xmm5
	cvtdq2pd	%xmm5, %xmm5
	punpcklwd	%xmm7, %xmm4
	cvtdq2pd	%xmm4, %xmm7
	pshufd	$238, %xmm4, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	movapd	112(%rsp), %xmm8
	mulpd	%xmm8, %xmm4
	mulpd	%xmm8, %xmm7
	mulpd	%xmm8, %xmm6
	cvtpd2ps	%xmm6, %xmm6
	mulpd	%xmm8, %xmm5
	cvtpd2ps	%xmm5, %xmm5
	unpcklpd	%xmm5, %xmm6
	cvtpd2ps	%xmm7, %xmm5
	cvtpd2ps	%xmm4, %xmm4
	unpcklpd	%xmm4, %xmm5
	movapd	96(%rsp), %xmm4
	mulpd	%xmm4, %xmm0
	mulpd	%xmm4, %xmm3
	mulpd	%xmm4, %xmm2
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm3, %xmm3
	mulpd	%xmm4, %xmm1
	unpcklpd	%xmm3, %xmm2
	cvtpd2ps	%xmm1, %xmm1
	addps	%xmm6, %xmm2
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm1
	addps	%xmm5, %xmm1
	cvtps2pd	%xmm2, %xmm0
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm2
	cvtps2pd	%xmm1, %xmm3
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	movapd	.LCPI0_0(%rip), %xmm4
	minpd	%xmm4, %xmm3
	minpd	%xmm4, %xmm1
	minpd	%xmm4, %xmm0
	minpd	%xmm4, %xmm2
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm2, %xmm7
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm0, %xmm4
	movapd	%xmm4, %xmm6
	xorpd	%xmm5, %xmm5
	cmpltpd	%xmm1, %xmm5
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm3, %xmm4
	andpd	%xmm3, %xmm4
	movapd	%xmm4, 80(%rsp)
	andpd	%xmm1, %xmm5
	movapd	%xmm5, 32(%rsp)
	andpd	%xmm0, %xmm6
	movapd	%xmm6, (%rsp)
	movapd	%xmm7, %xmm0
	andpd	%xmm2, %xmm0
	movapd	%xmm0, 16(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 48(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 48(%rsp)
	movaps	(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 16(%rsp)
	pshufd	$238, (%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 16(%rsp)
	movaps	32(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	80(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 32(%rsp)
	pshufd	$238, 80(%rsp), %xmm0
	callq	floor@PLT
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	(%rsp), %xmm1
	cvttpd2dq	16(%rsp), %xmm2
	unpcklpd	%xmm1, %xmm0
	cvttpd2dq	48(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm2
	pslld	$16, %xmm2
	psrad	$16, %xmm2
	pslld	$16, %xmm0
	psrad	$16, %xmm0
	packssdw	%xmm2, %xmm0
	movq	192(%rsp), %rax
	movdqu	%xmm0, (%rax,%r12)
	addq	$16, %r12
	cmpq	%r12, %rbp
	jne	.LBB0_4
	cmpq	%r13, %r14
	movq	192(%rsp), %r12
	movdqa	64(%rsp), %xmm1
	je	.LBB0_7
	.p2align	4
.LBB0_6:
	movzwl	(%r15,%r13,2), %eax
	movd	%eax, %xmm0
	pinsrw	$2, (%rbx,%r13,2), %xmm0
	cvtdq2pd	%xmm0, %xmm0
	mulpd	%xmm1, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	movapd	%xmm0, %xmm1
	shufps	$85, %xmm0, %xmm1
	addss	%xmm0, %xmm1
	xorps	%xmm0, %xmm0
	cvtss2sd	%xmm1, %xmm0
	minsd	.LCPI0_1(%rip), %xmm0
	xorps	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	callq	floor@PLT
	movapd	64(%rsp), %xmm1
	cvttsd2si	%xmm0, %eax
	movw	%ax, (%r12,%r13,2)
	incq	%r13
	cmpq	%r13, %r14
	jne	.LBB0_6
.LBB0_7:
	addq	$136, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_8:
	retq
.Lfunc_end0:
	.size	ouro_xffade16_any, .Lfunc_end0-ouro_xffade16_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
