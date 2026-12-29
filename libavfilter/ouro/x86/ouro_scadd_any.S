/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.quad	0x3f70101020000000
	.quad	0x3f70101020000000
.LCPI0_1:
	.long	0x3f800000
	.long	0x3f800000
	.long	0x3f800000
	.long	0x3f800000
.LCPI0_2:
	.long	0x80000000
	.long	0x80000000
	.long	0x80000000
	.long	0x80000000
.LCPI0_3:
	.long	0x4b400000
	.long	0x4b400000
	.long	0x4b400000
	.long	0x4b400000
.LCPI0_4:
	.quad	0x416fffffe0000000
	.quad	0x416fffffe0000000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_5:
	.quad	0x3f70101020000000
.LCPI0_8:
	.quad	0x416fffffe0000000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_6:
	.long	0x3f800000
.LCPI0_7:
	.long	0x4b400000
	.text
	.globl	ouro_scadd_any
	.p2align	4
	.type	ouro_scadd_any,@function
ouro_scadd_any:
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
	movq	208(%rsp), %r12
	movq	192(%rsp), %rax
	movss	(%r8), %xmm0
	cmpl	$0, (%rax)
	movaps	%xmm0, 112(%rsp)
	je	.LBB0_8
	testq	%r14, %r14
	je	.LBB0_15
	cmpq	$8, %r14
	jae	.LBB0_4
	xorl	%r13d, %r13d
	jmp	.LBB0_7
.LBB0_8:
	testq	%r14, %r14
	je	.LBB0_15
	cmpq	$8, %r14
	jae	.LBB0_12
	xorl	%r13d, %r13d
	jmp	.LBB0_11
.LBB0_4:
	movabsq	$281474976710648, %r13
	andq	%r14, %r13
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, 80(%rsp)
	xorl	%ebp, %ebp
	.p2align	4
.LBB0_5:
	movq	(%r15,%rbp), %xmm0
	pxor	%xmm7, %xmm7
	punpcklbw	%xmm7, %xmm0
	movdqa	%xmm0, %xmm1
	punpcklwd	%xmm7, %xmm1
	cvtdq2pd	%xmm1, %xmm2
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	punpckhwd	%xmm7, %xmm0
	cvtdq2pd	%xmm0, %xmm3
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm4
	movapd	.LCPI0_0(%rip), %xmm0
	mulpd	%xmm0, %xmm4
	mulpd	%xmm0, %xmm3
	mulpd	%xmm0, %xmm1
	mulpd	%xmm0, %xmm2
	cvtpd2ps	%xmm2, %xmm0
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm3, %xmm2
	cvtpd2ps	%xmm4, %xmm3
	unpcklpd	%xmm1, %xmm0
	unpcklpd	%xmm3, %xmm2
	movaps	.LCPI0_1(%rip), %xmm3
	movaps	%xmm3, %xmm1
	subps	%xmm2, %xmm1
	subps	%xmm0, %xmm3
	movaps	.LCPI0_2(%rip), %xmm4
	xorps	%xmm4, %xmm2
	xorps	%xmm4, %xmm0
	movaps	80(%rsp), %xmm5
	movaps	%xmm5, %xmm4
	mulps	%xmm3, %xmm4
	mulps	%xmm1, %xmm5
	minps	%xmm1, %xmm5
	maxps	%xmm2, %xmm5
	cvtps2pd	%xmm5, %xmm1
	minps	%xmm3, %xmm4
	movhlps	%xmm5, %xmm5
	cvtps2pd	%xmm5, %xmm2
	maxps	%xmm0, %xmm4
	cvtps2pd	%xmm4, %xmm0
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm3
	movq	(%rbx,%rbp), %xmm4
	punpcklbw	%xmm7, %xmm4
	movdqa	%xmm4, %xmm5
	punpckhwd	%xmm7, %xmm5
	cvtdq2pd	%xmm5, %xmm6
	mulpd	%xmm1, %xmm6
	pshufd	$238, %xmm5, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	mulpd	%xmm2, %xmm1
	punpcklwd	%xmm7, %xmm4
	cvtdq2pd	%xmm4, %xmm2
	mulpd	%xmm0, %xmm2
	pshufd	$238, %xmm4, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	cvtpd2ps	%xmm6, %xmm4
	cvtpd2ps	%xmm1, %xmm1
	mulpd	%xmm3, %xmm0
	unpcklpd	%xmm1, %xmm4
	cvtpd2ps	%xmm2, %xmm1
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm1
	movaps	.LCPI0_3(%rip), %xmm0
	addps	%xmm0, %xmm1
	addps	%xmm0, %xmm4
	cvtps2pd	%xmm4, %xmm0
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm2
	cvtps2pd	%xmm1, %xmm3
	movups	(%r12,%rbp,2), %xmm4
	movaps	%xmm4, 96(%rsp)
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	movapd	.LCPI0_4(%rip), %xmm4
	minpd	%xmm4, %xmm3
	minpd	%xmm4, %xmm1
	minpd	%xmm4, %xmm0
	minpd	%xmm4, %xmm2
	cmpltpd	%xmm2, %xmm7
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm0, %xmm4
	movapd	%xmm4, %xmm6
	pxor	%xmm5, %xmm5
	cmpltpd	%xmm1, %xmm5
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm3, %xmm4
	andpd	%xmm3, %xmm4
	movapd	%xmm4, 64(%rsp)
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
	movaps	64(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 32(%rsp)
	pshufd	$238, 64(%rsp), %xmm0
	callq	floor@PLT
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	cvttpd2dq	16(%rsp), %xmm1
	cvttpd2dq	48(%rsp), %xmm2
	unpcklpd	%xmm2, %xmm1
	pslld	$16, %xmm1
	psrad	$16, %xmm1
	pslld	$16, %xmm0
	psrad	$16, %xmm0
	packssdw	%xmm1, %xmm0
	paddw	96(%rsp), %xmm0
	movdqu	%xmm0, (%r12,%rbp,2)
	addq	$8, %rbp
	cmpq	%rbp, %r13
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_12:
	movabsq	$281474976710648, %r13
	andq	%r14, %r13
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, 80(%rsp)
	xorl	%ebp, %ebp
	.p2align	4
.LBB0_13:
	movq	(%r15,%rbp), %xmm0
	pxor	%xmm7, %xmm7
	punpcklbw	%xmm7, %xmm0
	movdqa	%xmm0, %xmm1
	punpcklwd	%xmm7, %xmm1
	cvtdq2pd	%xmm1, %xmm2
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	punpckhwd	%xmm7, %xmm0
	cvtdq2pd	%xmm0, %xmm3
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movapd	.LCPI0_0(%rip), %xmm4
	mulpd	%xmm4, %xmm0
	mulpd	%xmm4, %xmm3
	mulpd	%xmm4, %xmm1
	mulpd	%xmm4, %xmm2
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm3, %xmm3
	unpcklpd	%xmm1, %xmm2
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm3
	movaps	.LCPI0_1(%rip), %xmm5
	movaps	%xmm5, %xmm0
	subps	%xmm2, %xmm0
	movaps	.LCPI0_2(%rip), %xmm4
	xorps	%xmm4, %xmm2
	movaps	%xmm5, %xmm1
	subps	%xmm3, %xmm1
	xorps	%xmm4, %xmm3
	movaps	80(%rsp), %xmm5
	movaps	%xmm5, %xmm4
	minps	%xmm1, %xmm4
	maxps	%xmm3, %xmm4
	movaps	%xmm5, %xmm1
	cvtps2pd	%xmm4, %xmm3
	minps	%xmm0, %xmm1
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm0
	maxps	%xmm2, %xmm1
	cvtps2pd	%xmm1, %xmm2
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	movq	(%rbx,%rbp), %xmm4
	punpcklbw	%xmm7, %xmm4
	movdqa	%xmm4, %xmm5
	punpckhwd	%xmm7, %xmm5
	cvtdq2pd	%xmm5, %xmm6
	mulpd	%xmm3, %xmm6
	pshufd	$238, %xmm5, %xmm3
	cvtdq2pd	%xmm3, %xmm3
	mulpd	%xmm0, %xmm3
	punpcklwd	%xmm7, %xmm4
	cvtdq2pd	%xmm4, %xmm0
	mulpd	%xmm2, %xmm0
	pshufd	$238, %xmm4, %xmm2
	cvtdq2pd	%xmm2, %xmm2
	cvtpd2ps	%xmm6, %xmm4
	cvtpd2ps	%xmm3, %xmm3
	mulpd	%xmm1, %xmm2
	unpcklpd	%xmm3, %xmm4
	cvtpd2ps	%xmm0, %xmm0
	cvtpd2ps	%xmm2, %xmm1
	unpcklpd	%xmm1, %xmm0
	movaps	.LCPI0_3(%rip), %xmm1
	addps	%xmm1, %xmm0
	addps	%xmm1, %xmm4
	cvtps2pd	%xmm4, %xmm1
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm2
	cvtps2pd	%xmm0, %xmm3
	movups	(%r12,%rbp,2), %xmm4
	movaps	%xmm4, 96(%rsp)
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm0
	movapd	.LCPI0_4(%rip), %xmm4
	minpd	%xmm4, %xmm3
	minpd	%xmm4, %xmm0
	minpd	%xmm4, %xmm1
	minpd	%xmm4, %xmm2
	cmpltpd	%xmm2, %xmm7
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm1, %xmm4
	movapd	%xmm4, %xmm6
	pxor	%xmm5, %xmm5
	cmpltpd	%xmm0, %xmm5
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm3, %xmm4
	andpd	%xmm3, %xmm4
	movapd	%xmm4, 64(%rsp)
	andpd	%xmm0, %xmm5
	movapd	%xmm5, 32(%rsp)
	andpd	%xmm1, %xmm6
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
	movaps	64(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 32(%rsp)
	pshufd	$238, 64(%rsp), %xmm0
	callq	floor@PLT
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	cvttpd2dq	16(%rsp), %xmm1
	cvttpd2dq	48(%rsp), %xmm2
	unpcklpd	%xmm2, %xmm1
	pslld	$16, %xmm1
	psrad	$16, %xmm1
	pslld	$16, %xmm0
	psrad	$16, %xmm0
	packssdw	%xmm1, %xmm0
	paddw	96(%rsp), %xmm0
	movdqu	%xmm0, (%r12,%rbp,2)
	addq	$8, %rbp
	cmpq	%rbp, %r13
	jne	.LBB0_13
	jmp	.LBB0_14
.LBB0_6:
	cmpq	%r13, %r14
	je	.LBB0_15
.LBB0_7:
	movzbl	(%r15,%r13), %eax
	xorps	%xmm0, %xmm0
	cvtsi2sd	%eax, %xmm0
	mulsd	.LCPI0_5(%rip), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	movss	.LCPI0_6(%rip), %xmm1
	subss	%xmm0, %xmm1
	xorps	.LCPI0_2(%rip), %xmm0
	movaps	112(%rsp), %xmm2
	mulss	%xmm1, %xmm2
	minss	%xmm1, %xmm2
	maxss	%xmm0, %xmm2
	xorps	%xmm0, %xmm0
	cvtss2sd	%xmm2, %xmm0
	movzbl	(%rbx,%r13), %eax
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
	cvttsd2si	%xmm0, %eax
	addw	%ax, (%r12,%r13,2)
	incq	%r13
	jmp	.LBB0_6
.LBB0_11:
	movzbl	(%r15,%r13), %eax
	xorps	%xmm0, %xmm0
	cvtsi2sd	%eax, %xmm0
	mulsd	.LCPI0_5(%rip), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	movss	.LCPI0_6(%rip), %xmm1
	subss	%xmm0, %xmm1
	xorps	.LCPI0_2(%rip), %xmm0
	movaps	112(%rsp), %xmm2
	minss	%xmm1, %xmm2
	maxss	%xmm0, %xmm2
	xorps	%xmm0, %xmm0
	cvtss2sd	%xmm2, %xmm0
	movzbl	(%rbx,%r13), %eax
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
	cvttsd2si	%xmm0, %eax
	addw	%ax, (%r12,%r13,2)
	incq	%r13
.LBB0_14:
	cmpq	%r13, %r14
	jne	.LBB0_11
.LBB0_15:
	addq	$136, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_scadd_any, .Lfunc_end0-ouro_scadd_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
