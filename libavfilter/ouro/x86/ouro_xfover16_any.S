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
	.globl	ouro_xfover16_any
	.p2align	4
	.type	ouro_xfover16_any,@function
ouro_xfover16_any:
	testq	%rsi, %rsi
	je	.LBB0_9
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$264, %rsp
	movq	%r8, %rbx
	movq	%rdx, %r14
	movq	%rsi, %r15
	movq	%rdi, %r12
	movq	352(%rsp), %rbp
	movq	320(%rsp), %rcx
	movq	336(%rsp), %rax
	movss	8(%rax), %xmm2
	cvtps2pd	(%rax), %xmm0
	movss	20(%rax), %xmm3
	cvtps2pd	12(%rax), %xmm1
	cmpq	$8, %rsi
	movdqa	%xmm0, 112(%rsp)
	movapd	%xmm1, 96(%rsp)
	jae	.LBB0_3
	xorl	%r13d, %r13d
	movdqa	%xmm0, %xmm4
	movapd	%xmm1, %xmm5
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %r13
	andq	%r15, %r13
	movapd	%xmm1, %xmm4
	unpcklpd	%xmm1, %xmm4
	movapd	%xmm4, 240(%rsp)
	movdqa	%xmm0, %xmm4
	punpcklqdq	%xmm0, %xmm4
	movdqa	%xmm4, 224(%rsp)
	unpckhpd	%xmm1, %xmm1
	movapd	%xmm1, 208(%rsp)
	punpckhqdq	%xmm0, %xmm0
	movdqa	%xmm0, 192(%rsp)
	movaps	%xmm3, 144(%rsp)
	shufps	$0, %xmm3, %xmm3
	movaps	%xmm3, 176(%rsp)
	movaps	%xmm2, 48(%rsp)
	shufps	$0, %xmm2, %xmm2
	movaps	%xmm2, 160(%rsp)
	leaq	(%r15,%r15), %rax
	movabsq	$562949953421296, %rdx
	andq	%rax, %rdx
	movq	%rdx, 88(%rsp)
	xorl	%ebp, %ebp
	.p2align	4
.LBB0_4:
	movdqu	(%r12,%rbp), %xmm2
	movdqa	%xmm2, %xmm1
	pxor	%xmm10, %xmm10
	punpckhwd	%xmm10, %xmm1
	cvtdq2pd	%xmm1, %xmm0
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm3
	punpcklwd	%xmm10, %xmm2
	cvtdq2pd	%xmm2, %xmm1
	pshufd	$238, %xmm2, %xmm2
	cvtdq2pd	%xmm2, %xmm2
	movdqu	(%rbx,%rbp), %xmm4
	movdqa	%xmm4, %xmm5
	punpckhwd	%xmm10, %xmm5
	cvtdq2pd	%xmm5, %xmm6
	pshufd	$238, %xmm5, %xmm5
	cvtdq2pd	%xmm5, %xmm5
	punpcklwd	%xmm10, %xmm4
	cvtdq2pd	%xmm4, %xmm7
	pshufd	$238, %xmm4, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	movapd	240(%rsp), %xmm8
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
	movapd	224(%rsp), %xmm4
	mulpd	%xmm4, %xmm2
	mulpd	%xmm4, %xmm3
	mulpd	%xmm4, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	cvtpd2ps	%xmm3, %xmm3
	mulpd	%xmm4, %xmm1
	unpcklpd	%xmm3, %xmm0
	cvtpd2ps	%xmm1, %xmm1
	addps	%xmm6, %xmm0
	cvtpd2ps	%xmm2, %xmm6
	movdqu	(%rcx,%rbp), %xmm2
	movdqa	%xmm2, %xmm4
	punpckhwd	%xmm10, %xmm4
	cvtdq2pd	%xmm4, %xmm3
	pshufd	$238, %xmm4, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	movdqu	(%r14,%rbp), %xmm7
	movdqa	%xmm7, %xmm8
	punpckhwd	%xmm10, %xmm8
	cvtdq2pd	%xmm8, %xmm9
	unpcklpd	%xmm6, %xmm1
	pshufd	$238, %xmm8, %xmm6
	cvtdq2pd	%xmm6, %xmm6
	addps	%xmm5, %xmm1
	punpcklwd	%xmm10, %xmm7
	movapd	208(%rsp), %xmm8
	mulpd	%xmm8, %xmm6
	mulpd	%xmm8, %xmm9
	cvtpd2ps	%xmm9, %xmm5
	cvtpd2ps	%xmm6, %xmm6
	unpcklpd	%xmm6, %xmm5
	cvtdq2pd	%xmm7, %xmm6
	pshufd	$238, %xmm7, %xmm7
	cvtdq2pd	%xmm7, %xmm7
	mulpd	%xmm8, %xmm7
	mulpd	%xmm8, %xmm6
	cvtpd2ps	%xmm6, %xmm6
	cvtpd2ps	%xmm7, %xmm7
	unpcklpd	%xmm7, %xmm6
	punpcklwd	%xmm10, %xmm2
	movapd	192(%rsp), %xmm7
	mulpd	%xmm7, %xmm4
	mulpd	%xmm7, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm4, %xmm4
	unpcklpd	%xmm4, %xmm3
	cvtdq2pd	%xmm2, %xmm4
	pshufd	$238, %xmm2, %xmm2
	cvtdq2pd	%xmm2, %xmm2
	mulpd	%xmm7, %xmm2
	mulpd	%xmm7, %xmm4
	cvtpd2ps	%xmm4, %xmm4
	cvtpd2ps	%xmm2, %xmm2
	addps	%xmm5, %xmm3
	unpcklpd	%xmm2, %xmm4
	addps	%xmm6, %xmm4
	movaps	176(%rsp), %xmm2
	mulps	%xmm2, %xmm3
	mulps	%xmm2, %xmm4
	movaps	160(%rsp), %xmm2
	mulps	%xmm2, %xmm0
	addps	%xmm3, %xmm0
	mulps	%xmm2, %xmm1
	addps	%xmm4, %xmm1
	cvtps2pd	%xmm0, %xmm2
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm5
	cvtps2pd	%xmm1, %xmm3
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	movapd	.LCPI0_0(%rip), %xmm4
	minpd	%xmm4, %xmm3
	minpd	%xmm4, %xmm1
	minpd	%xmm4, %xmm2
	minpd	%xmm4, %xmm5
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm3, %xmm4
	andpd	%xmm3, %xmm4
	movapd	%xmm4, 128(%rsp)
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm1, %xmm3
	andpd	%xmm1, %xmm3
	movapd	%xmm3, 32(%rsp)
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm2, %xmm1
	andpd	%xmm2, %xmm1
	movapd	%xmm1, (%rsp)
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm5, %xmm0
	andpd	%xmm5, %xmm0
	movapd	%xmm0, 16(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 64(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	64(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 64(%rsp)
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
	movaps	128(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 32(%rsp)
	pshufd	$238, 128(%rsp), %xmm0
	callq	floor@PLT
	movq	320(%rsp), %rcx
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	(%rsp), %xmm1
	cvttpd2dq	16(%rsp), %xmm2
	unpcklpd	%xmm1, %xmm0
	cvttpd2dq	64(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm2
	pslld	$16, %xmm2
	psrad	$16, %xmm2
	pslld	$16, %xmm0
	psrad	$16, %xmm0
	packssdw	%xmm2, %xmm0
	movq	352(%rsp), %rax
	movdqu	%xmm0, (%rax,%rbp)
	addq	$16, %rbp
	cmpq	%rbp, 88(%rsp)
	jne	.LBB0_4
	cmpq	%r13, %r15
	movq	352(%rsp), %rbp
	movaps	48(%rsp), %xmm2
	movdqa	112(%rsp), %xmm4
	movapd	96(%rsp), %xmm5
	movaps	144(%rsp), %xmm3
	je	.LBB0_8
.LBB0_6:
	unpcklps	%xmm3, %xmm2
	movaps	%xmm2, 48(%rsp)
	.p2align	4
.LBB0_7:
	movzwl	(%r12,%r13,2), %eax
	movd	%eax, %xmm0
	pinsrw	$1, (%rcx,%r13,2), %xmm0
	xorps	%xmm3, %xmm3
	punpcklwd	%xmm3, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movzwl	(%rbx,%r13,2), %eax
	movd	%eax, %xmm1
	pinsrw	$1, (%r14,%r13,2), %xmm1
	punpcklwd	%xmm3, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	mulpd	%xmm5, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	mulpd	%xmm4, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	addps	%xmm1, %xmm0
	mulps	%xmm2, %xmm0
	movaps	%xmm0, %xmm1
	shufps	$85, %xmm0, %xmm1
	addss	%xmm0, %xmm1
	xorps	%xmm0, %xmm0
	cvtss2sd	%xmm1, %xmm0
	minsd	.LCPI0_1(%rip), %xmm0
	xorps	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	callq	floor@PLT
	movapd	96(%rsp), %xmm5
	movapd	112(%rsp), %xmm4
	movaps	48(%rsp), %xmm2
	movq	320(%rsp), %rcx
	cvttsd2si	%xmm0, %eax
	movw	%ax, (%rbp,%r13,2)
	incq	%r13
	cmpq	%r13, %r15
	jne	.LBB0_7
.LBB0_8:
	addq	$264, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_9:
	retq
.Lfunc_end0:
	.size	ouro_xfover16_any, .Lfunc_end0-ouro_xfover16_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
