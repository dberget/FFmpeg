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
	.long	0x437f0000
	.long	0x437f0000
	.long	0x437f0000
	.long	0x437f0000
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
.LCPI0_7:
	.long	0x3f800000
	.long	0x3f800000
	.zero	4
	.zero	4
.LCPI0_8:
	.long	0x437f0000
	.long	0x437f0000
	.zero	4
	.zero	4
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_5:
	.quad	0x3f70101020000000
.LCPI0_10:
	.quad	0x406fe00000000000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_6:
	.long	0x3f800000
.LCPI0_9:
	.long	0x437f0000
	.text
	.globl	ouro_vibrance_any
	.p2align	4
	.type	ouro_vibrance_any,@function
ouro_vibrance_any:
	testq	%rsi, %rsi
	je	.LBB0_19
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$872, %rsp
	movq	%r8, %rbx
	movq	%rdx, %r14
	movq	%rdi, %r12
	movq	928(%rsp), %rax
	movss	(%rax), %xmm0
	movaps	%xmm0, 512(%rsp)
	movsd	4(%rax), %xmm0
	movss	20(%rax), %xmm1
	movaps	%xmm1, 496(%rsp)
	movsd	12(%rax), %xmm1
	movsd	24(%rax), %xmm2
	movss	32(%rax), %xmm3
	movaps	%xmm3, 480(%rsp)
	cmpq	$4, %rsi
	movaps	%xmm0, 848(%rsp)
	movaps	%xmm1, 832(%rsp)
	movaps	%xmm2, 816(%rsp)
	jae	.LBB0_3
	xorl	%r15d, %r15d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %rax
	movaps	%xmm0, %xmm3
	shufps	$85, %xmm0, %xmm3
	movaps	%xmm0, %xmm4
	shufps	$0, %xmm0, %xmm4
	movaps	%xmm2, %xmm13
	shufps	$0, %xmm2, %xmm13
	movaps	%xmm1, %xmm14
	shufps	$0, %xmm1, %xmm14
	movaps	%xmm2, %xmm15
	shufps	$85, %xmm2, %xmm15
	shufps	$85, %xmm1, %xmm1
	movaps	%xmm1, 544(%rsp)
	cmpq	$16, %rsi
	movaps	%xmm3, 576(%rsp)
	movaps	%xmm4, 560(%rsp)
	movaps	%xmm13, 464(%rsp)
	movaps	%xmm14, 448(%rsp)
	movaps	%xmm15, 432(%rsp)
	jae	.LBB0_5
	xorl	%r15d, %r15d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r13
	movq	%rsi, %r15
	andq	%rax, %r15
	movaps	512(%rsp), %xmm0
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, 656(%rsp)
	movaps	480(%rsp), %xmm0
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, 640(%rsp)
	movaps	496(%rsp), %xmm0
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, 624(%rsp)
	xorl	%ebp, %ebp
	.p2align	4
.LBB0_6:
	movdqu	(%r12,%rbp), %xmm3
	movdqa	%xmm3, %xmm4
	pxor	%xmm5, %xmm5
	punpcklbw	%xmm5, %xmm4
	movdqa	%xmm4, %xmm1
	punpcklwd	%xmm5, %xmm1
	cvtdq2pd	%xmm1, %xmm0
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm2
	punpckhwd	%xmm5, %xmm4
	xorps	%xmm13, %xmm13
	cvtdq2pd	%xmm4, %xmm1
	pshufd	$238, %xmm4, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	movapd	.LCPI0_0(%rip), %xmm14
	mulpd	%xmm14, %xmm4
	mulpd	%xmm14, %xmm1
	mulpd	%xmm14, %xmm2
	mulpd	%xmm14, %xmm0
	cvtpd2ps	%xmm0, %xmm5
	cvtpd2ps	%xmm2, %xmm0
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm4, %xmm2
	unpcklpd	%xmm0, %xmm5
	unpcklpd	%xmm2, %xmm1
	cvtps2pd	%xmm1, %xmm10
	movaps	%xmm10, 128(%rsp)
	movapd	%xmm1, %xmm9
	movapd	%xmm1, 32(%rsp)
	cvtps2pd	%xmm5, %xmm12
	movaps	%xmm12, 112(%rsp)
	movapd	%xmm5, %xmm8
	movapd	%xmm5, 64(%rsp)
	cvtps2pd	%xmm0, %xmm11
	movaps	%xmm11, 176(%rsp)
	movdqu	(%rbx,%rbp), %xmm4
	movdqa	%xmm4, %xmm1
	punpcklbw	%xmm13, %xmm1
	movdqa	%xmm1, %xmm5
	punpcklwd	%xmm13, %xmm5
	cvtdq2pd	%xmm5, %xmm0
	pshufd	$238, %xmm5, %xmm5
	cvtdq2pd	%xmm5, %xmm6
	punpckhwd	%xmm13, %xmm1
	cvtdq2pd	%xmm1, %xmm5
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	mulpd	%xmm14, %xmm1
	mulpd	%xmm14, %xmm5
	mulpd	%xmm14, %xmm6
	mulpd	%xmm14, %xmm0
	cvtpd2ps	%xmm0, %xmm7
	cvtpd2ps	%xmm6, %xmm0
	cvtpd2ps	%xmm5, %xmm6
	unpcklpd	%xmm0, %xmm7
	cvtpd2ps	%xmm1, %xmm5
	unpcklpd	%xmm5, %xmm6
	movapd	%xmm7, %xmm13
	movapd	%xmm7, 48(%rsp)
	cvtps2pd	%xmm7, %xmm7
	movaps	%xmm7, 96(%rsp)
	cvtps2pd	%xmm0, %xmm1
	movaps	%xmm1, 80(%rsp)
	cmpltps	%xmm8, %xmm13
	movaps	%xmm13, %xmm15
	unpckhps	%xmm13, %xmm15
	unpcklps	%xmm13, %xmm13
	movaps	%xmm12, %xmm0
	andps	%xmm13, %xmm0
	andnps	%xmm7, %xmm13
	orps	%xmm0, %xmm13
	movaps	%xmm11, %xmm0
	andps	%xmm15, %xmm0
	andnps	%xmm1, %xmm15
	orps	%xmm0, %xmm15
	movapd	%xmm6, 144(%rsp)
	movapd	%xmm6, %xmm0
	cmpltps	%xmm9, %xmm0
	movaps	%xmm0, %xmm1
	unpcklps	%xmm0, %xmm0
	cvtps2pd	%xmm6, %xmm7
	movaps	%xmm7, 160(%rsp)
	movaps	%xmm10, %xmm6
	andps	%xmm0, %xmm6
	andnps	%xmm7, %xmm0
	orps	%xmm6, %xmm0
	xorps	%xmm7, %xmm7
	punpckhbw	%xmm7, %xmm3
	movdqa	%xmm3, %xmm6
	punpcklwd	%xmm7, %xmm6
	cvtps2pd	%xmm2, %xmm2
	movaps	%xmm2, 320(%rsp)
	cvtps2pd	%xmm5, %xmm5
	movaps	%xmm5, 304(%rsp)
	unpckhps	%xmm1, %xmm1
	andps	%xmm1, %xmm2
	andnps	%xmm5, %xmm1
	cvtdq2pd	%xmm6, %xmm5
	orps	%xmm2, %xmm1
	pshufd	$238, %xmm6, %xmm2
	cvtdq2pd	%xmm2, %xmm2
	punpckhwd	%xmm7, %xmm3
	mulpd	%xmm14, %xmm5
	cvtpd2ps	%xmm5, %xmm9
	mulpd	%xmm14, %xmm2
	cvtpd2ps	%xmm2, %xmm6
	punpckhbw	%xmm7, %xmm4
	movdqa	%xmm4, %xmm2
	punpcklwd	%xmm7, %xmm2
	cvtdq2pd	%xmm2, %xmm5
	unpcklpd	%xmm6, %xmm9
	pshufd	$238, %xmm2, %xmm2
	cvtdq2pd	%xmm2, %xmm2
	mulpd	%xmm14, %xmm2
	mulpd	%xmm14, %xmm5
	cvtpd2ps	%xmm5, %xmm8
	cvtpd2ps	%xmm2, %xmm7
	unpcklpd	%xmm7, %xmm8
	movapd	%xmm8, 16(%rsp)
	movapd	%xmm8, %xmm2
	movapd	%xmm9, (%rsp)
	cmpltps	%xmm9, %xmm2
	cvtps2pd	%xmm9, %xmm10
	movaps	%xmm10, 288(%rsp)
	movaps	%xmm2, %xmm5
	unpcklps	%xmm2, %xmm2
	cvtps2pd	%xmm8, %xmm9
	movaps	%xmm9, 272(%rsp)
	movaps	%xmm10, %xmm8
	andps	%xmm2, %xmm8
	andnps	%xmm9, %xmm2
	cvtdq2pd	%xmm3, %xmm9
	orps	%xmm8, %xmm2
	pshufd	$238, %xmm3, %xmm3
	cvtdq2pd	%xmm3, %xmm3
	cvtps2pd	%xmm6, %xmm6
	movaps	%xmm6, 256(%rsp)
	cvtps2pd	%xmm7, %xmm7
	movaps	%xmm7, 224(%rsp)
	unpckhps	%xmm5, %xmm5
	andps	%xmm5, %xmm6
	andnps	%xmm7, %xmm5
	orps	%xmm6, %xmm5
	mulpd	%xmm14, %xmm9
	cvtpd2ps	%xmm9, %xmm11
	mulpd	%xmm14, %xmm3
	cvtpd2ps	%xmm3, %xmm7
	unpcklpd	%xmm7, %xmm11
	movapd	%xmm11, 672(%rsp)
	xorps	%xmm10, %xmm10
	punpckhwd	%xmm10, %xmm4
	cvtdq2pd	%xmm4, %xmm3
	pshufd	$238, %xmm4, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	mulpd	%xmm14, %xmm4
	mulpd	%xmm14, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm4, %xmm8
	unpcklpd	%xmm8, %xmm3
	movapd	%xmm3, %xmm6
	movapd	%xmm3, %xmm9
	movapd	%xmm3, 192(%rsp)
	cmpltps	%xmm11, %xmm6
	movaps	%xmm6, %xmm3
	unpcklps	%xmm6, %xmm6
	cvtps2pd	%xmm11, %xmm4
	movaps	%xmm4, 416(%rsp)
	andps	%xmm6, %xmm4
	cvtps2pd	%xmm9, %xmm9
	movaps	%xmm9, 400(%rsp)
	andnps	%xmm9, %xmm6
	orps	%xmm4, %xmm6
	cvtps2pd	%xmm7, %xmm9
	movaps	%xmm9, 384(%rsp)
	movdqu	(%r14,%rbp), %xmm4
	movdqa	%xmm4, %xmm7
	punpckhbw	%xmm10, %xmm7
	xorps	%xmm12, %xmm12
	movdqa	%xmm7, %xmm10
	punpckhwd	%xmm12, %xmm10
	cvtps2pd	%xmm8, %xmm11
	movaps	%xmm11, 368(%rsp)
	unpckhps	%xmm3, %xmm3
	movaps	%xmm9, %xmm8
	andps	%xmm3, %xmm8
	andnps	%xmm11, %xmm3
	cvtdq2pd	%xmm10, %xmm11
	orps	%xmm8, %xmm3
	pshufd	$238, %xmm10, %xmm8
	cvtdq2pd	%xmm8, %xmm8
	punpcklwd	%xmm12, %xmm7
	cvtdq2pd	%xmm7, %xmm10
	pshufd	$238, %xmm7, %xmm7
	cvtdq2pd	%xmm7, %xmm7
	mulpd	%xmm14, %xmm8
	mulpd	%xmm14, %xmm11
	cvtpd2ps	%xmm11, %xmm9
	cvtpd2ps	%xmm8, %xmm8
	unpcklpd	%xmm8, %xmm9
	movapd	%xmm9, 240(%rsp)
	cvtps2pd	%xmm8, %xmm8
	movapd	%xmm8, 784(%rsp)
	maxpd	%xmm3, %xmm8
	movapd	%xmm8, 336(%rsp)
	cvtps2pd	%xmm9, %xmm3
	movapd	%xmm3, 800(%rsp)
	maxpd	%xmm6, %xmm3
	movapd	%xmm3, 352(%rsp)
	xorps	%xmm6, %xmm6
	punpcklbw	%xmm6, %xmm4
	mulpd	%xmm14, %xmm7
	mulpd	%xmm14, %xmm10
	cvtpd2ps	%xmm10, %xmm8
	cvtpd2ps	%xmm7, %xmm3
	unpcklpd	%xmm3, %xmm8
	movapd	%xmm8, 208(%rsp)
	cvtps2pd	%xmm3, %xmm7
	movapd	%xmm7, 720(%rsp)
	movdqa	%xmm4, %xmm3
	punpckhwd	%xmm6, %xmm3
	xorpd	%xmm9, %xmm9
	cvtdq2pd	%xmm3, %xmm6
	maxpd	%xmm5, %xmm7
	movapd	%xmm7, 752(%rsp)
	cvtps2pd	%xmm8, %xmm5
	movapd	%xmm5, 736(%rsp)
	maxpd	%xmm2, %xmm5
	movapd	%xmm5, 768(%rsp)
	pshufd	$238, %xmm3, %xmm2
	cvtdq2pd	%xmm2, %xmm2
	punpcklwd	%xmm9, %xmm4
	cvtdq2pd	%xmm4, %xmm3
	pshufd	$238, %xmm4, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	mulpd	%xmm14, %xmm2
	mulpd	%xmm14, %xmm6
	cvtpd2ps	%xmm6, %xmm5
	cvtpd2ps	%xmm2, %xmm2
	unpcklpd	%xmm2, %xmm5
	movapd	%xmm5, 608(%rsp)
	cvtps2pd	%xmm2, %xmm7
	movapd	%xmm7, 688(%rsp)
	maxpd	%xmm1, %xmm7
	cvtps2pd	%xmm5, %xmm8
	movapd	%xmm8, 704(%rsp)
	maxpd	%xmm0, %xmm8
	mulpd	%xmm14, %xmm3
	cvtpd2ps	%xmm3, %xmm1
	mulpd	%xmm14, %xmm4
	cvtpd2ps	%xmm4, %xmm0
	unpcklpd	%xmm0, %xmm1
	movapd	%xmm1, 592(%rsp)
	cvtps2pd	%xmm0, %xmm10
	movapd	%xmm10, %xmm6
	maxpd	%xmm15, %xmm6
	cvtps2pd	%xmm1, %xmm14
	movapd	%xmm14, %xmm15
	maxpd	%xmm13, %xmm15
	movaps	64(%rsp), %xmm13
	cmpltps	48(%rsp), %xmm13
	movaps	%xmm13, %xmm5
	unpcklps	%xmm13, %xmm13
	movaps	112(%rsp), %xmm0
	andps	%xmm13, %xmm0
	andnps	96(%rsp), %xmm13
	orps	%xmm0, %xmm13
	unpckhps	%xmm5, %xmm5
	movaps	176(%rsp), %xmm0
	andps	%xmm5, %xmm0
	andnps	80(%rsp), %xmm5
	orps	%xmm0, %xmm5
	movaps	32(%rsp), %xmm3
	cmpltps	144(%rsp), %xmm3
	movaps	%xmm3, %xmm4
	unpcklps	%xmm3, %xmm3
	movaps	128(%rsp), %xmm0
	andps	%xmm3, %xmm0
	andnps	160(%rsp), %xmm3
	orps	%xmm0, %xmm3
	unpckhps	%xmm4, %xmm4
	movaps	320(%rsp), %xmm0
	andps	%xmm4, %xmm0
	andnps	304(%rsp), %xmm4
	orps	%xmm0, %xmm4
	movaps	(%rsp), %xmm11
	cmpltps	16(%rsp), %xmm11
	movaps	%xmm11, %xmm1
	unpcklps	%xmm11, %xmm11
	movaps	288(%rsp), %xmm0
	andps	%xmm11, %xmm0
	andnps	272(%rsp), %xmm11
	orps	%xmm0, %xmm11
	unpckhps	%xmm1, %xmm1
	movaps	256(%rsp), %xmm0
	andps	%xmm1, %xmm0
	andnps	224(%rsp), %xmm1
	orps	%xmm0, %xmm1
	movaps	672(%rsp), %xmm12
	movaps	%xmm12, %xmm9
	cmpltps	192(%rsp), %xmm9
	movaps	%xmm9, %xmm0
	unpcklps	%xmm9, %xmm9
	movaps	416(%rsp), %xmm2
	andps	%xmm9, %xmm2
	andnps	400(%rsp), %xmm9
	orps	%xmm2, %xmm9
	unpckhps	%xmm0, %xmm0
	movaps	384(%rsp), %xmm2
	andps	%xmm0, %xmm2
	andnps	368(%rsp), %xmm0
	orps	%xmm2, %xmm0
	movapd	784(%rsp), %xmm2
	minpd	%xmm0, %xmm2
	movapd	336(%rsp), %xmm0
	subpd	%xmm2, %xmm0
	movapd	800(%rsp), %xmm2
	minpd	%xmm9, %xmm2
	movapd	352(%rsp), %xmm9
	subpd	%xmm2, %xmm9
	movapd	720(%rsp), %xmm2
	minpd	%xmm1, %xmm2
	movapd	752(%rsp), %xmm1
	subpd	%xmm2, %xmm1
	movapd	736(%rsp), %xmm2
	minpd	%xmm11, %xmm2
	movapd	768(%rsp), %xmm11
	subpd	%xmm2, %xmm11
	movapd	688(%rsp), %xmm2
	minpd	%xmm4, %xmm2
	subpd	%xmm2, %xmm7
	movapd	704(%rsp), %xmm2
	minpd	%xmm3, %xmm2
	subpd	%xmm2, %xmm8
	minpd	%xmm5, %xmm10
	subpd	%xmm10, %xmm6
	minpd	%xmm13, %xmm14
	subpd	%xmm14, %xmm15
	cvtpd2ps	%xmm0, %xmm0
	cvtpd2ps	%xmm9, %xmm9
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm11, %xmm3
	unpcklpd	%xmm0, %xmm9
	movapd	%xmm9, 80(%rsp)
	unpcklpd	%xmm1, %xmm3
	movapd	%xmm3, 176(%rsp)
	cvtpd2ps	%xmm7, %xmm0
	cvtpd2ps	%xmm8, %xmm7
	cvtpd2ps	%xmm6, %xmm1
	unpcklpd	%xmm0, %xmm7
	cvtpd2ps	%xmm15, %xmm8
	unpcklpd	%xmm1, %xmm8
	movaps	576(%rsp), %xmm5
	movaps	%xmm5, %xmm1
	mulps	48(%rsp), %xmm1
	movaps	656(%rsp), %xmm4
	movaps	%xmm4, %xmm0
	movaps	64(%rsp), %xmm11
	mulps	%xmm11, %xmm0
	addps	%xmm1, %xmm0
	movaps	%xmm5, %xmm1
	mulps	144(%rsp), %xmm1
	movaps	%xmm4, %xmm2
	movaps	32(%rsp), %xmm10
	mulps	%xmm10, %xmm2
	addps	%xmm1, %xmm2
	movaps	%xmm5, %xmm1
	mulps	16(%rsp), %xmm1
	movaps	%xmm4, %xmm3
	movaps	(%rsp), %xmm15
	mulps	%xmm15, %xmm3
	addps	%xmm1, %xmm3
	movaps	%xmm5, %xmm1
	mulps	192(%rsp), %xmm1
	mulps	%xmm12, %xmm4
	addps	%xmm1, %xmm4
	movaps	560(%rsp), %xmm1
	movaps	%xmm1, %xmm6
	mulps	240(%rsp), %xmm6
	addps	%xmm4, %xmm6
	movaps	%xmm1, %xmm4
	mulps	208(%rsp), %xmm4
	addps	%xmm3, %xmm4
	movaps	%xmm1, %xmm3
	mulps	608(%rsp), %xmm3
	addps	%xmm2, %xmm3
	movaps	%xmm3, %xmm13
	mulps	592(%rsp), %xmm1
	addps	%xmm0, %xmm1
	movaps	%xmm1, %xmm14
	movaps	464(%rsp), %xmm1
	movaps	%xmm1, %xmm0
	mulps	%xmm9, %xmm0
	movaps	.LCPI0_1(%rip), %xmm2
	addps	%xmm2, %xmm0
	movaps	448(%rsp), %xmm3
	mulps	%xmm3, %xmm0
	addps	%xmm2, %xmm0
	subps	%xmm6, %xmm12
	movaps	%xmm6, 272(%rsp)
	mulps	%xmm0, %xmm12
	movaps	%xmm1, %xmm0
	movaps	176(%rsp), %xmm9
	mulps	%xmm9, %xmm0
	addps	%xmm2, %xmm0
	mulps	%xmm3, %xmm0
	addps	%xmm2, %xmm0
	movaps	%xmm15, %xmm5
	subps	%xmm4, %xmm5
	movaps	%xmm4, %xmm15
	movaps	%xmm4, 288(%rsp)
	mulps	%xmm0, %xmm5
	movaps	%xmm1, %xmm0
	mulps	%xmm7, %xmm0
	addps	%xmm2, %xmm0
	mulps	%xmm3, %xmm0
	addps	%xmm2, %xmm0
	movaps	%xmm10, %xmm4
	movaps	%xmm13, 304(%rsp)
	subps	%xmm13, %xmm4
	mulps	%xmm0, %xmm4
	movaps	%xmm1, %xmm0
	mulps	%xmm8, %xmm0
	addps	%xmm2, %xmm0
	mulps	%xmm3, %xmm0
	addps	%xmm2, %xmm0
	movaps	%xmm11, %xmm3
	movaps	%xmm14, 320(%rsp)
	subps	%xmm14, %xmm3
	mulps	%xmm0, %xmm3
	addps	%xmm14, %xmm3
	movaps	.LCPI0_2(%rip), %xmm10
	mulps	%xmm10, %xmm3
	cvtps2pd	%xmm3, %xmm0
	movapd	.LCPI0_3(%rip), %xmm1
	minpd	%xmm1, %xmm0
	xorps	%xmm11, %xmm11
	cmpltpd	%xmm0, %xmm11
	andpd	%xmm0, %xmm11
	movapd	%xmm11, 256(%rsp)
	movhlps	%xmm3, %xmm3
	cvtps2pd	%xmm3, %xmm0
	movapd	%xmm1, %xmm3
	minpd	%xmm1, %xmm0
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm0, %xmm1
	andpd	%xmm0, %xmm1
	movapd	%xmm1, 224(%rsp)
	movaps	%xmm4, %xmm1
	addps	%xmm13, %xmm1
	mulps	%xmm10, %xmm1
	cvtps2pd	%xmm1, %xmm0
	minpd	%xmm3, %xmm0
	xorps	%xmm4, %xmm4
	cmpltpd	%xmm0, %xmm4
	andpd	%xmm0, %xmm4
	movapd	%xmm4, 160(%rsp)
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm0
	minpd	%xmm3, %xmm0
	xorps	%xmm1, %xmm1
	cmpltpd	%xmm0, %xmm1
	andpd	%xmm0, %xmm1
	movapd	%xmm1, 96(%rsp)
	movaps	%xmm5, %xmm1
	addps	%xmm15, %xmm1
	mulps	%xmm10, %xmm1
	cvtps2pd	%xmm1, %xmm0
	minpd	%xmm3, %xmm0
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm0, %xmm4
	andpd	%xmm0, %xmm4
	movapd	%xmm4, 112(%rsp)
	movaps	%xmm12, %xmm5
	addps	%xmm6, %xmm5
	mulps	%xmm10, %xmm5
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm0
	minpd	%xmm3, %xmm0
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm0, %xmm4
	cvtps2pd	%xmm5, %xmm1
	andpd	%xmm0, %xmm4
	movapd	%xmm4, 128(%rsp)
	minpd	%xmm3, %xmm1
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	andpd	%xmm1, %xmm0
	movapd	%xmm0, (%rsp)
	movhlps	%xmm5, %xmm5
	cvtps2pd	%xmm5, %xmm0
	minpd	%xmm3, %xmm0
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm0, %xmm1
	andpd	%xmm0, %xmm1
	movapd	%xmm1, %xmm0
	movapd	%xmm1, 32(%rsp)
	movaps	432(%rsp), %xmm5
	movaps	%xmm5, %xmm1
	mulps	%xmm8, %xmm1
	movaps	%xmm5, %xmm3
	mulps	%xmm7, %xmm3
	movaps	%xmm5, %xmm4
	movaps	%xmm9, %xmm6
	mulps	%xmm9, %xmm4
	movaps	80(%rsp), %xmm9
	mulps	%xmm9, %xmm5
	addps	%xmm2, %xmm5
	addps	%xmm2, %xmm4
	addps	%xmm2, %xmm3
	addps	%xmm2, %xmm1
	movaps	544(%rsp), %xmm10
	mulps	%xmm10, %xmm1
	mulps	%xmm10, %xmm3
	mulps	%xmm10, %xmm4
	mulps	%xmm10, %xmm5
	addps	%xmm2, %xmm5
	movaps	%xmm5, 336(%rsp)
	addps	%xmm2, %xmm4
	movaps	%xmm4, 352(%rsp)
	addps	%xmm2, %xmm3
	movaps	%xmm3, 368(%rsp)
	addps	%xmm2, %xmm1
	movaps	%xmm1, 384(%rsp)
	movaps	640(%rsp), %xmm1
	mulps	%xmm1, %xmm8
	mulps	%xmm1, %xmm7
	mulps	%xmm1, %xmm6
	mulps	%xmm1, %xmm9
	addps	%xmm2, %xmm9
	addps	%xmm2, %xmm6
	addps	%xmm2, %xmm7
	addps	%xmm2, %xmm8
	movaps	624(%rsp), %xmm1
	mulps	%xmm1, %xmm8
	mulps	%xmm1, %xmm7
	mulps	%xmm1, %xmm6
	mulps	%xmm1, %xmm9
	addps	%xmm2, %xmm9
	movaps	%xmm9, 80(%rsp)
	addps	%xmm2, %xmm6
	movaps	%xmm6, 176(%rsp)
	addps	%xmm2, %xmm7
	movaps	%xmm7, 400(%rsp)
	addps	%xmm2, %xmm8
	movaps	%xmm8, 416(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 64(%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movdqa	64(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 64(%rsp)
	movaps	(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 32(%rsp)
	pshufd	$238, (%rsp), %xmm0
	callq	floor@PLT
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 32(%rsp)
	movaps	128(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 128(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	112(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 128(%rsp)
	pshufd	$238, 112(%rsp), %xmm0
	callq	floor@PLT
	movdqa	128(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 128(%rsp)
	movaps	96(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 112(%rsp)
	pshufd	$238, 96(%rsp), %xmm0
	callq	floor@PLT
	movdqa	112(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 112(%rsp)
	movaps	160(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 96(%rsp)
	pshufd	$238, 160(%rsp), %xmm0
	callq	floor@PLT
	movdqa	96(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 96(%rsp)
	movaps	224(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 160(%rsp)
	pshufd	$238, 224(%rsp), %xmm0
	callq	floor@PLT
	movdqa	160(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 160(%rsp)
	movaps	256(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 224(%rsp)
	pshufd	$238, 256(%rsp), %xmm0
	callq	floor@PLT
	movdqa	224(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	160(%rsp), %xmm1
	cvttpd2dq	96(%rsp), %xmm2
	cvttpd2dq	112(%rsp), %xmm3
	unpcklpd	%xmm1, %xmm0
	unpcklpd	%xmm3, %xmm2
	cvttpd2dq	128(%rsp), %xmm1
	cvttpd2dq	(%rsp), %xmm3
	cvttpd2dq	32(%rsp), %xmm4
	unpcklpd	%xmm3, %xmm1
	cvttpd2dq	64(%rsp), %xmm3
	unpcklpd	%xmm3, %xmm4
	movapd	.LCPI0_4(%rip), %xmm3
	andpd	%xmm3, %xmm4
	andpd	%xmm3, %xmm1
	packuswb	%xmm4, %xmm1
	andpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm0
	packuswb	%xmm2, %xmm0
	packuswb	%xmm1, %xmm0
	movaps	272(%rsp), %xmm1
	movaps	240(%rsp), %xmm5
	subps	%xmm1, %xmm5
	mulps	336(%rsp), %xmm5
	movaps	288(%rsp), %xmm2
	movaps	208(%rsp), %xmm3
	subps	%xmm2, %xmm3
	mulps	352(%rsp), %xmm3
	movaps	%xmm3, %xmm6
	movaps	304(%rsp), %xmm3
	movaps	608(%rsp), %xmm7
	subps	%xmm3, %xmm7
	mulps	368(%rsp), %xmm7
	movaps	320(%rsp), %xmm4
	movaps	592(%rsp), %xmm8
	subps	%xmm4, %xmm8
	mulps	384(%rsp), %xmm8
	addps	%xmm1, %xmm5
	addps	%xmm2, %xmm6
	addps	%xmm3, %xmm7
	addps	%xmm4, %xmm8
	movaps	.LCPI0_2(%rip), %xmm9
	mulps	%xmm9, %xmm6
	movaps	%xmm5, %xmm1
	mulps	%xmm9, %xmm1
	cvtps2pd	%xmm1, %xmm2
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	cvtps2pd	%xmm6, %xmm3
	mulps	%xmm9, %xmm8
	movhlps	%xmm6, %xmm6
	cvtps2pd	%xmm6, %xmm4
	mulps	%xmm9, %xmm7
	cvtps2pd	%xmm7, %xmm6
	movhlps	%xmm7, %xmm7
	cvtps2pd	%xmm7, %xmm5
	cvtps2pd	%xmm8, %xmm7
	movq	944(%rsp), %rax
	movdqu	%xmm0, (%rax,%rbp)
	movhlps	%xmm8, %xmm8
	cvtps2pd	%xmm8, %xmm0
	movapd	.LCPI0_3(%rip), %xmm8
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
	movapd	%xmm8, 240(%rsp)
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm0, %xmm7
	andpd	%xmm0, %xmm7
	movapd	%xmm7, 208(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm6, %xmm0
	andpd	%xmm6, %xmm0
	movapd	%xmm0, 160(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm5, %xmm0
	andpd	%xmm5, %xmm0
	movapd	%xmm0, 96(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm3, %xmm0
	andpd	%xmm3, %xmm0
	movapd	%xmm0, 112(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm4, %xmm0
	andpd	%xmm4, %xmm0
	movapd	%xmm0, 128(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm2, %xmm0
	andpd	%xmm2, %xmm0
	movapd	%xmm0, (%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	andpd	%xmm1, %xmm0
	movapd	%xmm0, 32(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 64(%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movdqa	64(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 64(%rsp)
	movaps	(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 32(%rsp)
	pshufd	$238, (%rsp), %xmm0
	callq	floor@PLT
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 32(%rsp)
	movaps	128(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 128(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	112(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 128(%rsp)
	pshufd	$238, 112(%rsp), %xmm0
	callq	floor@PLT
	movdqa	128(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 128(%rsp)
	movaps	96(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 112(%rsp)
	pshufd	$238, 96(%rsp), %xmm0
	callq	floor@PLT
	movdqa	112(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 112(%rsp)
	movaps	160(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 96(%rsp)
	pshufd	$238, 160(%rsp), %xmm0
	callq	floor@PLT
	movdqa	96(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 96(%rsp)
	movaps	208(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 160(%rsp)
	pshufd	$238, 208(%rsp), %xmm0
	callq	floor@PLT
	movdqa	160(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 160(%rsp)
	movaps	240(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 208(%rsp)
	pshufd	$238, 240(%rsp), %xmm0
	callq	floor@PLT
	movdqa	208(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	160(%rsp), %xmm1
	cvttpd2dq	96(%rsp), %xmm2
	cvttpd2dq	112(%rsp), %xmm3
	unpcklpd	%xmm1, %xmm0
	unpcklpd	%xmm3, %xmm2
	cvttpd2dq	128(%rsp), %xmm1
	cvttpd2dq	(%rsp), %xmm3
	cvttpd2dq	32(%rsp), %xmm4
	unpcklpd	%xmm3, %xmm1
	cvttpd2dq	64(%rsp), %xmm3
	unpcklpd	%xmm3, %xmm4
	movapd	.LCPI0_4(%rip), %xmm3
	andpd	%xmm3, %xmm4
	andpd	%xmm3, %xmm1
	packuswb	%xmm4, %xmm1
	andpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm0
	packuswb	%xmm2, %xmm0
	packuswb	%xmm1, %xmm0
	movaps	192(%rsp), %xmm1
	movaps	272(%rsp), %xmm2
	subps	%xmm2, %xmm1
	mulps	80(%rsp), %xmm1
	movaps	%xmm1, %xmm3
	movaps	16(%rsp), %xmm1
	movaps	288(%rsp), %xmm6
	subps	%xmm6, %xmm1
	mulps	176(%rsp), %xmm1
	movaps	%xmm1, %xmm4
	movaps	144(%rsp), %xmm5
	movaps	304(%rsp), %xmm1
	subps	%xmm1, %xmm5
	mulps	400(%rsp), %xmm5
	movaps	48(%rsp), %xmm8
	movaps	320(%rsp), %xmm7
	subps	%xmm7, %xmm8
	mulps	416(%rsp), %xmm8
	addps	%xmm2, %xmm3
	addps	%xmm6, %xmm4
	addps	%xmm1, %xmm5
	addps	%xmm7, %xmm8
	movaps	.LCPI0_2(%rip), %xmm6
	mulps	%xmm6, %xmm4
	mulps	%xmm6, %xmm3
	cvtps2pd	%xmm3, %xmm2
	movhlps	%xmm3, %xmm3
	cvtps2pd	%xmm3, %xmm1
	cvtps2pd	%xmm4, %xmm3
	mulps	%xmm6, %xmm8
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm4
	mulps	%xmm6, %xmm5
	cvtps2pd	%xmm5, %xmm6
	movhlps	%xmm5, %xmm5
	cvtps2pd	%xmm5, %xmm5
	cvtps2pd	%xmm8, %xmm7
	movq	960(%rsp), %rax
	movdqu	%xmm0, (%rax,%rbp)
	movhlps	%xmm8, %xmm8
	cvtps2pd	%xmm8, %xmm0
	movapd	.LCPI0_3(%rip), %xmm8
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
	movapd	%xmm8, 32(%rsp)
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm0, %xmm7
	andpd	%xmm0, %xmm7
	movapd	%xmm7, (%rsp)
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
	movapd	%xmm0, 176(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm4, %xmm0
	andpd	%xmm4, %xmm0
	movapd	%xmm0, 192(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm2, %xmm0
	andpd	%xmm2, %xmm0
	movapd	%xmm0, 16(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	andpd	%xmm1, %xmm0
	movapd	%xmm0, 144(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 48(%rsp)
	pshufd	$238, 144(%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 48(%rsp)
	movaps	16(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 144(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	144(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 144(%rsp)
	movaps	192(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 16(%rsp)
	pshufd	$238, 192(%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 16(%rsp)
	movaps	176(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 192(%rsp)
	pshufd	$238, 176(%rsp), %xmm0
	callq	floor@PLT
	movdqa	192(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 192(%rsp)
	movaps	80(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 176(%rsp)
	pshufd	$238, 80(%rsp), %xmm0
	callq	floor@PLT
	movdqa	176(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 176(%rsp)
	movaps	64(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 80(%rsp)
	pshufd	$238, 64(%rsp), %xmm0
	callq	floor@PLT
	movdqa	80(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 80(%rsp)
	movaps	(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 64(%rsp)
	pshufd	$238, (%rsp), %xmm0
	callq	floor@PLT
	movdqa	64(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 64(%rsp)
	movaps	32(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	64(%rsp), %xmm1
	cvttpd2dq	80(%rsp), %xmm2
	unpcklpd	%xmm1, %xmm0
	cvttpd2dq	176(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm2
	cvttpd2dq	192(%rsp), %xmm1
	cvttpd2dq	16(%rsp), %xmm3
	cvttpd2dq	144(%rsp), %xmm4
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
	movq	976(%rsp), %rax
	movdqu	%xmm0, (%rax,%rbp)
	addq	$16, %rbp
	cmpq	%rbp, %r15
	jne	.LBB0_6
	cmpq	%r15, %r13
	movaps	464(%rsp), %xmm13
	movaps	448(%rsp), %xmm14
	movaps	432(%rsp), %xmm15
	movabsq	$281474976710640, %rax
	je	.LBB0_18
	movq	%r13, %rsi
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%r15, %rbp
	addq	$12, %rax
	movq	%rax, %r15
	movq	%rsi, 96(%rsp)
	andq	%rsi, %r15
	movaps	512(%rsp), %xmm0
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, (%rsp)
	movaps	480(%rsp), %xmm0
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, 128(%rsp)
	movaps	496(%rsp), %xmm0
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, 112(%rsp)
	movq	944(%rsp), %r13
	.p2align	4
.LBB0_10:
	movd	(%r12,%rbp), %xmm0
	xorpd	%xmm6, %xmm6
	punpcklbw	%xmm6, %xmm0
	punpcklwd	%xmm6, %xmm0
	cvtdq2pd	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm2
	movapd	.LCPI0_0(%rip), %xmm7
	mulpd	%xmm7, %xmm2
	mulpd	%xmm7, %xmm1
	cvtpd2ps	%xmm1, %xmm0
	cvtpd2ps	%xmm2, %xmm1
	unpcklpd	%xmm1, %xmm0
	cvtps2pd	%xmm0, %xmm2
	cvtps2pd	%xmm1, %xmm1
	movd	(%r14,%rbp), %xmm3
	punpcklbw	%xmm6, %xmm3
	punpcklwd	%xmm6, %xmm3
	cvtdq2pd	%xmm3, %xmm4
	pshufd	$238, %xmm3, %xmm3
	cvtdq2pd	%xmm3, %xmm3
	mulpd	%xmm7, %xmm3
	mulpd	%xmm7, %xmm4
	cvtpd2ps	%xmm4, %xmm12
	cvtpd2ps	%xmm3, %xmm4
	unpcklpd	%xmm4, %xmm12
	cvtps2pd	%xmm12, %xmm3
	movapd	%xmm12, 80(%rsp)
	cvtps2pd	%xmm4, %xmm4
	movd	(%rbx,%rbp), %xmm5
	punpcklbw	%xmm6, %xmm5
	punpcklwd	%xmm6, %xmm5
	cvtdq2pd	%xmm5, %xmm6
	pshufd	$238, %xmm5, %xmm5
	cvtdq2pd	%xmm5, %xmm5
	mulpd	%xmm7, %xmm6
	cvtpd2ps	%xmm6, %xmm11
	mulpd	%xmm7, %xmm5
	cvtpd2ps	%xmm5, %xmm5
	unpcklpd	%xmm5, %xmm11
	cvtps2pd	%xmm11, %xmm6
	cvtps2pd	%xmm5, %xmm5
	movapd	%xmm11, %xmm7
	cmpltps	%xmm0, %xmm7
	movaps	%xmm7, %xmm8
	unpckhps	%xmm7, %xmm8
	unpcklps	%xmm7, %xmm7
	movaps	%xmm2, %xmm9
	andps	%xmm7, %xmm9
	andnps	%xmm6, %xmm7
	orps	%xmm9, %xmm7
	movaps	%xmm1, %xmm9
	andps	%xmm8, %xmm9
	andnps	%xmm5, %xmm8
	orps	%xmm9, %xmm8
	movapd	%xmm4, %xmm9
	maxpd	%xmm8, %xmm9
	movapd	%xmm3, %xmm8
	maxpd	%xmm7, %xmm8
	movaps	%xmm0, %xmm7
	cmpltps	%xmm11, %xmm7
	movaps	%xmm11, 192(%rsp)
	movaps	%xmm7, %xmm10
	unpcklps	%xmm7, %xmm7
	andps	%xmm7, %xmm2
	andnps	%xmm6, %xmm7
	orps	%xmm2, %xmm7
	unpckhps	%xmm10, %xmm10
	andps	%xmm10, %xmm1
	andnps	%xmm5, %xmm10
	orps	%xmm1, %xmm10
	minpd	%xmm10, %xmm4
	subpd	%xmm4, %xmm9
	minpd	%xmm7, %xmm3
	subpd	%xmm3, %xmm8
	cvtpd2ps	%xmm9, %xmm1
	cvtpd2ps	%xmm8, %xmm4
	unpcklpd	%xmm1, %xmm4
	movaps	576(%rsp), %xmm1
	mulps	%xmm11, %xmm1
	movaps	(%rsp), %xmm2
	mulps	%xmm0, %xmm2
	addps	%xmm1, %xmm2
	movaps	560(%rsp), %xmm1
	mulps	%xmm12, %xmm1
	addps	%xmm2, %xmm1
	movaps	%xmm1, %xmm3
	movaps	%xmm13, %xmm1
	mulps	%xmm4, %xmm1
	movaps	.LCPI0_1(%rip), %xmm2
	addps	%xmm2, %xmm1
	mulps	%xmm14, %xmm1
	addps	%xmm2, %xmm1
	movaps	%xmm3, 144(%rsp)
	subps	%xmm3, %xmm0
	mulps	%xmm1, %xmm0
	addps	%xmm3, %xmm0
	movaps	.LCPI0_2(%rip), %xmm1
	mulps	%xmm1, %xmm0
	cvtps2pd	%xmm0, %xmm1
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm0
	movapd	.LCPI0_3(%rip), %xmm3
	minpd	%xmm3, %xmm1
	minpd	%xmm3, %xmm0
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm1, %xmm3
	andpd	%xmm1, %xmm3
	movapd	%xmm3, 16(%rsp)
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm0, %xmm1
	andpd	%xmm0, %xmm1
	movapd	%xmm1, %xmm0
	movapd	%xmm1, 32(%rsp)
	mulps	%xmm4, %xmm15
	addps	%xmm2, %xmm15
	mulps	544(%rsp), %xmm15
	addps	%xmm2, %xmm15
	movaps	%xmm15, 64(%rsp)
	mulps	128(%rsp), %xmm4
	addps	%xmm2, %xmm4
	mulps	112(%rsp), %xmm4
	addps	%xmm2, %xmm4
	movaps	%xmm4, 176(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 48(%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 48(%rsp)
	movaps	16(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 32(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	48(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	movapd	.LCPI0_4(%rip), %xmm1
	andpd	%xmm1, %xmm0
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	movaps	80(%rsp), %xmm2
	movaps	144(%rsp), %xmm1
	subps	%xmm1, %xmm2
	mulps	64(%rsp), %xmm2
	addps	%xmm1, %xmm2
	mulps	.LCPI0_2(%rip), %xmm2
	cvtps2pd	%xmm2, %xmm1
	movd	%xmm0, (%r13,%rbp)
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm3
	movapd	.LCPI0_3(%rip), %xmm2
	minpd	%xmm2, %xmm1
	minpd	%xmm2, %xmm3
	pxor	%xmm0, %xmm0
	cmpltpd	%xmm3, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, 16(%rsp)
	andpd	%xmm3, %xmm0
	movapd	%xmm0, 80(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 48(%rsp)
	pshufd	$238, 80(%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 48(%rsp)
	movaps	16(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 80(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	80(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	48(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	andpd	.LCPI0_4(%rip), %xmm0
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	movaps	192(%rsp), %xmm2
	movaps	144(%rsp), %xmm1
	subps	%xmm1, %xmm2
	mulps	176(%rsp), %xmm2
	addps	%xmm1, %xmm2
	mulps	.LCPI0_2(%rip), %xmm2
	cvtps2pd	%xmm2, %xmm1
	movq	960(%rsp), %rax
	movd	%xmm0, (%rax,%rbp)
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm3
	movapd	.LCPI0_3(%rip), %xmm2
	minpd	%xmm2, %xmm1
	minpd	%xmm2, %xmm3
	pxor	%xmm0, %xmm0
	cmpltpd	%xmm3, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, 144(%rsp)
	andpd	%xmm3, %xmm0
	movapd	%xmm0, 16(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 48(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 48(%rsp)
	movaps	144(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 16(%rsp)
	pshufd	$238, 144(%rsp), %xmm0
	callq	floor@PLT
	movaps	432(%rsp), %xmm15
	movaps	448(%rsp), %xmm14
	movaps	464(%rsp), %xmm13
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	48(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	andpd	.LCPI0_4(%rip), %xmm0
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	movq	976(%rsp), %rax
	movd	%xmm0, (%rax,%rbp)
	addq	$4, %rbp
	cmpq	%rbp, %r15
	jne	.LBB0_10
	movq	96(%rsp), %rsi
	cmpq	%r15, %rsi
	jne	.LBB0_12
.LBB0_18:
	addq	$872, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_19:
	retq
.LBB0_12:
	movq	%r12, 536(%rsp)
	movq	%r14, 528(%rsp)
	jmp	.LBB0_13
	.p2align	4
.LBB0_17:
	minsd	%xmm2, %xmm4
	subsd	%xmm4, %xmm5
	xorps	%xmm2, %xmm2
	cvtsd2ss	%xmm5, %xmm2
	movaps	848(%rsp), %xmm3
	mulps	%xmm0, %xmm3
	movaps	%xmm3, %xmm4
	shufps	$85, %xmm3, %xmm4
	addss	%xmm4, %xmm8
	addss	%xmm3, %xmm8
	movaps	%xmm8, 16(%rsp)
	movaps	480(%rsp), %xmm4
	mulss	%xmm2, %xmm4
	movss	.LCPI0_6(%rip), %xmm3
	addss	%xmm3, %xmm4
	mulss	496(%rsp), %xmm4
	addss	%xmm3, %xmm4
	movaps	%xmm4, 144(%rsp)
	shufps	$0, %xmm2, %xmm2
	mulps	816(%rsp), %xmm2
	movaps	.LCPI0_7(%rip), %xmm3
	addps	%xmm3, %xmm2
	mulps	832(%rsp), %xmm2
	addps	%xmm3, %xmm2
	shufps	$0, %xmm0, %xmm0
	movss	%xmm1, %xmm0
	movaps	%xmm8, %xmm1
	shufps	$0, %xmm8, %xmm1
	subps	%xmm1, %xmm0
	mulps	%xmm2, %xmm0
	addps	%xmm1, %xmm0
	mulps	.LCPI0_8(%rip), %xmm0
	cvtps2pd	%xmm0, %xmm0
	minpd	.LCPI0_3(%rip), %xmm0
	movapd	%xmm0, 192(%rsp)
	xorps	%xmm1, %xmm1
	cmpltpd	%xmm0, %xmm1
	movmskpd	%xmm1, %ebp
	callq	floor@PLT
	cvttsd2si	%xmm0, %eax
	testb	$1, %bpl
	movl	$0, %r13d
	cmovel	%r13d, %eax
	movq	944(%rsp), %rcx
	movq	%r12, %r15
	movb	%al, (%rcx,%r12)
	movapd	192(%rsp), %xmm0
	unpckhpd	%xmm0, %xmm0
	callq	floor@PLT
	cvttsd2si	%xmm0, %eax
	testb	$2, %bpl
	cmovel	%r13d, %eax
	movq	960(%rsp), %rcx
	movb	%al, (%rcx,%r12)
	movaps	48(%rsp), %xmm0
	movaps	16(%rsp), %xmm1
	subss	%xmm1, %xmm0
	mulss	144(%rsp), %xmm0
	addss	%xmm1, %xmm0
	mulss	.LCPI0_9(%rip), %xmm0
	cvtss2sd	%xmm0, %xmm0
	minsd	.LCPI0_10(%rip), %xmm0
	xorps	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	callq	floor@PLT
	cvttsd2si	%xmm0, %eax
	movq	976(%rsp), %rcx
	movb	%al, (%rcx,%r12)
	incq	%r15
	movq	%rbx, %rsi
	cmpq	%r15, %rbx
	movq	%r14, %rbx
	movq	528(%rsp), %r14
	movq	536(%rsp), %r12
	je	.LBB0_18
.LBB0_13:
	movzbl	(%r12,%r15), %eax
	xorps	%xmm0, %xmm0
	cvtsi2sd	%eax, %xmm0
	mulsd	.LCPI0_5(%rip), %xmm0
	xorps	%xmm1, %xmm1
	cvtsd2ss	%xmm0, %xmm1
	xorps	%xmm2, %xmm2
	cvtss2sd	%xmm1, %xmm2
	movzbl	(%r14,%r15), %eax
	movq	%rbx, %r14
	movq	%r15, %r12
	movzbl	(%rbx,%r15), %ecx
	movd	%eax, %xmm0
	pinsrw	$2, %ecx, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	mulpd	.LCPI0_0(%rip), %xmm0
	cvtpd2ps	%xmm0, %xmm0
	movapd	%xmm0, %xmm7
	shufps	$85, %xmm0, %xmm7
	xorps	%xmm3, %xmm3
	cvtss2sd	%xmm7, %xmm3
	ucomiss	%xmm7, %xmm1
	movaps	%xmm2, %xmm6
	ja	.LBB0_15
	movaps	%xmm3, %xmm6
.LBB0_15:
	movq	%rsi, %rbx
	movaps	512(%rsp), %xmm8
	mulss	%xmm1, %xmm8
	xorps	%xmm4, %xmm4
	cvtss2sd	%xmm0, %xmm4
	movaps	%xmm4, %xmm5
	maxsd	%xmm6, %xmm5
	movaps	%xmm7, 48(%rsp)
	ucomiss	%xmm1, %xmm7
	ja	.LBB0_17
	movaps	%xmm3, %xmm2
	jmp	.LBB0_17
.Lfunc_end0:
	.size	ouro_vibrance_any, .Lfunc_end0-ouro_vibrance_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
