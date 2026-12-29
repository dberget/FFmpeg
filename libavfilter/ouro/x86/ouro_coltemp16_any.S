/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	0x34000000
	.long	0x34000000
	.long	0x34000000
	.long	0x34000000
.LCPI0_1:
	.quad	0x40efffe000000000
	.quad	0x40efffe000000000
.LCPI0_2:
	.long	0x34000000
	.long	0x34000000
	.zero	4
	.zero	4
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_3:
	.quad	0x40efffe000000000
	.text
	.globl	ouro_coltemp16_any
	.p2align	4
	.type	ouro_coltemp16_any,@function
ouro_coltemp16_any:
	testq	%rsi, %rsi
	je	.LBB0_12
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$488, %rsp
	movq	%rdx, %r14
	movq	%rsi, %r15
	movq	%rdi, %r12
	movq	544(%rsp), %rax
	cvtps2pd	(%rax), %xmm1
	movss	8(%rax), %xmm0
	movss	12(%rax), %xmm6
	cvtss2sd	%xmm0, %xmm0
	movss	16(%rax), %xmm2
	movss	20(%rax), %xmm3
	cvtss2sd	%xmm3, %xmm4
	cmpq	$8, %rsi
	movaps	%xmm6, 288(%rsp)
	movaps	%xmm2, 320(%rsp)
	movaps	%xmm3, 304(%rsp)
	movq	%r8, 184(%rsp)
	movdqa	%xmm1, 416(%rsp)
	movaps	%xmm0, 400(%rsp)
	movaps	%xmm4, 272(%rsp)
	jae	.LBB0_3
	xorl	%ebp, %ebp
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %rbp
	andq	%r15, %rbp
	movdqa	%xmm1, %xmm5
	punpcklqdq	%xmm1, %xmm5
	movdqa	%xmm5, 384(%rsp)
	shufps	$0, %xmm6, %xmm6
	movaps	%xmm6, 368(%rsp)
	punpckhqdq	%xmm1, %xmm1
	movdqa	%xmm1, 352(%rsp)
	movlhps	%xmm0, %xmm0
	movaps	%xmm0, 336(%rsp)
	shufps	$0, %xmm2, %xmm2
	movaps	%xmm2, 160(%rsp)
	shufps	$0, %xmm3, %xmm3
	movaps	%xmm3, 144(%rsp)
	movlhps	%xmm4, %xmm4
	movaps	%xmm4, 256(%rsp)
	leaq	(%r15,%r15), %rax
	movabsq	$562949953421296, %rbx
	andq	%rax, %rbx
	xorl	%r13d, %r13d
	.p2align	4
.LBB0_4:
	movdqu	(%r12,%r13), %xmm0
	movdqa	%xmm0, %xmm1
	xorps	%xmm4, %xmm4
	punpckhwd	%xmm4, %xmm1
	cvtdq2pd	%xmm1, %xmm7
	movapd	%xmm7, 16(%rsp)
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm10
	movapd	%xmm10, (%rsp)
	punpcklwd	%xmm4, %xmm0
	cvtdq2pd	%xmm0, %xmm14
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm15
	movdqu	(%r14,%r13), %xmm0
	movdqa	%xmm0, %xmm1
	punpckhwd	%xmm4, %xmm1
	cvtdq2pd	%xmm1, %xmm9
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm11
	punpcklwd	%xmm4, %xmm0
	cvtdq2pd	%xmm0, %xmm13
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm6
	movdqu	(%r8,%r13), %xmm12
	movdqa	%xmm12, %xmm0
	punpcklwd	%xmm4, %xmm0
	cvtdq2pd	%xmm0, %xmm8
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm5
	movapd	384(%rsp), %xmm3
	movapd	%xmm3, %xmm0
	mulpd	%xmm15, %xmm0
	movapd	%xmm15, 128(%rsp)
	movapd	%xmm3, %xmm1
	mulpd	%xmm14, %xmm1
	movapd	%xmm14, 96(%rsp)
	movapd	%xmm3, %xmm2
	mulpd	%xmm10, %xmm2
	mulpd	%xmm7, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm2, %xmm3
	unpcklpd	%xmm0, %xmm1
	cvtps2pd	%xmm1, %xmm1
	cvtps2pd	%xmm3, %xmm3
	cvtps2pd	%xmm0, %xmm0
	cvtps2pd	%xmm2, %xmm2
	subpd	%xmm7, %xmm3
	subpd	%xmm10, %xmm2
	subpd	%xmm14, %xmm1
	subpd	%xmm15, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	cvtpd2ps	%xmm1, %xmm10
	cvtpd2ps	%xmm2, %xmm1
	unpcklpd	%xmm0, %xmm10
	cvtpd2ps	%xmm3, %xmm0
	unpcklpd	%xmm1, %xmm0
	movapd	%xmm0, 80(%rsp)
	movapd	352(%rsp), %xmm2
	movapd	%xmm2, %xmm0
	movapd	%xmm6, 48(%rsp)
	mulpd	%xmm6, %xmm0
	movapd	%xmm2, %xmm1
	movapd	%xmm13, 64(%rsp)
	mulpd	%xmm13, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm0, %xmm0
	movapd	%xmm2, %xmm3
	unpcklpd	%xmm0, %xmm1
	cvtps2pd	%xmm1, %xmm1
	cvtps2pd	%xmm0, %xmm0
	subpd	%xmm13, %xmm1
	subpd	%xmm6, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	cvtpd2ps	%xmm1, %xmm15
	mulpd	%xmm11, %xmm3
	unpcklpd	%xmm0, %xmm15
	movapd	%xmm2, %xmm0
	mulpd	%xmm9, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	cvtpd2ps	%xmm3, %xmm1
	punpckhwd	%xmm4, %xmm12
	unpcklpd	%xmm1, %xmm0
	cvtps2pd	%xmm0, %xmm0
	cvtps2pd	%xmm1, %xmm1
	subpd	%xmm9, %xmm0
	movapd	%xmm9, 464(%rsp)
	subpd	%xmm11, %xmm1
	movapd	%xmm11, 432(%rsp)
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm0, %xmm14
	unpcklpd	%xmm1, %xmm14
	cvtdq2pd	%xmm12, %xmm13
	pshufd	$238, %xmm12, %xmm0
	cvtdq2pd	%xmm0, %xmm12
	movapd	336(%rsp), %xmm4
	movapd	%xmm4, %xmm0
	mulpd	%xmm12, %xmm0
	movapd	%xmm4, %xmm1
	mulpd	%xmm13, %xmm1
	movapd	%xmm4, %xmm3
	movapd	%xmm5, 112(%rsp)
	mulpd	%xmm5, %xmm3
	mulpd	%xmm8, %xmm4
	cvtpd2ps	%xmm4, %xmm4
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm1, %xmm1
	unpcklpd	%xmm3, %xmm4
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm1
	cvtps2pd	%xmm1, %xmm1
	cvtps2pd	%xmm4, %xmm4
	cvtps2pd	%xmm0, %xmm0
	cvtps2pd	%xmm3, %xmm3
	subpd	%xmm8, %xmm4
	movapd	%xmm8, 224(%rsp)
	subpd	%xmm5, %xmm3
	movapd	%xmm13, 32(%rsp)
	subpd	%xmm13, %xmm1
	subpd	%xmm12, %xmm0
	movapd	%xmm12, 208(%rsp)
	cvtpd2ps	%xmm0, %xmm5
	cvtpd2ps	%xmm1, %xmm2
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm4, %xmm7
	unpcklpd	%xmm5, %xmm2
	unpcklpd	%xmm3, %xmm7
	movapd	%xmm9, %xmm3
	maxpd	16(%rsp), %xmm3
	maxpd	%xmm3, %xmm13
	movapd	%xmm11, %xmm3
	maxpd	(%rsp), %xmm3
	maxpd	%xmm3, %xmm12
	movapd	64(%rsp), %xmm5
	movapd	%xmm5, %xmm3
	movapd	96(%rsp), %xmm0
	maxpd	%xmm0, %xmm3
	movapd	%xmm8, %xmm11
	maxpd	%xmm3, %xmm11
	movaps	368(%rsp), %xmm4
	mulps	%xmm4, %xmm10
	movapd	48(%rsp), %xmm6
	movapd	%xmm6, %xmm3
	movapd	128(%rsp), %xmm8
	maxpd	%xmm8, %xmm3
	cvtps2pd	%xmm10, %xmm9
	movapd	112(%rsp), %xmm1
	maxpd	%xmm3, %xmm1
	movapd	%xmm1, 240(%rsp)
	movhlps	%xmm10, %xmm10
	cvtps2pd	%xmm10, %xmm10
	addpd	%xmm8, %xmm10
	mulps	%xmm4, %xmm15
	cvtps2pd	%xmm15, %xmm1
	movhlps	%xmm15, %xmm15
	cvtps2pd	%xmm15, %xmm15
	addpd	%xmm6, %xmm15
	minpd	%xmm8, %xmm6
	movapd	%xmm6, 48(%rsp)
	movaps	80(%rsp), %xmm3
	mulps	%xmm4, %xmm3
	cvtps2pd	%xmm3, %xmm8
	movhlps	%xmm3, %xmm3
	cvtps2pd	%xmm3, %xmm6
	addpd	%xmm0, %xmm9
	movapd	%xmm9, 448(%rsp)
	mulps	%xmm4, %xmm14
	addpd	%xmm5, %xmm1
	movapd	%xmm1, 192(%rsp)
	cvtps2pd	%xmm14, %xmm9
	minpd	%xmm0, %xmm5
	movapd	%xmm5, 64(%rsp)
	movhlps	%xmm14, %xmm14
	cvtps2pd	%xmm14, %xmm3
	movapd	(%rsp), %xmm0
	addpd	%xmm0, %xmm6
	movapd	432(%rsp), %xmm14
	addpd	%xmm14, %xmm3
	movapd	%xmm3, 80(%rsp)
	minpd	%xmm0, %xmm14
	movapd	%xmm14, %xmm0
	movapd	16(%rsp), %xmm14
	addpd	%xmm14, %xmm8
	movapd	464(%rsp), %xmm3
	addpd	%xmm3, %xmm9
	mulps	%xmm4, %xmm2
	cvtps2pd	%xmm2, %xmm5
	minpd	%xmm14, %xmm3
	movapd	32(%rsp), %xmm1
	addpd	%xmm1, %xmm5
	movapd	%xmm5, (%rsp)
	minpd	%xmm3, %xmm1
	addpd	%xmm13, %xmm1
	movapd	%xmm1, 32(%rsp)
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm3
	movapd	208(%rsp), %xmm2
	addpd	%xmm2, %xmm3
	movapd	%xmm3, 128(%rsp)
	minpd	%xmm0, %xmm2
	mulps	%xmm4, %xmm7
	cvtps2pd	%xmm7, %xmm0
	addpd	%xmm12, %xmm2
	movapd	%xmm2, %xmm3
	movapd	224(%rsp), %xmm1
	addpd	%xmm1, %xmm0
	movapd	%xmm0, 96(%rsp)
	minpd	64(%rsp), %xmm1
	addpd	%xmm11, %xmm1
	movapd	%xmm1, %xmm13
	movhlps	%xmm7, %xmm7
	cvtps2pd	%xmm7, %xmm1
	movapd	112(%rsp), %xmm0
	addpd	%xmm0, %xmm1
	minpd	48(%rsp), %xmm0
	addpd	240(%rsp), %xmm0
	cvtpd2ps	448(%rsp), %xmm14
	cvtpd2ps	%xmm10, %xmm5
	cvtpd2ps	%xmm8, %xmm12
	unpcklpd	%xmm5, %xmm14
	cvtpd2ps	%xmm6, %xmm2
	unpcklpd	%xmm2, %xmm12
	cvtps2pd	%xmm2, %xmm2
	movaps	%xmm2, 16(%rsp)
	cvtps2pd	%xmm5, %xmm7
	movaps	%xmm7, 208(%rsp)
	cvtpd2ps	192(%rsp), %xmm4
	cvtpd2ps	%xmm15, %xmm2
	cvtpd2ps	%xmm9, %xmm5
	cvtpd2ps	32(%rsp), %xmm6
	unpcklpd	%xmm2, %xmm4
	cvtpd2ps	%xmm3, %xmm3
	unpcklpd	%xmm3, %xmm6
	movapd	%xmm6, 64(%rsp)
	cvtpd2ps	%xmm13, %xmm6
	cvtpd2ps	%xmm0, %xmm3
	unpcklpd	%xmm3, %xmm6
	movapd	%xmm6, 48(%rsp)
	movapd	%xmm14, %xmm15
	movapd	%xmm4, 112(%rsp)
	cmpltps	%xmm4, %xmm15
	movaps	%xmm15, %xmm10
	unpcklps	%xmm15, %xmm15
	cvtps2pd	%xmm4, %xmm8
	movaps	%xmm8, %xmm3
	andps	%xmm15, %xmm3
	cvtps2pd	%xmm14, %xmm0
	movaps	%xmm0, 32(%rsp)
	andnps	%xmm0, %xmm15
	orps	%xmm3, %xmm15
	cvtpd2ps	80(%rsp), %xmm3
	unpcklpd	%xmm3, %xmm5
	cvtps2pd	%xmm3, %xmm4
	cvtps2pd	%xmm2, %xmm11
	unpckhps	%xmm10, %xmm10
	movaps	%xmm11, %xmm2
	andps	%xmm10, %xmm2
	andnps	%xmm7, %xmm10
	orps	%xmm2, %xmm10
	movapd	%xmm12, %xmm7
	movapd	%xmm5, 80(%rsp)
	cmpltps	%xmm5, %xmm7
	movaps	%xmm7, %xmm3
	unpcklps	%xmm7, %xmm7
	cvtps2pd	%xmm5, %xmm13
	movaps	%xmm13, %xmm2
	andps	%xmm7, %xmm2
	cvtps2pd	%xmm12, %xmm0
	movaps	%xmm0, 192(%rsp)
	andnps	%xmm0, %xmm7
	orps	%xmm2, %xmm7
	unpckhps	%xmm3, %xmm3
	movaps	%xmm4, %xmm2
	andps	%xmm3, %xmm2
	andnps	16(%rsp), %xmm3
	orps	%xmm2, %xmm3
	cvtpd2ps	(%rsp), %xmm6
	cvtpd2ps	128(%rsp), %xmm2
	cvtpd2ps	96(%rsp), %xmm0
	unpcklpd	%xmm2, %xmm6
	movapd	%xmm6, 240(%rsp)
	cvtps2pd	%xmm2, %xmm5
	movapd	%xmm5, %xmm2
	maxpd	%xmm3, %xmm2
	cvtps2pd	%xmm6, %xmm6
	movapd	%xmm6, %xmm3
	maxpd	%xmm7, %xmm3
	cvtpd2ps	%xmm1, %xmm1
	unpcklpd	%xmm1, %xmm0
	movapd	%xmm0, 224(%rsp)
	cvtps2pd	%xmm1, %xmm7
	movapd	%xmm7, %xmm1
	maxpd	%xmm10, %xmm1
	cvtps2pd	%xmm0, %xmm9
	movapd	%xmm9, %xmm10
	maxpd	%xmm15, %xmm10
	movaps	112(%rsp), %xmm15
	cmpltps	%xmm14, %xmm15
	movaps	%xmm15, %xmm0
	unpcklps	%xmm15, %xmm15
	andps	%xmm15, %xmm8
	andnps	32(%rsp), %xmm15
	orps	%xmm8, %xmm15
	unpckhps	%xmm0, %xmm0
	andps	%xmm0, %xmm11
	andnps	208(%rsp), %xmm0
	orps	%xmm11, %xmm0
	movaps	80(%rsp), %xmm8
	cmpltps	%xmm12, %xmm8
	movaps	%xmm8, %xmm11
	unpcklps	%xmm8, %xmm8
	andps	%xmm8, %xmm13
	andnps	192(%rsp), %xmm8
	orps	%xmm13, %xmm8
	unpckhps	%xmm11, %xmm11
	andps	%xmm11, %xmm4
	andnps	16(%rsp), %xmm11
	orps	%xmm4, %xmm11
	minpd	%xmm11, %xmm5
	addpd	%xmm2, %xmm5
	minpd	%xmm8, %xmm6
	addpd	%xmm3, %xmm6
	minpd	%xmm0, %xmm7
	addpd	%xmm1, %xmm7
	minpd	%xmm15, %xmm9
	addpd	%xmm10, %xmm9
	movaps	.LCPI0_0(%rip), %xmm4
	movaps	48(%rsp), %xmm8
	addps	%xmm4, %xmm8
	movaps	64(%rsp), %xmm10
	addps	%xmm4, %xmm10
	cvtpd2ps	%xmm5, %xmm0
	cvtpd2ps	%xmm6, %xmm1
	cvtpd2ps	%xmm7, %xmm2
	cvtpd2ps	%xmm9, %xmm3
	unpcklpd	%xmm0, %xmm1
	unpcklpd	%xmm2, %xmm3
	addps	%xmm4, %xmm3
	divps	%xmm3, %xmm8
	movaps	%xmm8, 48(%rsp)
	addps	%xmm4, %xmm1
	movaps	%xmm10, %xmm0
	divps	%xmm1, %xmm0
	movaps	%xmm0, 64(%rsp)
	movaps	%xmm8, %xmm1
	mulps	%xmm14, %xmm1
	movaps	%xmm0, %xmm8
	mulps	%xmm12, %xmm8
	subps	%xmm12, %xmm8
	subps	%xmm14, %xmm1
	movaps	160(%rsp), %xmm2
	mulps	%xmm2, %xmm1
	mulps	%xmm2, %xmm8
	addps	%xmm12, %xmm8
	addps	%xmm14, %xmm1
	movaps	%xmm1, %xmm3
	movaps	%xmm8, %xmm4
	cvtps2pd	%xmm8, %xmm5
	movaps	144(%rsp), %xmm7
	cmpltps	%xmm7, %xmm8
	movaps	%xmm8, %xmm2
	unpcklps	%xmm8, %xmm8
	andps	%xmm8, %xmm5
	movaps	256(%rsp), %xmm6
	andnps	%xmm6, %xmm8
	orps	%xmm5, %xmm8
	cvtps2pd	%xmm1, %xmm5
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm4
	cmpltps	%xmm7, %xmm1
	unpckhps	%xmm2, %xmm2
	andps	%xmm2, %xmm4
	andnps	%xmm6, %xmm2
	orps	%xmm4, %xmm2
	movaps	%xmm1, %xmm4
	unpcklps	%xmm1, %xmm1
	andps	%xmm1, %xmm5
	andnps	%xmm6, %xmm1
	orps	%xmm5, %xmm1
	movhlps	%xmm3, %xmm3
	cvtps2pd	%xmm3, %xmm3
	unpckhps	%xmm4, %xmm4
	andps	%xmm4, %xmm3
	andnps	%xmm6, %xmm4
	orps	%xmm3, %xmm4
	movapd	.LCPI0_1(%rip), %xmm3
	minpd	%xmm3, %xmm4
	minpd	%xmm3, %xmm1
	minpd	%xmm3, %xmm2
	minpd	%xmm3, %xmm8
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm4, %xmm3
	andpd	%xmm4, %xmm3
	movapd	%xmm3, 128(%rsp)
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm1, %xmm3
	andpd	%xmm1, %xmm3
	movapd	%xmm3, 96(%rsp)
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm2, %xmm1
	andpd	%xmm2, %xmm1
	movapd	%xmm1, (%rsp)
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm8, %xmm0
	andpd	%xmm8, %xmm0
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
	movaps	128(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 96(%rsp)
	pshufd	$238, 128(%rsp), %xmm0
	callq	floor@PLT
	movdqa	96(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	(%rsp), %xmm1
	cvttpd2dq	16(%rsp), %xmm2
	unpcklpd	%xmm0, %xmm1
	cvttpd2dq	32(%rsp), %xmm0
	unpcklpd	%xmm2, %xmm0
	pslld	$16, %xmm0
	psrad	$16, %xmm0
	pslld	$16, %xmm1
	psrad	$16, %xmm1
	packssdw	%xmm0, %xmm1
	movdqu	%xmm1, (%r12,%r13)
	movaps	48(%rsp), %xmm1
	movaps	112(%rsp), %xmm4
	mulps	%xmm4, %xmm1
	movaps	64(%rsp), %xmm9
	movaps	80(%rsp), %xmm2
	mulps	%xmm2, %xmm9
	subps	%xmm2, %xmm9
	subps	%xmm4, %xmm1
	movaps	160(%rsp), %xmm3
	mulps	%xmm3, %xmm1
	mulps	%xmm3, %xmm9
	addps	%xmm2, %xmm9
	addps	%xmm4, %xmm1
	movaps	%xmm1, %xmm2
	unpckhpd	%xmm1, %xmm2
	cvtps2pd	%xmm2, %xmm4
	cvtps2pd	%xmm1, %xmm5
	movaps	%xmm9, %xmm2
	unpckhpd	%xmm9, %xmm2
	cvtps2pd	%xmm2, %xmm6
	cvtps2pd	%xmm9, %xmm7
	movaps	144(%rsp), %xmm3
	cmpltps	%xmm3, %xmm1
	movaps	%xmm1, %xmm2
	unpckhps	%xmm1, %xmm2
	unpcklps	%xmm1, %xmm1
	cmpltps	%xmm3, %xmm9
	movaps	%xmm9, %xmm3
	unpckhps	%xmm9, %xmm3
	unpcklps	%xmm9, %xmm9
	andps	%xmm9, %xmm7
	movaps	256(%rsp), %xmm8
	andnps	%xmm8, %xmm9
	orps	%xmm7, %xmm9
	andps	%xmm3, %xmm6
	andnps	%xmm8, %xmm3
	orps	%xmm6, %xmm3
	andps	%xmm1, %xmm5
	andnps	%xmm8, %xmm1
	orps	%xmm5, %xmm1
	andps	%xmm2, %xmm4
	andnps	%xmm8, %xmm2
	orps	%xmm4, %xmm2
	movapd	.LCPI0_1(%rip), %xmm4
	minpd	%xmm4, %xmm2
	minpd	%xmm4, %xmm1
	minpd	%xmm4, %xmm3
	minpd	%xmm4, %xmm9
	pxor	%xmm0, %xmm0
	cmpltpd	%xmm9, %xmm0
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm3, %xmm4
	movapd	%xmm4, %xmm6
	xorps	%xmm5, %xmm5
	cmpltpd	%xmm1, %xmm5
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm2, %xmm4
	andpd	%xmm2, %xmm4
	movapd	%xmm4, 112(%rsp)
	andpd	%xmm1, %xmm5
	movapd	%xmm5, 80(%rsp)
	andpd	%xmm3, %xmm6
	movapd	%xmm6, (%rsp)
	andpd	%xmm9, %xmm0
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
	movaps	80(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 80(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	112(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 80(%rsp)
	pshufd	$238, 112(%rsp), %xmm0
	callq	floor@PLT
	movdqa	80(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	(%rsp), %xmm1
	cvttpd2dq	16(%rsp), %xmm2
	cvttpd2dq	32(%rsp), %xmm3
	unpcklpd	%xmm0, %xmm1
	unpcklpd	%xmm2, %xmm3
	pslld	$16, %xmm3
	psrad	$16, %xmm3
	pslld	$16, %xmm1
	psrad	$16, %xmm1
	packssdw	%xmm3, %xmm1
	movdqu	%xmm1, (%r14,%r13)
	movaps	48(%rsp), %xmm1
	movaps	224(%rsp), %xmm2
	mulps	%xmm2, %xmm1
	movaps	64(%rsp), %xmm6
	movaps	240(%rsp), %xmm0
	mulps	%xmm0, %xmm6
	subps	%xmm0, %xmm6
	subps	%xmm2, %xmm1
	movaps	160(%rsp), %xmm3
	mulps	%xmm3, %xmm1
	mulps	%xmm3, %xmm6
	addps	%xmm0, %xmm6
	addps	%xmm2, %xmm1
	movaps	%xmm1, %xmm0
	unpckhpd	%xmm1, %xmm0
	cvtps2pd	%xmm0, %xmm2
	cvtps2pd	%xmm1, %xmm3
	movaps	%xmm6, %xmm0
	unpckhpd	%xmm6, %xmm0
	cvtps2pd	%xmm0, %xmm4
	cvtps2pd	%xmm6, %xmm5
	movaps	144(%rsp), %xmm8
	cmpltps	%xmm8, %xmm1
	movaps	%xmm1, %xmm0
	unpckhps	%xmm1, %xmm0
	unpcklps	%xmm1, %xmm1
	movaps	%xmm1, %xmm7
	cmpltps	%xmm8, %xmm6
	movaps	%xmm6, %xmm1
	unpckhps	%xmm6, %xmm1
	unpcklps	%xmm6, %xmm6
	andps	%xmm6, %xmm5
	movaps	256(%rsp), %xmm8
	andnps	%xmm8, %xmm6
	orps	%xmm5, %xmm6
	andps	%xmm1, %xmm4
	andnps	%xmm8, %xmm1
	orps	%xmm4, %xmm1
	andps	%xmm7, %xmm3
	andnps	%xmm8, %xmm7
	orps	%xmm3, %xmm7
	andps	%xmm0, %xmm2
	andnps	%xmm8, %xmm0
	orps	%xmm2, %xmm0
	movapd	.LCPI0_1(%rip), %xmm2
	minpd	%xmm2, %xmm0
	minpd	%xmm2, %xmm7
	minpd	%xmm2, %xmm1
	minpd	%xmm2, %xmm6
	xorps	%xmm5, %xmm5
	cmpltpd	%xmm6, %xmm5
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	movapd	%xmm2, %xmm4
	xorps	%xmm3, %xmm3
	cmpltpd	%xmm7, %xmm3
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm0, %xmm2
	andpd	%xmm0, %xmm2
	movapd	%xmm2, 16(%rsp)
	andpd	%xmm7, %xmm3
	movapd	%xmm3, (%rsp)
	andpd	%xmm1, %xmm4
	movapd	%xmm4, 32(%rsp)
	movapd	%xmm5, %xmm0
	andpd	%xmm6, %xmm0
	movapd	%xmm0, 48(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 64(%rsp)
	pshufd	$238, 48(%rsp), %xmm0
	callq	floor@PLT
	movdqa	64(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 64(%rsp)
	movaps	32(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 48(%rsp)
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
	movq	184(%rsp), %r8
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	32(%rsp), %xmm1
	cvttpd2dq	48(%rsp), %xmm2
	unpcklpd	%xmm0, %xmm1
	cvttpd2dq	64(%rsp), %xmm0
	unpcklpd	%xmm2, %xmm0
	pslld	$16, %xmm0
	psrad	$16, %xmm0
	pslld	$16, %xmm1
	psrad	$16, %xmm1
	packssdw	%xmm0, %xmm1
	movdqu	%xmm1, (%r8,%r13)
	addq	$16, %r13
	cmpq	%r13, %rbx
	jne	.LBB0_4
	cmpq	%rbp, %r15
	movaps	288(%rsp), %xmm6
	jne	.LBB0_6
.LBB0_11:
	addq	$488, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_12:
	retq
.LBB0_6:
	movaps	%xmm6, %xmm0
	shufps	$0, %xmm6, %xmm0
	movaps	%xmm0, 16(%rsp)
	movaps	320(%rsp), %xmm0
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, (%rsp)
	movaps	304(%rsp), %xmm0
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, 160(%rsp)
	movapd	272(%rsp), %xmm0
	unpcklpd	%xmm0, %xmm0
	movapd	%xmm0, 144(%rsp)
	jmp	.LBB0_7
	.p2align	4
.LBB0_9:
	movaps	272(%rsp), %xmm0
.LBB0_10:
	movq	%rbx, %r15
	minsd	.LCPI0_3(%rip), %xmm0
	xorps	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	callq	floor@PLT
	cvttsd2si	%xmm0, %eax
	movq	184(%rsp), %r8
	movw	%ax, (%r8,%rbp,2)
	incq	%rbp
	cmpq	%rbp, %rbx
	movaps	288(%rsp), %xmm6
	je	.LBB0_11
.LBB0_7:
	movq	%r15, %rbx
	movzwl	(%r8,%rbp,2), %eax
	xorps	%xmm0, %xmm0
	cvtsi2sd	%eax, %xmm0
	movzwl	(%r12,%rbp,2), %eax
	movd	%eax, %xmm1
	pinsrw	$2, (%r14,%rbp,2), %xmm1
	cvtdq2pd	%xmm1, %xmm2
	movapd	416(%rsp), %xmm1
	mulpd	%xmm2, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	subpd	%xmm2, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	mulps	16(%rsp), %xmm1
	cvtps2pd	%xmm1, %xmm1
	addpd	%xmm2, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	xorps	%xmm4, %xmm4
	cvtss2sd	%xmm1, %xmm4
	movaps	%xmm1, %xmm3
	shufps	$85, %xmm1, %xmm3
	cvtss2sd	%xmm3, %xmm5
	movapd	400(%rsp), %xmm3
	mulsd	%xmm0, %xmm3
	cvtsd2ss	%xmm3, %xmm3
	cvtss2sd	%xmm3, %xmm3
	subsd	%xmm0, %xmm3
	cvtsd2ss	%xmm3, %xmm3
	mulss	%xmm6, %xmm3
	cvtss2sd	%xmm3, %xmm3
	movaps	%xmm1, %xmm6
	addsd	%xmm0, %xmm3
	cvtsd2ss	%xmm3, %xmm8
	movss	%xmm8, 64(%rsp)
	shufps	$225, %xmm1, %xmm6
	movapd	%xmm2, %xmm3
	shufpd	$1, %xmm2, %xmm3
	cmpltpd	%xmm2, %xmm3
	cmpltps	%xmm1, %xmm6
	movapd	%xmm2, %xmm7
	shufpd	$1, %xmm5, %xmm7
	movapd	%xmm3, %xmm5
	shufps	$94, %xmm6, %xmm5
	unpcklpd	%xmm4, %xmm2
	movapd	%xmm7, %xmm4
	andpd	%xmm5, %xmm4
	andnpd	%xmm2, %xmm5
	orpd	%xmm4, %xmm5
	xorps	%xmm4, %xmm4
	cvtss2sd	%xmm8, %xmm4
	unpcklpd	%xmm4, %xmm0
	movapd	%xmm0, %xmm4
	maxpd	%xmm5, %xmm4
	shufps	$4, %xmm6, %xmm3
	andpd	%xmm3, %xmm7
	andnpd	%xmm2, %xmm3
	orpd	%xmm7, %xmm3
	minpd	%xmm3, %xmm0
	addpd	%xmm4, %xmm0
	cvtpd2ps	%xmm0, %xmm2
	addps	.LCPI0_2(%rip), %xmm2
	movaps	%xmm2, %xmm0
	shufps	$85, %xmm2, %xmm0
	divss	%xmm0, %xmm2
	movaps	%xmm2, 48(%rsp)
	shufps	$0, %xmm2, %xmm2
	mulps	%xmm1, %xmm2
	subps	%xmm1, %xmm2
	mulps	(%rsp), %xmm2
	addps	%xmm1, %xmm2
	cvtps2pd	%xmm2, %xmm0
	cmpltps	160(%rsp), %xmm2
	unpcklps	%xmm2, %xmm2
	andps	%xmm2, %xmm0
	andnps	144(%rsp), %xmm2
	orps	%xmm0, %xmm2
	minpd	.LCPI0_1(%rip), %xmm2
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm2, %xmm0
	movapd	%xmm2, 32(%rsp)
	movmskpd	%xmm0, %r13d
	movapd	%xmm2, %xmm0
	callq	floor@PLT
	cvttsd2si	%xmm0, %eax
	testb	$1, %r13b
	movl	$0, %r15d
	cmovel	%r15d, %eax
	movw	%ax, (%r12,%rbp,2)
	movapd	32(%rsp), %xmm0
	unpckhpd	%xmm0, %xmm0
	callq	floor@PLT
	cvttsd2si	%xmm0, %eax
	testb	$2, %r13b
	cmovel	%r15d, %eax
	movw	%ax, (%r14,%rbp,2)
	movss	64(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	mulss	%xmm0, %xmm1
	subss	%xmm0, %xmm1
	mulss	320(%rsp), %xmm1
	addss	%xmm0, %xmm1
	movaps	304(%rsp), %xmm0
	ucomiss	%xmm1, %xmm0
	jbe	.LBB0_9
	xorps	%xmm0, %xmm0
	cvtss2sd	%xmm1, %xmm0
	jmp	.LBB0_10
.Lfunc_end0:
	.size	ouro_coltemp16_any, .Lfunc_end0-ouro_coltemp16_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
