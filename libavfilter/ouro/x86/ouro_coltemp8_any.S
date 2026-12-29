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
	.quad	0x406fe00000000000
	.quad	0x406fe00000000000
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
	.long	0x34000000
	.long	0x34000000
	.zero	4
	.zero	4
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_4:
	.quad	0x406fe00000000000
	.text
	.globl	ouro_coltemp8_any
	.p2align	4
	.type	ouro_coltemp8_any,@function
ouro_coltemp8_any:
	testq	%rsi, %rsi
	je	.LBB0_15
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$920, %rsp
	movq	%r8, %rbx
	movq	%rdx, %r14
	movq	%rdi, %r12
	movq	976(%rsp), %rax
	cvtps2pd	(%rax), %xmm1
	movss	8(%rax), %xmm0
	cvtss2sd	%xmm0, %xmm7
	movss	12(%rax), %xmm8
	movss	16(%rax), %xmm0
	cmpq	$4, %rsi
	movaps	%xmm7, 704(%rsp)
	movaps	%xmm8, 688(%rsp)
	movq	%rsi, 248(%rsp)
	movapd	%xmm1, 720(%rsp)
	movaps	%xmm0, 736(%rsp)
	jae	.LBB0_3
	xorl	%ebp, %ebp
	movapd	%xmm1, %xmm3
	xorl	%r15d, %r15d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %rax
	movapd	%xmm1, %xmm9
	unpcklpd	%xmm1, %xmm9
	movapd	%xmm1, %xmm10
	unpckhpd	%xmm1, %xmm10
	cmpq	$16, %rsi
	movapd	%xmm9, 768(%rsp)
	movapd	%xmm10, 752(%rsp)
	jae	.LBB0_5
	xorl	%ebp, %ebp
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %rbp
	andq	%rax, %rbp
	shufps	$0, %xmm8, %xmm8
	movaps	%xmm8, 800(%rsp)
	movlhps	%xmm7, %xmm7
	movaps	%xmm7, 784(%rsp)
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, 672(%rsp)
	xorl	%r13d, %r13d
	.p2align	4
.LBB0_6:
	movdqu	(%r12,%r13), %xmm0
	movdqa	%xmm0, %xmm1
	pxor	%xmm3, %xmm3
	punpckhbw	%xmm3, %xmm1
	movdqa	%xmm1, %xmm2
	punpckhwd	%xmm3, %xmm2
	cvtdq2pd	%xmm2, %xmm4
	movaps	%xmm4, 112(%rsp)
	pshufd	$238, %xmm2, %xmm2
	cvtdq2pd	%xmm2, %xmm8
	punpcklwd	%xmm3, %xmm1
	cvtdq2pd	%xmm1, %xmm6
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm12
	punpcklbw	%xmm3, %xmm0
	movdqa	%xmm0, %xmm1
	punpcklwd	%xmm3, %xmm1
	cvtdq2pd	%xmm1, %xmm5
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm14
	punpckhwd	%xmm3, %xmm0
	pxor	%xmm11, %xmm11
	cvtdq2pd	%xmm0, %xmm7
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm13
	movdqu	(%r14,%r13), %xmm2
	movdqa	%xmm2, %xmm15
	punpcklbw	%xmm11, %xmm2
	movdqa	%xmm2, %xmm1
	punpckhwd	%xmm11, %xmm2
	cvtdq2pd	%xmm2, %xmm0
	movaps	%xmm0, 128(%rsp)
	pshufd	$238, %xmm2, %xmm2
	cvtdq2pd	%xmm2, %xmm0
	movaps	%xmm0, 48(%rsp)
	movapd	%xmm9, %xmm4
	mulpd	%xmm13, %xmm4
	movapd	%xmm13, 160(%rsp)
	movapd	%xmm9, %xmm3
	mulpd	%xmm7, %xmm3
	movapd	%xmm7, 272(%rsp)
	movapd	%xmm9, %xmm2
	mulpd	%xmm5, %xmm2
	movapd	%xmm5, %xmm0
	movapd	%xmm5, 224(%rsp)
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm3, %xmm5
	movapd	%xmm9, %xmm3
	cvtpd2ps	%xmm4, %xmm4
	unpcklpd	%xmm4, %xmm5
	cvtps2pd	%xmm5, %xmm5
	cvtps2pd	%xmm4, %xmm4
	movapd	%xmm14, 256(%rsp)
	mulpd	%xmm14, %xmm3
	subpd	%xmm13, %xmm4
	cvtpd2ps	%xmm4, %xmm4
	subpd	%xmm7, %xmm5
	cvtpd2ps	%xmm5, %xmm5
	unpcklpd	%xmm4, %xmm5
	movapd	%xmm5, 176(%rsp)
	movapd	%xmm9, %xmm4
	cvtpd2ps	%xmm3, %xmm3
	unpcklpd	%xmm3, %xmm2
	cvtps2pd	%xmm2, %xmm2
	cvtps2pd	%xmm3, %xmm3
	movapd	%xmm12, %xmm7
	movapd	%xmm12, 96(%rsp)
	mulpd	%xmm12, %xmm4
	subpd	%xmm14, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	subpd	%xmm0, %xmm2
	cvtpd2ps	%xmm2, %xmm0
	unpcklpd	%xmm3, %xmm0
	movapd	%xmm0, 208(%rsp)
	movapd	%xmm9, %xmm2
	movapd	%xmm6, %xmm12
	movapd	%xmm6, 16(%rsp)
	mulpd	%xmm6, %xmm2
	movapd	%xmm9, %xmm3
	movapd	%xmm8, %xmm0
	movapd	%xmm8, 64(%rsp)
	mulpd	%xmm8, %xmm3
	movapd	%xmm9, %xmm5
	movapd	112(%rsp), %xmm8
	mulpd	%xmm8, %xmm5
	cvtpd2ps	%xmm5, %xmm5
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm2, %xmm2
	unpcklpd	%xmm3, %xmm5
	cvtpd2ps	%xmm4, %xmm4
	unpcklpd	%xmm4, %xmm2
	cvtps2pd	%xmm2, %xmm2
	cvtps2pd	%xmm5, %xmm5
	cvtps2pd	%xmm4, %xmm4
	cvtps2pd	%xmm3, %xmm6
	subpd	%xmm8, %xmm5
	subpd	%xmm0, %xmm6
	subpd	%xmm12, %xmm2
	subpd	%xmm7, %xmm4
	cvtpd2ps	%xmm4, %xmm3
	cvtpd2ps	%xmm2, %xmm8
	cvtpd2ps	%xmm6, %xmm2
	cvtpd2ps	%xmm5, %xmm0
	movapd	%xmm10, %xmm4
	movapd	48(%rsp), %xmm7
	mulpd	%xmm7, %xmm4
	movapd	%xmm10, %xmm5
	movapd	128(%rsp), %xmm6
	mulpd	%xmm6, %xmm5
	cvtpd2ps	%xmm5, %xmm5
	cvtpd2ps	%xmm4, %xmm4
	unpcklpd	%xmm3, %xmm8
	movapd	%xmm8, 192(%rsp)
	unpcklpd	%xmm4, %xmm5
	cvtps2pd	%xmm5, %xmm3
	cvtps2pd	%xmm4, %xmm4
	subpd	%xmm6, %xmm3
	subpd	%xmm7, %xmm4
	cvtpd2ps	%xmm4, %xmm4
	cvtpd2ps	%xmm3, %xmm3
	unpcklpd	%xmm2, %xmm0
	movapd	%xmm0, 368(%rsp)
	unpcklpd	%xmm4, %xmm3
	movapd	%xmm3, 352(%rsp)
	punpckhbw	%xmm11, %xmm15
	movdqa	%xmm15, %xmm2
	punpckhwd	%xmm11, %xmm2
	punpcklwd	%xmm11, %xmm1
	cvtdq2pd	%xmm1, %xmm0
	movapd	%xmm0, 656(%rsp)
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm4
	movapd	%xmm4, 288(%rsp)
	movapd	%xmm10, %xmm1
	mulpd	%xmm0, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	movapd	%xmm10, %xmm3
	mulpd	%xmm4, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	unpcklpd	%xmm3, %xmm1
	cvtps2pd	%xmm1, %xmm1
	cvtps2pd	%xmm3, %xmm3
	subpd	%xmm0, %xmm1
	subpd	%xmm4, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm1, %xmm0
	cvtdq2pd	%xmm2, %xmm4
	unpcklpd	%xmm3, %xmm0
	movapd	%xmm0, 336(%rsp)
	pshufd	$238, %xmm2, %xmm1
	cvtdq2pd	%xmm1, %xmm5
	punpcklwd	%xmm11, %xmm15
	cvtdq2pd	%xmm15, %xmm7
	pshufd	$238, %xmm15, %xmm0
	cvtdq2pd	%xmm0, %xmm6
	movapd	%xmm10, %xmm0
	mulpd	%xmm6, %xmm0
	movapd	%xmm6, (%rsp)
	movapd	%xmm10, %xmm1
	mulpd	%xmm7, %xmm1
	movapd	%xmm7, 32(%rsp)
	movapd	%xmm10, %xmm2
	mulpd	%xmm5, %xmm2
	movapd	%xmm5, 144(%rsp)
	movapd	%xmm10, %xmm3
	mulpd	%xmm4, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm1, %xmm1
	unpcklpd	%xmm2, %xmm3
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm1
	cvtps2pd	%xmm1, %xmm1
	cvtps2pd	%xmm3, %xmm3
	cvtps2pd	%xmm0, %xmm0
	cvtps2pd	%xmm2, %xmm2
	subpd	%xmm4, %xmm3
	movapd	%xmm4, %xmm15
	movapd	%xmm4, 816(%rsp)
	subpd	%xmm5, %xmm2
	subpd	%xmm7, %xmm1
	subpd	%xmm6, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	cvtpd2ps	%xmm1, %xmm4
	cvtpd2ps	%xmm2, %xmm1
	cvtpd2ps	%xmm3, %xmm2
	unpcklpd	%xmm0, %xmm4
	movapd	%xmm4, 304(%rsp)
	unpcklpd	%xmm1, %xmm2
	movapd	%xmm2, 320(%rsp)
	movdqu	(%rbx,%r13), %xmm3
	movdqa	%xmm3, %xmm0
	punpcklbw	%xmm11, %xmm0
	movdqa	%xmm0, %xmm2
	punpckhwd	%xmm11, %xmm2
	punpckhbw	%xmm11, %xmm3
	movdqa	%xmm3, %xmm1
	punpckhwd	%xmm11, %xmm3
	cvtdq2pd	%xmm3, %xmm12
	pshufd	$238, %xmm3, %xmm3
	cvtdq2pd	%xmm3, %xmm14
	movapd	784(%rsp), %xmm9
	movapd	%xmm9, %xmm3
	mulpd	%xmm12, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	movapd	%xmm9, %xmm4
	mulpd	%xmm14, %xmm4
	cvtpd2ps	%xmm4, %xmm4
	unpcklpd	%xmm4, %xmm3
	cvtps2pd	%xmm3, %xmm3
	cvtps2pd	%xmm4, %xmm4
	subpd	%xmm12, %xmm3
	movapd	%xmm12, 832(%rsp)
	subpd	%xmm14, %xmm4
	movapd	%xmm14, 848(%rsp)
	cvtpd2ps	%xmm4, %xmm5
	cvtpd2ps	%xmm3, %xmm3
	cvtdq2pd	%xmm2, %xmm10
	unpcklpd	%xmm5, %xmm3
	movapd	%xmm3, 640(%rsp)
	pshufd	$238, %xmm2, %xmm2
	cvtdq2pd	%xmm2, %xmm4
	punpcklwd	%xmm11, %xmm0
	punpcklwd	%xmm11, %xmm1
	cvtdq2pd	%xmm1, %xmm6
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm7
	movapd	%xmm9, %xmm1
	mulpd	%xmm6, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	movapd	%xmm9, %xmm2
	mulpd	%xmm7, %xmm2
	cvtpd2ps	%xmm2, %xmm2
	unpcklpd	%xmm2, %xmm1
	cvtps2pd	%xmm1, %xmm1
	cvtps2pd	%xmm2, %xmm2
	subpd	%xmm6, %xmm1
	movapd	%xmm6, 880(%rsp)
	subpd	%xmm7, %xmm2
	movapd	%xmm7, 384(%rsp)
	cvtpd2ps	%xmm2, %xmm3
	cvtpd2ps	%xmm1, %xmm1
	cvtdq2pd	%xmm0, %xmm5
	unpcklpd	%xmm3, %xmm1
	movapd	%xmm1, 624(%rsp)
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm3
	movapd	%xmm9, %xmm0
	mulpd	%xmm3, %xmm0
	movapd	%xmm9, %xmm1
	mulpd	%xmm5, %xmm1
	movapd	%xmm9, %xmm8
	movapd	%xmm4, 80(%rsp)
	mulpd	%xmm4, %xmm8
	mulpd	%xmm10, %xmm9
	cvtpd2ps	%xmm9, %xmm9
	cvtpd2ps	%xmm8, %xmm8
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm8, %xmm9
	unpcklpd	%xmm0, %xmm1
	cvtps2pd	%xmm1, %xmm1
	cvtps2pd	%xmm9, %xmm9
	cvtps2pd	%xmm0, %xmm0
	cvtps2pd	%xmm8, %xmm8
	subpd	%xmm5, %xmm1
	movapd	%xmm5, 416(%rsp)
	subpd	%xmm3, %xmm0
	movapd	%xmm3, 448(%rsp)
	cvtpd2ps	%xmm0, %xmm11
	cvtpd2ps	%xmm1, %xmm13
	unpcklpd	%xmm11, %xmm13
	subpd	%xmm4, %xmm8
	cvtpd2ps	%xmm8, %xmm8
	subpd	%xmm10, %xmm9
	movapd	%xmm10, 480(%rsp)
	cvtpd2ps	%xmm9, %xmm0
	unpcklpd	%xmm8, %xmm0
	movapd	%xmm0, 608(%rsp)
	maxpd	112(%rsp), %xmm15
	maxpd	%xmm15, %xmm12
	movapd	%xmm12, 864(%rsp)
	movapd	144(%rsp), %xmm11
	maxpd	64(%rsp), %xmm11
	maxpd	%xmm11, %xmm14
	movapd	%xmm14, 896(%rsp)
	movapd	32(%rsp), %xmm12
	maxpd	16(%rsp), %xmm12
	maxpd	%xmm12, %xmm6
	movapd	%xmm6, 400(%rsp)
	movapd	(%rsp), %xmm14
	maxpd	96(%rsp), %xmm14
	maxpd	%xmm14, %xmm7
	movapd	%xmm7, 432(%rsp)
	movapd	656(%rsp), %xmm12
	movapd	%xmm12, %xmm15
	movapd	224(%rsp), %xmm11
	maxpd	%xmm11, %xmm15
	maxpd	%xmm15, %xmm5
	movapd	%xmm5, 464(%rsp)
	movapd	288(%rsp), %xmm9
	movapd	%xmm9, %xmm15
	movapd	256(%rsp), %xmm8
	maxpd	%xmm8, %xmm15
	movapd	%xmm3, %xmm0
	maxpd	%xmm15, %xmm0
	movapd	%xmm0, 512(%rsp)
	movapd	128(%rsp), %xmm7
	movapd	%xmm7, %xmm15
	movapd	272(%rsp), %xmm6
	maxpd	%xmm6, %xmm15
	movapd	%xmm10, %xmm0
	maxpd	%xmm15, %xmm0
	movapd	%xmm0, 528(%rsp)
	movaps	800(%rsp), %xmm10
	movaps	176(%rsp), %xmm0
	mulps	%xmm10, %xmm0
	cvtps2pd	%xmm0, %xmm5
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm2
	movaps	352(%rsp), %xmm15
	mulps	%xmm10, %xmm15
	movapd	48(%rsp), %xmm3
	movapd	%xmm3, %xmm0
	movapd	160(%rsp), %xmm1
	maxpd	%xmm1, %xmm0
	cvtps2pd	%xmm15, %xmm4
	movapd	80(%rsp), %xmm14
	maxpd	%xmm0, %xmm14
	movapd	%xmm14, 496(%rsp)
	movhlps	%xmm15, %xmm15
	cvtps2pd	%xmm15, %xmm15
	addpd	%xmm1, %xmm2
	movapd	%xmm2, 576(%rsp)
	addpd	%xmm3, %xmm15
	movapd	%xmm15, 592(%rsp)
	minpd	%xmm1, %xmm3
	movapd	%xmm3, 48(%rsp)
	movaps	208(%rsp), %xmm3
	mulps	%xmm10, %xmm3
	addpd	%xmm6, %xmm5
	movapd	%xmm5, 560(%rsp)
	addpd	%xmm7, %xmm4
	movapd	%xmm4, 208(%rsp)
	cvtps2pd	%xmm3, %xmm4
	minpd	%xmm6, %xmm7
	movapd	%xmm7, 128(%rsp)
	movhlps	%xmm3, %xmm3
	cvtps2pd	%xmm3, %xmm1
	addpd	%xmm8, %xmm1
	movapd	%xmm1, 544(%rsp)
	movaps	336(%rsp), %xmm1
	mulps	%xmm10, %xmm1
	cvtps2pd	%xmm1, %xmm2
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	addpd	%xmm9, %xmm1
	movapd	%xmm1, 176(%rsp)
	minpd	%xmm8, %xmm9
	movapd	%xmm9, %xmm3
	movaps	192(%rsp), %xmm0
	mulps	%xmm10, %xmm0
	cvtps2pd	%xmm0, %xmm6
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm5
	movapd	%xmm11, %xmm0
	addpd	%xmm11, %xmm4
	movapd	%xmm4, %xmm11
	movaps	304(%rsp), %xmm1
	mulps	%xmm10, %xmm1
	addpd	%xmm12, %xmm2
	movapd	%xmm2, %xmm14
	cvtps2pd	%xmm1, %xmm7
	minpd	%xmm0, %xmm12
	movapd	%xmm12, %xmm4
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	movapd	96(%rsp), %xmm0
	addpd	%xmm0, %xmm5
	movapd	%xmm5, 352(%rsp)
	movapd	(%rsp), %xmm5
	addpd	%xmm5, %xmm1
	movapd	%xmm1, 272(%rsp)
	minpd	%xmm0, %xmm5
	movaps	368(%rsp), %xmm1
	mulps	%xmm10, %xmm1
	movapd	16(%rsp), %xmm0
	addpd	%xmm0, %xmm6
	movapd	%xmm6, 288(%rsp)
	movapd	32(%rsp), %xmm6
	addpd	%xmm6, %xmm7
	movapd	%xmm7, (%rsp)
	cvtps2pd	%xmm1, %xmm9
	minpd	%xmm0, %xmm6
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	movapd	64(%rsp), %xmm0
	addpd	%xmm0, %xmm1
	movapd	%xmm1, 368(%rsp)
	movaps	320(%rsp), %xmm1
	mulps	%xmm10, %xmm1
	cvtps2pd	%xmm1, %xmm7
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm8
	movapd	144(%rsp), %xmm1
	addpd	%xmm1, %xmm8
	movapd	%xmm8, 160(%rsp)
	minpd	%xmm0, %xmm1
	movapd	112(%rsp), %xmm0
	addpd	%xmm0, %xmm9
	movapd	%xmm9, 304(%rsp)
	movapd	816(%rsp), %xmm8
	addpd	%xmm8, %xmm7
	movapd	%xmm7, 256(%rsp)
	minpd	%xmm0, %xmm8
	movaps	640(%rsp), %xmm7
	mulps	%xmm10, %xmm7
	cvtps2pd	%xmm7, %xmm12
	movapd	832(%rsp), %xmm0
	addpd	%xmm0, %xmm12
	minpd	%xmm8, %xmm0
	movhlps	%xmm7, %xmm7
	cvtps2pd	%xmm7, %xmm15
	addpd	864(%rsp), %xmm0
	movapd	848(%rsp), %xmm8
	addpd	%xmm8, %xmm15
	minpd	%xmm1, %xmm8
	addpd	896(%rsp), %xmm8
	movapd	%xmm8, %xmm1
	movaps	624(%rsp), %xmm8
	mulps	%xmm10, %xmm8
	cvtps2pd	%xmm8, %xmm9
	movapd	880(%rsp), %xmm7
	addpd	%xmm7, %xmm9
	movapd	%xmm9, 144(%rsp)
	minpd	%xmm6, %xmm7
	movhlps	%xmm8, %xmm8
	cvtps2pd	%xmm8, %xmm8
	addpd	400(%rsp), %xmm7
	movapd	%xmm7, %xmm6
	movapd	384(%rsp), %xmm7
	addpd	%xmm7, %xmm8
	movapd	%xmm8, 192(%rsp)
	minpd	%xmm5, %xmm7
	addpd	432(%rsp), %xmm7
	mulps	%xmm10, %xmm13
	cvtps2pd	%xmm13, %xmm8
	movapd	416(%rsp), %xmm5
	addpd	%xmm5, %xmm8
	movapd	%xmm8, 32(%rsp)
	minpd	%xmm4, %xmm5
	movhlps	%xmm13, %xmm13
	cvtps2pd	%xmm13, %xmm9
	addpd	464(%rsp), %xmm5
	movapd	%xmm5, %xmm8
	movapd	448(%rsp), %xmm4
	addpd	%xmm4, %xmm9
	movapd	%xmm9, 224(%rsp)
	minpd	%xmm3, %xmm4
	addpd	512(%rsp), %xmm4
	movapd	%xmm4, %xmm9
	movaps	608(%rsp), %xmm4
	mulps	%xmm10, %xmm4
	cvtps2pd	%xmm4, %xmm3
	movapd	480(%rsp), %xmm2
	addpd	%xmm2, %xmm3
	movapd	%xmm3, 336(%rsp)
	minpd	128(%rsp), %xmm2
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm3
	addpd	528(%rsp), %xmm2
	movapd	%xmm2, %xmm4
	movapd	80(%rsp), %xmm2
	addpd	%xmm2, %xmm3
	movapd	%xmm3, 320(%rsp)
	minpd	48(%rsp), %xmm2
	addpd	496(%rsp), %xmm2
	movapd	%xmm2, %xmm5
	cvtpd2ps	%xmm0, %xmm2
	cvtpd2ps	%xmm1, %xmm0
	cvtpd2ps	%xmm6, %xmm3
	cvtpd2ps	%xmm7, %xmm1
	unpcklpd	%xmm0, %xmm2
	movapd	%xmm2, 48(%rsp)
	unpcklpd	%xmm1, %xmm3
	movapd	%xmm3, 128(%rsp)
	cvtpd2ps	%xmm8, %xmm1
	cvtpd2ps	%xmm9, %xmm0
	cvtpd2ps	%xmm4, %xmm2
	unpcklpd	%xmm0, %xmm1
	movapd	%xmm1, 112(%rsp)
	cvtpd2ps	%xmm5, %xmm0
	unpcklpd	%xmm0, %xmm2
	movapd	%xmm2, 64(%rsp)
	cvtpd2ps	560(%rsp), %xmm2
	cvtpd2ps	576(%rsp), %xmm0
	cvtpd2ps	%xmm11, %xmm6
	cvtpd2ps	544(%rsp), %xmm1
	unpcklpd	%xmm0, %xmm2
	movapd	%xmm2, %xmm5
	unpcklpd	%xmm1, %xmm6
	cvtps2pd	%xmm1, %xmm7
	movaps	%xmm7, 560(%rsp)
	cvtps2pd	%xmm0, %xmm8
	movaps	%xmm8, 608(%rsp)
	cvtpd2ps	208(%rsp), %xmm0
	cvtpd2ps	592(%rsp), %xmm2
	cvtpd2ps	%xmm14, %xmm4
	unpcklpd	%xmm2, %xmm0
	movapd	%xmm0, %xmm3
	movapd	%xmm0, 208(%rsp)
	movapd	%xmm5, 96(%rsp)
	movapd	%xmm5, %xmm0
	cmpltps	%xmm3, %xmm0
	movaps	%xmm0, %xmm1
	unpcklps	%xmm0, %xmm0
	cvtps2pd	%xmm3, %xmm3
	movaps	%xmm3, 656(%rsp)
	andps	%xmm0, %xmm3
	cvtps2pd	%xmm5, %xmm5
	movaps	%xmm5, 640(%rsp)
	andnps	%xmm5, %xmm0
	orps	%xmm3, %xmm0
	cvtpd2ps	176(%rsp), %xmm3
	unpcklpd	%xmm3, %xmm4
	cvtps2pd	%xmm3, %xmm5
	movaps	%xmm5, 576(%rsp)
	cvtps2pd	%xmm2, %xmm2
	movaps	%xmm2, 624(%rsp)
	unpckhps	%xmm1, %xmm1
	andps	%xmm1, %xmm2
	andnps	%xmm8, %xmm1
	orps	%xmm2, %xmm1
	movapd	%xmm6, 16(%rsp)
	movapd	%xmm6, %xmm2
	movapd	%xmm4, 176(%rsp)
	cmpltps	%xmm4, %xmm2
	movaps	%xmm2, %xmm11
	unpcklps	%xmm2, %xmm2
	cvtps2pd	%xmm4, %xmm3
	movaps	%xmm3, 592(%rsp)
	andps	%xmm2, %xmm3
	cvtps2pd	%xmm6, %xmm4
	movaps	%xmm4, 544(%rsp)
	andnps	%xmm4, %xmm2
	orps	%xmm3, %xmm2
	unpckhps	%xmm11, %xmm11
	movaps	%xmm5, %xmm3
	andps	%xmm11, %xmm3
	andnps	%xmm7, %xmm11
	orps	%xmm3, %xmm11
	cvtpd2ps	288(%rsp), %xmm8
	cvtpd2ps	352(%rsp), %xmm5
	cvtpd2ps	(%rsp), %xmm7
	unpcklpd	%xmm5, %xmm8
	movapd	%xmm8, (%rsp)
	cvtpd2ps	272(%rsp), %xmm6
	unpcklpd	%xmm6, %xmm7
	movapd	%xmm7, 272(%rsp)
	movapd	%xmm8, %xmm3
	cmpltps	%xmm7, %xmm3
	movaps	%xmm3, %xmm4
	unpcklps	%xmm3, %xmm3
	cvtps2pd	%xmm7, %xmm7
	movaps	%xmm7, 288(%rsp)
	andps	%xmm3, %xmm7
	cvtps2pd	%xmm8, %xmm8
	movaps	%xmm8, 528(%rsp)
	andnps	%xmm8, %xmm3
	orps	%xmm7, %xmm3
	cvtpd2ps	304(%rsp), %xmm9
	cvtpd2ps	368(%rsp), %xmm7
	cvtps2pd	%xmm5, %xmm8
	movaps	%xmm8, 512(%rsp)
	cvtps2pd	%xmm6, %xmm5
	movaps	%xmm5, 304(%rsp)
	unpckhps	%xmm4, %xmm4
	andps	%xmm4, %xmm5
	andnps	%xmm8, %xmm4
	orps	%xmm5, %xmm4
	unpcklpd	%xmm7, %xmm9
	movapd	%xmm9, 80(%rsp)
	cvtps2pd	%xmm7, %xmm10
	movaps	%xmm10, 464(%rsp)
	cvtpd2ps	256(%rsp), %xmm8
	cvtpd2ps	160(%rsp), %xmm5
	unpcklpd	%xmm5, %xmm8
	movapd	%xmm8, 256(%rsp)
	movapd	%xmm9, %xmm6
	cmpltps	%xmm8, %xmm6
	movaps	%xmm6, %xmm7
	unpcklps	%xmm6, %xmm6
	cvtps2pd	%xmm8, %xmm8
	movaps	%xmm8, 160(%rsp)
	andps	%xmm6, %xmm8
	cvtps2pd	%xmm9, %xmm9
	movaps	%xmm9, 496(%rsp)
	andnps	%xmm9, %xmm6
	orps	%xmm8, %xmm6
	cvtps2pd	%xmm5, %xmm5
	movaps	%xmm5, 480(%rsp)
	unpckhps	%xmm7, %xmm7
	andps	%xmm7, %xmm5
	andnps	%xmm10, %xmm7
	orps	%xmm5, %xmm7
	cvtpd2ps	%xmm12, %xmm10
	cvtpd2ps	%xmm15, %xmm5
	cvtpd2ps	144(%rsp), %xmm9
	cvtpd2ps	192(%rsp), %xmm8
	unpcklpd	%xmm5, %xmm10
	movapd	%xmm10, 368(%rsp)
	cvtps2pd	%xmm5, %xmm5
	movapd	%xmm5, 384(%rsp)
	maxpd	%xmm7, %xmm5
	movapd	%xmm5, 432(%rsp)
	cvtps2pd	%xmm10, %xmm14
	movapd	%xmm14, %xmm5
	maxpd	%xmm6, %xmm5
	movapd	%xmm5, 192(%rsp)
	unpcklpd	%xmm8, %xmm9
	movapd	%xmm9, 352(%rsp)
	cvtps2pd	%xmm8, %xmm15
	movapd	%xmm15, %xmm5
	maxpd	%xmm4, %xmm5
	movapd	%xmm5, 448(%rsp)
	cvtps2pd	%xmm9, %xmm13
	movapd	%xmm13, %xmm4
	maxpd	%xmm3, %xmm4
	movapd	%xmm4, 144(%rsp)
	cvtpd2ps	32(%rsp), %xmm4
	cvtpd2ps	224(%rsp), %xmm3
	cvtpd2ps	336(%rsp), %xmm5
	unpcklpd	%xmm3, %xmm4
	movapd	%xmm4, 336(%rsp)
	cvtps2pd	%xmm3, %xmm12
	movapd	%xmm12, %xmm3
	maxpd	%xmm11, %xmm3
	movapd	%xmm3, 416(%rsp)
	cvtps2pd	%xmm4, %xmm11
	movapd	%xmm11, %xmm3
	maxpd	%xmm2, %xmm3
	movapd	%xmm3, 32(%rsp)
	cvtpd2ps	320(%rsp), %xmm2
	unpcklpd	%xmm2, %xmm5
	movapd	%xmm5, 320(%rsp)
	cvtps2pd	%xmm2, %xmm10
	movapd	%xmm10, %xmm2
	maxpd	%xmm1, %xmm2
	movapd	%xmm2, 400(%rsp)
	cvtps2pd	%xmm5, %xmm9
	movapd	%xmm9, %xmm1
	maxpd	%xmm0, %xmm1
	movapd	%xmm1, 224(%rsp)
	movaps	208(%rsp), %xmm7
	cmpltps	96(%rsp), %xmm7
	movaps	%xmm7, %xmm8
	unpcklps	%xmm7, %xmm7
	movaps	656(%rsp), %xmm0
	andps	%xmm7, %xmm0
	andnps	640(%rsp), %xmm7
	orps	%xmm0, %xmm7
	unpckhps	%xmm8, %xmm8
	movaps	624(%rsp), %xmm0
	andps	%xmm8, %xmm0
	andnps	608(%rsp), %xmm8
	orps	%xmm0, %xmm8
	movaps	176(%rsp), %xmm5
	cmpltps	16(%rsp), %xmm5
	movaps	%xmm5, %xmm6
	unpcklps	%xmm5, %xmm5
	movaps	592(%rsp), %xmm0
	andps	%xmm5, %xmm0
	andnps	544(%rsp), %xmm5
	orps	%xmm0, %xmm5
	unpckhps	%xmm6, %xmm6
	movaps	576(%rsp), %xmm0
	andps	%xmm6, %xmm0
	andnps	560(%rsp), %xmm6
	orps	%xmm0, %xmm6
	movaps	272(%rsp), %xmm2
	cmpltps	(%rsp), %xmm2
	movaps	%xmm2, %xmm3
	unpcklps	%xmm2, %xmm2
	movaps	288(%rsp), %xmm0
	andps	%xmm2, %xmm0
	andnps	528(%rsp), %xmm2
	orps	%xmm0, %xmm2
	unpckhps	%xmm3, %xmm3
	movaps	304(%rsp), %xmm0
	andps	%xmm3, %xmm0
	andnps	512(%rsp), %xmm3
	orps	%xmm0, %xmm3
	movaps	256(%rsp), %xmm0
	cmpltps	80(%rsp), %xmm0
	movaps	%xmm0, %xmm1
	unpcklps	%xmm0, %xmm0
	movaps	160(%rsp), %xmm4
	andps	%xmm0, %xmm4
	andnps	496(%rsp), %xmm0
	orps	%xmm4, %xmm0
	unpckhps	%xmm1, %xmm1
	movaps	480(%rsp), %xmm4
	andps	%xmm1, %xmm4
	andnps	464(%rsp), %xmm1
	orps	%xmm4, %xmm1
	movapd	384(%rsp), %xmm4
	minpd	%xmm1, %xmm4
	addpd	432(%rsp), %xmm4
	minpd	%xmm0, %xmm14
	addpd	192(%rsp), %xmm14
	minpd	%xmm3, %xmm15
	addpd	448(%rsp), %xmm15
	minpd	%xmm2, %xmm13
	addpd	144(%rsp), %xmm13
	minpd	%xmm6, %xmm12
	addpd	416(%rsp), %xmm12
	minpd	%xmm5, %xmm11
	addpd	32(%rsp), %xmm11
	minpd	%xmm8, %xmm10
	addpd	400(%rsp), %xmm10
	minpd	%xmm7, %xmm9
	addpd	224(%rsp), %xmm9
	cvtpd2ps	%xmm4, %xmm1
	cvtpd2ps	%xmm14, %xmm0
	cvtpd2ps	%xmm15, %xmm2
	cvtpd2ps	%xmm13, %xmm3
	unpcklpd	%xmm1, %xmm0
	unpcklpd	%xmm2, %xmm3
	cvtpd2ps	%xmm12, %xmm1
	cvtpd2ps	%xmm11, %xmm2
	cvtpd2ps	%xmm10, %xmm4
	unpcklpd	%xmm1, %xmm2
	cvtpd2ps	%xmm9, %xmm1
	unpcklpd	%xmm4, %xmm1
	movaps	.LCPI0_0(%rip), %xmm4
	movaps	64(%rsp), %xmm5
	addps	%xmm4, %xmm5
	addps	%xmm4, %xmm1
	divps	%xmm1, %xmm5
	movaps	%xmm5, 64(%rsp)
	movaps	112(%rsp), %xmm1
	addps	%xmm4, %xmm1
	addps	%xmm4, %xmm2
	divps	%xmm2, %xmm1
	movaps	%xmm1, %xmm6
	movaps	%xmm1, 112(%rsp)
	movaps	128(%rsp), %xmm1
	addps	%xmm4, %xmm1
	addps	%xmm4, %xmm3
	divps	%xmm3, %xmm1
	movaps	%xmm1, %xmm2
	movaps	%xmm1, 128(%rsp)
	movaps	48(%rsp), %xmm3
	addps	%xmm4, %xmm3
	addps	%xmm4, %xmm0
	divps	%xmm0, %xmm3
	movaps	%xmm3, 48(%rsp)
	movaps	80(%rsp), %xmm0
	mulps	%xmm0, %xmm3
	subps	%xmm0, %xmm3
	movaps	672(%rsp), %xmm4
	mulps	%xmm4, %xmm3
	addps	%xmm0, %xmm3
	movaps	(%rsp), %xmm0
	mulps	%xmm0, %xmm2
	subps	%xmm0, %xmm2
	mulps	%xmm4, %xmm2
	addps	%xmm0, %xmm2
	movaps	%xmm6, %xmm1
	movaps	16(%rsp), %xmm0
	mulps	%xmm0, %xmm1
	subps	%xmm0, %xmm1
	mulps	%xmm4, %xmm1
	movaps	%xmm4, %xmm6
	addps	%xmm0, %xmm1
	movaps	%xmm5, %xmm0
	movaps	96(%rsp), %xmm5
	mulps	%xmm5, %xmm0
	subps	%xmm5, %xmm0
	cvtps2pd	%xmm3, %xmm4
	mulps	%xmm6, %xmm0
	movhlps	%xmm3, %xmm3
	cvtps2pd	%xmm3, %xmm3
	addps	%xmm5, %xmm0
	movapd	.LCPI0_1(%rip), %xmm5
	minpd	%xmm5, %xmm4
	xorps	%xmm6, %xmm6
	cmpltpd	%xmm4, %xmm6
	andpd	%xmm4, %xmm6
	movapd	%xmm6, 224(%rsp)
	minpd	%xmm5, %xmm3
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm3, %xmm4
	andpd	%xmm3, %xmm4
	movapd	%xmm4, 192(%rsp)
	cvtps2pd	%xmm2, %xmm3
	minpd	%xmm5, %xmm3
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm3, %xmm4
	andpd	%xmm3, %xmm4
	movapd	%xmm4, 160(%rsp)
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm2
	minpd	%xmm5, %xmm2
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm2, %xmm3
	andpd	%xmm2, %xmm3
	movapd	%xmm3, 144(%rsp)
	cvtps2pd	%xmm1, %xmm2
	minpd	%xmm5, %xmm2
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm2, %xmm3
	andpd	%xmm2, %xmm3
	movapd	%xmm3, 32(%rsp)
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	minpd	%xmm5, %xmm1
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm1, %xmm3
	cvtps2pd	%xmm0, %xmm2
	andpd	%xmm1, %xmm3
	movapd	%xmm3, 80(%rsp)
	minpd	%xmm5, %xmm2
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm2, %xmm1
	andpd	%xmm2, %xmm1
	movapd	%xmm1, (%rsp)
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm1
	minpd	%xmm5, %xmm1
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	andpd	%xmm1, %xmm0
	movapd	%xmm0, 16(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 96(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	96(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 96(%rsp)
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
	movaps	32(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 80(%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movdqa	80(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 80(%rsp)
	movaps	144(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 32(%rsp)
	pshufd	$238, 144(%rsp), %xmm0
	callq	floor@PLT
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 32(%rsp)
	movaps	160(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 144(%rsp)
	pshufd	$238, 160(%rsp), %xmm0
	callq	floor@PLT
	movdqa	144(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 144(%rsp)
	movaps	192(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 160(%rsp)
	pshufd	$238, 192(%rsp), %xmm0
	callq	floor@PLT
	movdqa	160(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 160(%rsp)
	movaps	224(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 192(%rsp)
	pshufd	$238, 224(%rsp), %xmm0
	callq	floor@PLT
	movdqa	192(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	160(%rsp), %xmm1
	cvttpd2dq	144(%rsp), %xmm3
	cvttpd2dq	32(%rsp), %xmm2
	unpcklpd	%xmm1, %xmm0
	unpcklpd	%xmm2, %xmm3
	cvttpd2dq	80(%rsp), %xmm2
	cvttpd2dq	(%rsp), %xmm1
	cvttpd2dq	16(%rsp), %xmm4
	unpcklpd	%xmm1, %xmm2
	cvttpd2dq	96(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm4
	movapd	.LCPI0_2(%rip), %xmm1
	andpd	%xmm1, %xmm4
	andpd	%xmm1, %xmm2
	packuswb	%xmm4, %xmm2
	andpd	%xmm1, %xmm3
	andpd	%xmm1, %xmm0
	packuswb	%xmm0, %xmm3
	packuswb	%xmm3, %xmm2
	movaps	64(%rsp), %xmm0
	movaps	208(%rsp), %xmm1
	mulps	%xmm1, %xmm0
	movaps	112(%rsp), %xmm4
	movaps	176(%rsp), %xmm3
	mulps	%xmm3, %xmm4
	movaps	128(%rsp), %xmm5
	movaps	272(%rsp), %xmm6
	mulps	%xmm6, %xmm5
	movaps	48(%rsp), %xmm7
	movaps	256(%rsp), %xmm9
	mulps	%xmm9, %xmm7
	subps	%xmm9, %xmm7
	subps	%xmm6, %xmm5
	subps	%xmm3, %xmm4
	subps	%xmm1, %xmm0
	movaps	672(%rsp), %xmm8
	mulps	%xmm8, %xmm0
	mulps	%xmm8, %xmm4
	mulps	%xmm8, %xmm5
	mulps	%xmm8, %xmm7
	addps	%xmm3, %xmm4
	addps	%xmm1, %xmm0
	cvtps2pd	%xmm0, %xmm1
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm10
	cvtps2pd	%xmm4, %xmm3
	addps	%xmm9, %xmm7
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm4
	addps	%xmm6, %xmm5
	cvtps2pd	%xmm5, %xmm6
	movhlps	%xmm5, %xmm5
	cvtps2pd	%xmm5, %xmm5
	cvtps2pd	%xmm7, %xmm8
	movdqu	%xmm2, (%r12,%r13)
	movhlps	%xmm7, %xmm7
	cvtps2pd	%xmm7, %xmm2
	movapd	.LCPI0_1(%rip), %xmm7
	minpd	%xmm7, %xmm8
	minpd	%xmm7, %xmm2
	minpd	%xmm7, %xmm6
	minpd	%xmm7, %xmm5
	minpd	%xmm7, %xmm3
	minpd	%xmm7, %xmm4
	minpd	%xmm7, %xmm1
	minpd	%xmm7, %xmm10
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm8, %xmm7
	andpd	%xmm8, %xmm7
	movapd	%xmm7, 208(%rsp)
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm2, %xmm7
	andpd	%xmm2, %xmm7
	movapd	%xmm7, 176(%rsp)
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm6, %xmm2
	andpd	%xmm6, %xmm2
	movapd	%xmm2, 160(%rsp)
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm5, %xmm2
	andpd	%xmm5, %xmm2
	movapd	%xmm2, 144(%rsp)
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm2
	movapd	%xmm2, 32(%rsp)
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm4, %xmm2
	andpd	%xmm4, %xmm2
	movapd	%xmm2, 80(%rsp)
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, (%rsp)
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm10, %xmm0
	andpd	%xmm10, %xmm0
	movapd	%xmm0, 16(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 96(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	96(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 96(%rsp)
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
	movaps	32(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 80(%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movdqa	80(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 80(%rsp)
	movaps	144(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 32(%rsp)
	pshufd	$238, 144(%rsp), %xmm0
	callq	floor@PLT
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 32(%rsp)
	movaps	160(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 144(%rsp)
	pshufd	$238, 160(%rsp), %xmm0
	callq	floor@PLT
	movdqa	144(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 144(%rsp)
	movaps	176(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 160(%rsp)
	pshufd	$238, 176(%rsp), %xmm0
	callq	floor@PLT
	movdqa	160(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 160(%rsp)
	movaps	208(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 176(%rsp)
	pshufd	$238, 208(%rsp), %xmm0
	callq	floor@PLT
	movdqa	176(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	160(%rsp), %xmm1
	cvttpd2dq	144(%rsp), %xmm3
	cvttpd2dq	32(%rsp), %xmm2
	unpcklpd	%xmm1, %xmm0
	unpcklpd	%xmm2, %xmm3
	cvttpd2dq	80(%rsp), %xmm2
	cvttpd2dq	(%rsp), %xmm1
	cvttpd2dq	16(%rsp), %xmm4
	unpcklpd	%xmm1, %xmm2
	cvttpd2dq	96(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm4
	movapd	.LCPI0_2(%rip), %xmm1
	andpd	%xmm1, %xmm4
	andpd	%xmm1, %xmm2
	packuswb	%xmm4, %xmm2
	andpd	%xmm1, %xmm3
	andpd	%xmm1, %xmm0
	packuswb	%xmm0, %xmm3
	packuswb	%xmm3, %xmm2
	movaps	64(%rsp), %xmm0
	movaps	320(%rsp), %xmm9
	mulps	%xmm9, %xmm0
	movaps	112(%rsp), %xmm4
	movaps	336(%rsp), %xmm7
	mulps	%xmm7, %xmm4
	movaps	352(%rsp), %xmm6
	movaps	128(%rsp), %xmm10
	mulps	%xmm6, %xmm10
	movaps	48(%rsp), %xmm8
	movaps	368(%rsp), %xmm5
	mulps	%xmm5, %xmm8
	subps	%xmm5, %xmm8
	subps	%xmm6, %xmm10
	subps	%xmm7, %xmm4
	subps	%xmm9, %xmm0
	movaps	672(%rsp), %xmm1
	mulps	%xmm1, %xmm0
	mulps	%xmm1, %xmm4
	mulps	%xmm1, %xmm10
	mulps	%xmm1, %xmm8
	addps	%xmm7, %xmm4
	addps	%xmm9, %xmm0
	cvtps2pd	%xmm0, %xmm1
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm9
	cvtps2pd	%xmm4, %xmm3
	addps	%xmm5, %xmm8
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm4
	addps	%xmm6, %xmm10
	cvtps2pd	%xmm10, %xmm6
	movhlps	%xmm10, %xmm10
	cvtps2pd	%xmm10, %xmm5
	cvtps2pd	%xmm8, %xmm7
	movdqu	%xmm2, (%r14,%r13)
	movhlps	%xmm8, %xmm8
	cvtps2pd	%xmm8, %xmm2
	movapd	.LCPI0_1(%rip), %xmm8
	minpd	%xmm8, %xmm7
	minpd	%xmm8, %xmm2
	minpd	%xmm8, %xmm6
	minpd	%xmm8, %xmm5
	minpd	%xmm8, %xmm3
	minpd	%xmm8, %xmm4
	minpd	%xmm8, %xmm1
	minpd	%xmm8, %xmm9
	xorpd	%xmm8, %xmm8
	cmpltpd	%xmm7, %xmm8
	andpd	%xmm7, %xmm8
	movapd	%xmm8, 80(%rsp)
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm2, %xmm7
	andpd	%xmm2, %xmm7
	movapd	%xmm7, 32(%rsp)
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm6, %xmm2
	andpd	%xmm6, %xmm2
	movapd	%xmm2, (%rsp)
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm5, %xmm2
	andpd	%xmm5, %xmm2
	movapd	%xmm2, 16(%rsp)
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm2
	movapd	%xmm2, 96(%rsp)
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm4, %xmm2
	andpd	%xmm4, %xmm2
	movapd	%xmm2, 64(%rsp)
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, 112(%rsp)
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm9, %xmm0
	andpd	%xmm9, %xmm0
	movapd	%xmm0, 128(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 48(%rsp)
	pshufd	$238, 128(%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 48(%rsp)
	movaps	112(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 128(%rsp)
	pshufd	$238, 112(%rsp), %xmm0
	callq	floor@PLT
	movdqa	128(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 128(%rsp)
	movaps	64(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 112(%rsp)
	pshufd	$238, 64(%rsp), %xmm0
	callq	floor@PLT
	movdqa	112(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 112(%rsp)
	movaps	96(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 64(%rsp)
	pshufd	$238, 96(%rsp), %xmm0
	callq	floor@PLT
	movdqa	64(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 64(%rsp)
	movaps	16(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 96(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	96(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 96(%rsp)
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
	movapd	752(%rsp), %xmm10
	movapd	768(%rsp), %xmm9
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	(%rsp), %xmm1
	cvttpd2dq	16(%rsp), %xmm2
	unpcklpd	%xmm1, %xmm0
	cvttpd2dq	96(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm2
	cvttpd2dq	64(%rsp), %xmm1
	cvttpd2dq	112(%rsp), %xmm3
	cvttpd2dq	128(%rsp), %xmm4
	cvttpd2dq	48(%rsp), %xmm5
	unpcklpd	%xmm3, %xmm1
	unpcklpd	%xmm5, %xmm4
	movapd	.LCPI0_2(%rip), %xmm3
	andpd	%xmm3, %xmm4
	andpd	%xmm3, %xmm1
	packuswb	%xmm4, %xmm1
	andpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm0
	packuswb	%xmm0, %xmm2
	packuswb	%xmm2, %xmm1
	movdqu	%xmm1, (%rbx,%r13)
	addq	$16, %r13
	cmpq	%r13, %rbp
	jne	.LBB0_6
	movq	248(%rsp), %rsi
	cmpq	%rbp, %rsi
	movapd	720(%rsp), %xmm3
	movaps	704(%rsp), %xmm7
	movaps	688(%rsp), %xmm8
	movl	$0, %r15d
	movabsq	$281474976710640, %rax
	je	.LBB0_14
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%rbp, %r13
	addq	$12, %rax
	movq	%rax, %rbp
	andq	%rsi, %rbp
	shufps	$0, %xmm8, %xmm8
	movaps	%xmm8, 80(%rsp)
	movlhps	%xmm7, %xmm7
	movaps	%xmm7, 32(%rsp)
	movaps	736(%rsp), %xmm0
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, 128(%rsp)
	.p2align	4
.LBB0_10:
	movd	(%r12,%r13), %xmm0
	xorpd	%xmm1, %xmm1
	punpcklbw	%xmm1, %xmm0
	punpcklwd	%xmm1, %xmm0
	cvtdq2pd	%xmm0, %xmm2
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm8
	movd	(%r14,%r13), %xmm0
	punpcklbw	%xmm1, %xmm0
	punpcklwd	%xmm1, %xmm0
	cvtdq2pd	%xmm0, %xmm5
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm3
	movd	(%rbx,%r13), %xmm0
	punpcklbw	%xmm1, %xmm0
	punpcklwd	%xmm1, %xmm0
	cvtdq2pd	%xmm0, %xmm6
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm7
	movapd	%xmm9, %xmm0
	mulpd	%xmm8, %xmm0
	movapd	%xmm9, %xmm1
	mulpd	%xmm2, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm1
	cvtps2pd	%xmm1, %xmm1
	cvtps2pd	%xmm0, %xmm0
	subpd	%xmm2, %xmm1
	subpd	%xmm8, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	cvtpd2ps	%xmm1, %xmm1
	unpcklpd	%xmm0, %xmm1
	movaps	80(%rsp), %xmm13
	mulps	%xmm13, %xmm1
	cvtps2pd	%xmm1, %xmm0
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	addpd	%xmm2, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	addpd	%xmm8, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	unpcklpd	%xmm1, %xmm0
	cvtps2pd	%xmm0, %xmm4
	cvtps2pd	%xmm1, %xmm1
	movapd	%xmm10, %xmm9
	mulpd	%xmm3, %xmm9
	movapd	752(%rsp), %xmm10
	mulpd	%xmm5, %xmm10
	cvtpd2ps	%xmm10, %xmm10
	cvtpd2ps	%xmm9, %xmm9
	unpcklpd	%xmm9, %xmm10
	cvtps2pd	%xmm10, %xmm10
	cvtps2pd	%xmm9, %xmm9
	subpd	%xmm5, %xmm10
	subpd	%xmm3, %xmm9
	cvtpd2ps	%xmm9, %xmm9
	cvtpd2ps	%xmm10, %xmm10
	unpcklpd	%xmm9, %xmm10
	mulps	%xmm13, %xmm10
	cvtps2pd	%xmm10, %xmm9
	movhlps	%xmm10, %xmm10
	cvtps2pd	%xmm10, %xmm10
	addpd	%xmm5, %xmm9
	cvtpd2ps	%xmm9, %xmm11
	addpd	%xmm3, %xmm10
	cvtpd2ps	%xmm10, %xmm9
	unpcklpd	%xmm9, %xmm11
	cvtps2pd	%xmm11, %xmm10
	movapd	%xmm11, %xmm15
	cvtps2pd	%xmm9, %xmm9
	movapd	32(%rsp), %xmm12
	movapd	%xmm12, %xmm11
	mulpd	%xmm7, %xmm11
	mulpd	%xmm6, %xmm12
	cvtpd2ps	%xmm12, %xmm12
	cvtpd2ps	%xmm11, %xmm11
	unpcklpd	%xmm11, %xmm12
	cvtps2pd	%xmm12, %xmm12
	cvtps2pd	%xmm11, %xmm11
	subpd	%xmm6, %xmm12
	subpd	%xmm7, %xmm11
	cvtpd2ps	%xmm11, %xmm11
	cvtpd2ps	%xmm12, %xmm12
	unpcklpd	%xmm11, %xmm12
	mulps	%xmm13, %xmm12
	movapd	%xmm3, %xmm11
	maxpd	%xmm8, %xmm11
	movapd	%xmm5, %xmm13
	maxpd	%xmm2, %xmm13
	movapd	%xmm6, %xmm14
	maxpd	%xmm13, %xmm14
	movapd	%xmm7, %xmm13
	maxpd	%xmm11, %xmm13
	cvtps2pd	%xmm12, %xmm11
	minpd	%xmm8, %xmm3
	movhlps	%xmm12, %xmm12
	cvtps2pd	%xmm12, %xmm8
	addpd	%xmm7, %xmm8
	addpd	%xmm6, %xmm11
	cvtpd2ps	%xmm11, %xmm11
	cvtpd2ps	%xmm8, %xmm8
	unpcklpd	%xmm8, %xmm11
	movapd	%xmm11, 96(%rsp)
	minpd	%xmm2, %xmm5
	cvtps2pd	%xmm11, %xmm2
	cvtps2pd	%xmm8, %xmm8
	minpd	%xmm5, %xmm6
	addpd	%xmm14, %xmm6
	minpd	%xmm3, %xmm7
	addpd	%xmm13, %xmm7
	cvtpd2ps	%xmm6, %xmm11
	cvtpd2ps	%xmm7, %xmm3
	unpcklpd	%xmm3, %xmm11
	movapd	%xmm0, %xmm3
	movapd	%xmm15, 16(%rsp)
	cmpltps	%xmm15, %xmm3
	movaps	%xmm3, %xmm5
	unpckhps	%xmm3, %xmm5
	unpcklps	%xmm3, %xmm3
	movaps	%xmm10, %xmm6
	andps	%xmm3, %xmm6
	andnps	%xmm4, %xmm3
	orps	%xmm6, %xmm3
	movaps	%xmm9, %xmm6
	andps	%xmm5, %xmm6
	andnps	%xmm1, %xmm5
	orps	%xmm6, %xmm5
	movapd	%xmm8, %xmm6
	maxpd	%xmm5, %xmm6
	movapd	%xmm2, %xmm5
	maxpd	%xmm3, %xmm5
	movaps	%xmm15, %xmm3
	cmpltps	%xmm0, %xmm3
	movaps	%xmm3, %xmm7
	unpcklps	%xmm3, %xmm3
	andps	%xmm3, %xmm10
	andnps	%xmm4, %xmm3
	orps	%xmm10, %xmm3
	unpckhps	%xmm7, %xmm7
	andps	%xmm7, %xmm9
	andnps	%xmm1, %xmm7
	orps	%xmm9, %xmm7
	minpd	%xmm7, %xmm8
	addpd	%xmm6, %xmm8
	minpd	%xmm3, %xmm2
	addpd	%xmm5, %xmm2
	movaps	.LCPI0_0(%rip), %xmm3
	addps	%xmm3, %xmm11
	cvtpd2ps	%xmm8, %xmm1
	cvtpd2ps	%xmm2, %xmm2
	unpcklpd	%xmm1, %xmm2
	addps	%xmm3, %xmm2
	divps	%xmm2, %xmm11
	movaps	%xmm11, 112(%rsp)
	movaps	%xmm11, %xmm1
	mulps	%xmm0, %xmm1
	subps	%xmm0, %xmm1
	mulps	128(%rsp), %xmm1
	addps	%xmm0, %xmm1
	cvtps2pd	%xmm1, %xmm0
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	movapd	.LCPI0_1(%rip), %xmm2
	minpd	%xmm2, %xmm0
	minpd	%xmm2, %xmm1
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm0, %xmm2
	andpd	%xmm0, %xmm2
	movapd	%xmm2, 64(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	andpd	%xmm1, %xmm0
	movapd	%xmm0, (%rsp)
	callq	floor@PLT
	movapd	%xmm0, 48(%rsp)
	pshufd	$238, (%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 48(%rsp)
	movaps	64(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 64(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	48(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	movapd	.LCPI0_2(%rip), %xmm1
	andpd	%xmm1, %xmm0
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	movaps	112(%rsp), %xmm1
	movaps	16(%rsp), %xmm2
	mulps	%xmm2, %xmm1
	subps	%xmm2, %xmm1
	mulps	128(%rsp), %xmm1
	addps	%xmm2, %xmm1
	cvtps2pd	%xmm1, %xmm2
	movd	%xmm0, (%r12,%r13)
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm3
	movapd	.LCPI0_1(%rip), %xmm1
	minpd	%xmm1, %xmm2
	minpd	%xmm1, %xmm3
	pxor	%xmm0, %xmm0
	cmpltpd	%xmm3, %xmm0
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm2, %xmm1
	andpd	%xmm2, %xmm1
	movapd	%xmm1, 64(%rsp)
	andpd	%xmm3, %xmm0
	movapd	%xmm0, 16(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 48(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 48(%rsp)
	movaps	64(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 16(%rsp)
	pshufd	$238, 64(%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	48(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	andpd	.LCPI0_2(%rip), %xmm0
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	movaps	96(%rsp), %xmm1
	movaps	112(%rsp), %xmm2
	mulps	%xmm1, %xmm2
	subps	%xmm1, %xmm2
	mulps	128(%rsp), %xmm2
	addps	%xmm1, %xmm2
	cvtps2pd	%xmm2, %xmm1
	movd	%xmm0, (%r14,%r13)
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm3
	movapd	.LCPI0_1(%rip), %xmm2
	minpd	%xmm2, %xmm1
	minpd	%xmm2, %xmm3
	pxor	%xmm0, %xmm0
	cmpltpd	%xmm3, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, 112(%rsp)
	andpd	%xmm3, %xmm0
	movapd	%xmm0, 64(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 48(%rsp)
	pshufd	$238, 64(%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 48(%rsp)
	movaps	112(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 64(%rsp)
	pshufd	$238, 112(%rsp), %xmm0
	callq	floor@PLT
	movapd	752(%rsp), %xmm10
	movapd	768(%rsp), %xmm9
	movdqa	64(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	48(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	andpd	.LCPI0_2(%rip), %xmm0
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	movd	%xmm0, (%rbx,%r13)
	addq	$4, %r13
	cmpq	%r13, %rbp
	jne	.LBB0_10
	cmpq	%rbp, 248(%rsp)
	movapd	720(%rsp), %xmm3
	movaps	704(%rsp), %xmm7
	movaps	688(%rsp), %xmm8
	movl	$0, %r15d
	je	.LBB0_14
.LBB0_12:
	movaps	%xmm8, %xmm0
	shufps	$0, %xmm8, %xmm0
	movaps	%xmm0, 64(%rsp)
	movaps	736(%rsp), %xmm0
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, 96(%rsp)
	.p2align	4
.LBB0_13:
	movzbl	(%r12,%rbp), %eax
	movzbl	(%rbx,%rbp), %ecx
	xorps	%xmm0, %xmm0
	cvtsi2sd	%ecx, %xmm0
	movzbl	(%r14,%rbp), %ecx
	movd	%eax, %xmm1
	pinsrw	$2, %ecx, %xmm1
	cvtdq2pd	%xmm1, %xmm2
	movapd	%xmm3, %xmm1
	mulpd	%xmm2, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	subpd	%xmm2, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	mulps	64(%rsp), %xmm1
	cvtps2pd	%xmm1, %xmm1
	addpd	%xmm2, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	movapd	%xmm1, %xmm3
	xorps	%xmm5, %xmm5
	cvtss2sd	%xmm1, %xmm5
	movaps	%xmm1, %xmm4
	shufps	$85, %xmm1, %xmm4
	cvtss2sd	%xmm4, %xmm6
	movaps	%xmm7, %xmm4
	mulsd	%xmm0, %xmm4
	cvtsd2ss	%xmm4, %xmm4
	cvtss2sd	%xmm4, %xmm4
	shufps	$225, %xmm1, %xmm3
	subsd	%xmm0, %xmm4
	cvtsd2ss	%xmm4, %xmm4
	mulss	%xmm8, %xmm4
	cvtss2sd	%xmm4, %xmm4
	addsd	%xmm0, %xmm4
	cvtsd2ss	%xmm4, %xmm4
	movss	%xmm4, 48(%rsp)
	xorps	%xmm7, %xmm7
	cvtss2sd	%xmm4, %xmm7
	movapd	%xmm2, %xmm4
	shufpd	$1, %xmm2, %xmm4
	cmpltpd	%xmm2, %xmm4
	cmpltps	%xmm1, %xmm3
	movapd	%xmm2, %xmm8
	shufpd	$1, %xmm6, %xmm8
	movapd	%xmm4, %xmm6
	shufps	$94, %xmm3, %xmm6
	unpcklpd	%xmm5, %xmm2
	movapd	%xmm8, %xmm5
	andpd	%xmm6, %xmm5
	andnpd	%xmm2, %xmm6
	orpd	%xmm5, %xmm6
	unpcklpd	%xmm7, %xmm0
	movapd	%xmm0, %xmm5
	maxpd	%xmm6, %xmm5
	shufps	$4, %xmm3, %xmm4
	andpd	%xmm4, %xmm8
	andnpd	%xmm2, %xmm4
	orpd	%xmm8, %xmm4
	minpd	%xmm4, %xmm0
	addpd	%xmm5, %xmm0
	cvtpd2ps	%xmm0, %xmm2
	addps	.LCPI0_3(%rip), %xmm2
	movaps	%xmm2, %xmm0
	shufps	$85, %xmm2, %xmm0
	divss	%xmm0, %xmm2
	movaps	%xmm2, 128(%rsp)
	movaps	%xmm2, %xmm0
	shufps	$0, %xmm2, %xmm0
	mulps	%xmm1, %xmm0
	subps	%xmm1, %xmm0
	mulps	96(%rsp), %xmm0
	addps	%xmm1, %xmm0
	cvtps2pd	%xmm0, %xmm0
	minpd	.LCPI0_1(%rip), %xmm0
	movapd	%xmm0, 112(%rsp)
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm0, %xmm1
	movmskpd	%xmm1, %r13d
	callq	floor@PLT
	cvttsd2si	%xmm0, %eax
	testb	$1, %r13b
	cmovel	%r15d, %eax
	movb	%al, (%r12,%rbp)
	movapd	112(%rsp), %xmm0
	unpckhpd	%xmm0, %xmm0
	callq	floor@PLT
	cvttsd2si	%xmm0, %eax
	testb	$2, %r13b
	cmovel	%r15d, %eax
	movb	%al, (%r14,%rbp)
	movss	48(%rsp), %xmm0
	movaps	128(%rsp), %xmm1
	mulss	%xmm0, %xmm1
	subss	%xmm0, %xmm1
	mulss	736(%rsp), %xmm1
	addss	%xmm0, %xmm1
	xorps	%xmm0, %xmm0
	cvtss2sd	%xmm1, %xmm0
	minsd	.LCPI0_4(%rip), %xmm0
	xorps	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	callq	floor@PLT
	movapd	720(%rsp), %xmm3
	movaps	688(%rsp), %xmm8
	movaps	704(%rsp), %xmm7
	cvttsd2si	%xmm0, %eax
	movb	%al, (%rbx,%rbp)
	incq	%rbp
	cmpq	%rbp, 248(%rsp)
	jne	.LBB0_13
.LBB0_14:
	addq	$920, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_15:
	retq
.Lfunc_end0:
	.size	ouro_coltemp8_any, .Lfunc_end0-ouro_coltemp8_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
