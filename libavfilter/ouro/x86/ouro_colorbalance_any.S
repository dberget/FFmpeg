/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.quad	0x406fe00000000000
	.quad	0x406fe00000000000
.LCPI0_1:
	.long	0x3eaa7efa
	.long	0x3eaa7efa
	.long	0x3eaa7efa
	.long	0x3eaa7efa
.LCPI0_2:
	.long	0x40800000
	.long	0x40800000
	.long	0x40800000
	.long	0x40800000
.LCPI0_3:
	.long	0x3f000000
	.long	0x3f000000
	.long	0x3f000000
	.long	0x3f000000
.LCPI0_4:
	.quad	0x3ff0000000000000
	.quad	0x3ff0000000000000
.LCPI0_5:
	.quad	0x3fe6666660000000
	.quad	0x3fe6666660000000
.LCPI0_6:
	.long	0xbeaa7efa
	.long	0xbeaa7efa
	.long	0xbeaa7efa
	.long	0xbeaa7efa
.LCPI0_7:
	.long	0x3f800000
	.long	0x3f800000
	.long	0x3f800000
	.long	0x3f800000
.LCPI0_8:
	.long	0x3f333333
	.long	0x3f333333
	.long	0x3f333333
	.long	0x3f333333
.LCPI0_9:
	.long	0xbf800000
	.long	0xbf800000
	.long	0xbf800000
	.long	0xbf800000
.LCPI0_10:
	.long	0x4b000000
	.long	0x4b000000
	.long	0x4b000000
	.long	0x4b000000
.LCPI0_11:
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
.LCPI0_19:
	.long	0xbeaa7efa
	.long	0xbeaa7efa
	.zero	4
	.zero	4
.LCPI0_20:
	.long	0x40800000
	.long	0x40800000
	.zero	4
	.zero	4
.LCPI0_21:
	.long	0x3f000000
	.long	0x3f000000
	.zero	4
	.zero	4
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_12:
	.quad	0x406fe00000000000
.LCPI0_16:
	.quad	0x3ff0000000000000
.LCPI0_17:
	.quad	0x3fe6666660000000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_13:
	.long	0x3eaa7efa
.LCPI0_14:
	.long	0x40800000
.LCPI0_15:
	.long	0x3f000000
.LCPI0_18:
	.long	0x3f800000
.LCPI0_22:
	.long	0x3f333333
.LCPI0_23:
	.long	0xbf800000
.LCPI0_24:
	.long	0x4b000000
	.text
	.globl	ouro_colorbalance_any
	.p2align	4
	.type	ouro_colorbalance_any,@function
ouro_colorbalance_any:
	testq	%rsi, %rsi
	je	.LBB0_15
	pushq	%rbp
	pushq	%rbx
	subq	$472, %rsp
	movq	544(%rsp), %rax
	movq	528(%rsp), %rcx
	movq	512(%rsp), %r9
	movq	496(%rsp), %r10
	movss	(%r10), %xmm0
	movsd	4(%r10), %xmm1
	movss	12(%r10), %xmm2
	movsd	16(%r10), %xmm8
	movss	24(%r10), %xmm4
	movsd	28(%r10), %xmm5
	cmpq	$4, %rsi
	movaps	%xmm0, 352(%rsp)
	movaps	%xmm2, 336(%rsp)
	movaps	%xmm4, 320(%rsp)
	movaps	%xmm5, 448(%rsp)
	jae	.LBB0_3
	xorl	%r10d, %r10d
	movaps	%xmm1, %xmm15
	movaps	%xmm8, %xmm3
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %r11
	movaps	%xmm1, %xmm9
	shufps	$0, %xmm1, %xmm9
	movaps	%xmm1, 128(%rsp)
	movaps	%xmm1, %xmm14
	shufps	$85, %xmm1, %xmm14
	movaps	%xmm8, %xmm13
	shufps	$0, %xmm8, %xmm13
	movaps	%xmm8, 112(%rsp)
	shufps	$85, %xmm8, %xmm8
	movaps	%xmm5, %xmm6
	shufps	$0, %xmm5, %xmm6
	shufps	$85, %xmm5, %xmm5
	cmpq	$16, %rsi
	movaps	%xmm8, 208(%rsp)
	movaps	%xmm6, 192(%rsp)
	movaps	%xmm5, 176(%rsp)
	movaps	%xmm9, 96(%rsp)
	movaps	%xmm14, 160(%rsp)
	movaps	%xmm13, 144(%rsp)
	jae	.LBB0_5
	xorl	%r10d, %r10d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r10
	andq	%r11, %r10
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, 400(%rsp)
	shufps	$0, %xmm2, %xmm2
	movaps	%xmm2, 384(%rsp)
	shufps	$0, %xmm4, %xmm4
	movaps	%xmm4, 368(%rsp)
	xorl	%ebx, %ebx
	.p2align	4
.LBB0_6:
	movdqu	(%rdx,%rbx), %xmm8
	movdqa	%xmm8, %xmm2
	xorps	%xmm4, %xmm4
	punpckhbw	%xmm4, %xmm2
	movdqa	%xmm2, %xmm0
	punpckhwd	%xmm4, %xmm0
	cvtdq2pd	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm3
	punpcklwd	%xmm4, %xmm2
	cvtdq2pd	%xmm2, %xmm0
	pshufd	$238, %xmm2, %xmm2
	cvtdq2pd	%xmm2, %xmm2
	punpcklbw	%xmm4, %xmm8
	movdqa	%xmm8, %xmm5
	punpckhwd	%xmm4, %xmm5
	cvtdq2pd	%xmm5, %xmm4
	pshufd	$238, %xmm5, %xmm5
	cvtdq2pd	%xmm5, %xmm5
	movapd	.LCPI0_0(%rip), %xmm11
	divpd	%xmm11, %xmm5
	divpd	%xmm11, %xmm4
	divpd	%xmm11, %xmm2
	divpd	%xmm11, %xmm3
	divpd	%xmm11, %xmm1
	cvtpd2ps	%xmm1, %xmm7
	cvtpd2ps	%xmm3, %xmm1
	divpd	%xmm11, %xmm0
	unpcklpd	%xmm1, %xmm7
	cvtpd2ps	%xmm0, %xmm9
	cvtpd2ps	%xmm2, %xmm3
	cvtpd2ps	%xmm4, %xmm0
	movapd	%xmm0, -80(%rsp)
	cvtpd2ps	%xmm5, %xmm6
	cvtps2pd	%xmm7, %xmm12
	movaps	%xmm12, -16(%rsp)
	movapd	%xmm7, %xmm5
	movapd	%xmm7, 240(%rsp)
	cvtps2pd	%xmm3, %xmm10
	movaps	%xmm10, 64(%rsp)
	cvtps2pd	%xmm1, %xmm2
	movaps	%xmm2, -112(%rsp)
	movdqu	(%r8,%rbx), %xmm15
	movdqa	%xmm15, %xmm0
	xorpd	%xmm7, %xmm7
	punpckhbw	%xmm7, %xmm0
	movdqa	%xmm0, %xmm4
	punpckhwd	%xmm7, %xmm4
	cvtdq2pd	%xmm4, %xmm1
	unpcklpd	%xmm3, %xmm9
	pshufd	$238, %xmm4, %xmm3
	cvtdq2pd	%xmm3, %xmm3
	punpcklwd	%xmm7, %xmm0
	divpd	%xmm11, %xmm1
	cvtpd2ps	%xmm1, %xmm4
	divpd	%xmm11, %xmm3
	cvtpd2ps	%xmm3, %xmm1
	unpcklpd	%xmm1, %xmm4
	cvtps2pd	%xmm4, %xmm7
	movapd	%xmm4, 304(%rsp)
	cvtps2pd	%xmm1, %xmm3
	movaps	%xmm3, 48(%rsp)
	cmpltps	%xmm4, %xmm5
	movaps	%xmm5, %xmm4
	unpckhps	%xmm5, %xmm4
	unpcklps	%xmm5, %xmm5
	movaps	%xmm7, %xmm1
	andps	%xmm5, %xmm1
	andnps	%xmm12, %xmm5
	orps	%xmm1, %xmm5
	movaps	%xmm5, -128(%rsp)
	movaps	%xmm3, %xmm1
	andps	%xmm4, %xmm1
	andnps	%xmm2, %xmm4
	orps	%xmm1, %xmm4
	movaps	%xmm4, -96(%rsp)
	cvtdq2pd	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	divpd	%xmm11, %xmm0
	divpd	%xmm11, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm1
	movapd	%xmm1, 288(%rsp)
	movapd	%xmm9, 224(%rsp)
	movapd	%xmm9, %xmm4
	cmpltps	%xmm1, %xmm4
	movaps	%xmm4, %xmm14
	unpcklps	%xmm4, %xmm4
	cvtps2pd	%xmm1, %xmm12
	movaps	%xmm12, %xmm1
	andps	%xmm4, %xmm1
	cvtps2pd	%xmm9, %xmm2
	movaps	%xmm2, 80(%rsp)
	andnps	%xmm2, %xmm4
	orps	%xmm1, %xmm4
	movaps	%xmm4, -32(%rsp)
	xorps	%xmm4, %xmm4
	punpcklbw	%xmm4, %xmm15
	movdqa	%xmm15, %xmm1
	punpckhwd	%xmm4, %xmm1
	xorps	%xmm2, %xmm2
	cvtps2pd	%xmm0, %xmm13
	unpckhps	%xmm14, %xmm14
	movaps	%xmm13, %xmm0
	andps	%xmm14, %xmm0
	andnps	%xmm10, %xmm14
	cvtdq2pd	%xmm1, %xmm4
	orps	%xmm0, %xmm14
	movaps	%xmm14, -48(%rsp)
	pshufd	$238, %xmm1, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movapd	-80(%rsp), %xmm9
	unpcklpd	%xmm6, %xmm9
	movapd	%xmm9, -80(%rsp)
	divpd	%xmm11, %xmm4
	cvtpd2ps	%xmm4, %xmm1
	divpd	%xmm11, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm1
	movapd	%xmm1, 272(%rsp)
	movapd	%xmm9, %xmm14
	cmpltps	%xmm1, %xmm14
	movaps	%xmm14, %xmm10
	unpcklps	%xmm14, %xmm14
	cvtps2pd	%xmm1, %xmm5
	movaps	%xmm5, %xmm1
	andps	%xmm14, %xmm1
	cvtps2pd	%xmm9, %xmm4
	movaps	%xmm4, 32(%rsp)
	andnps	%xmm4, %xmm14
	orps	%xmm1, %xmm14
	punpcklwd	%xmm2, %xmm8
	cvtdq2pd	%xmm8, %xmm1
	pshufd	$238, %xmm8, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	divpd	%xmm11, %xmm4
	divpd	%xmm11, %xmm1
	cvtpd2ps	%xmm1, %xmm8
	cvtpd2ps	%xmm4, %xmm1
	cvtps2pd	%xmm6, %xmm6
	movaps	%xmm6, 16(%rsp)
	cvtps2pd	%xmm0, %xmm3
	unpckhps	%xmm10, %xmm10
	movaps	%xmm3, %xmm0
	andps	%xmm10, %xmm0
	andnps	%xmm6, %xmm10
	orps	%xmm0, %xmm10
	movaps	%xmm10, -64(%rsp)
	unpcklpd	%xmm1, %xmm8
	cvtps2pd	%xmm1, %xmm10
	movaps	%xmm10, 416(%rsp)
	punpcklwd	%xmm2, %xmm15
	cvtdq2pd	%xmm15, %xmm0
	pshufd	$238, %xmm15, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	divpd	%xmm11, %xmm1
	divpd	%xmm11, %xmm0
	cvtpd2ps	%xmm0, %xmm4
	cvtpd2ps	%xmm1, %xmm0
	unpcklpd	%xmm0, %xmm4
	movapd	%xmm4, 256(%rsp)
	movapd	%xmm8, %xmm6
	cmpltps	%xmm4, %xmm6
	movaps	%xmm6, %xmm9
	unpcklps	%xmm6, %xmm6
	cvtps2pd	%xmm4, %xmm2
	movaps	%xmm2, %xmm1
	andps	%xmm6, %xmm1
	cvtps2pd	%xmm8, %xmm11
	movaps	%xmm11, (%rsp)
	movapd	%xmm8, %xmm4
	movapd	%xmm8, 432(%rsp)
	andnps	%xmm11, %xmm6
	orps	%xmm1, %xmm6
	cvtps2pd	%xmm0, %xmm11
	unpckhps	%xmm9, %xmm9
	movaps	%xmm11, %xmm0
	andps	%xmm9, %xmm0
	andnps	%xmm10, %xmm9
	orps	%xmm0, %xmm9
	movaps	304(%rsp), %xmm8
	cmpltps	240(%rsp), %xmm8
	movaps	%xmm8, %xmm15
	unpcklps	%xmm8, %xmm8
	andps	%xmm8, %xmm7
	andnps	-16(%rsp), %xmm8
	orps	%xmm7, %xmm8
	unpckhps	%xmm15, %xmm15
	movaps	48(%rsp), %xmm0
	andps	%xmm15, %xmm0
	andnps	-112(%rsp), %xmm15
	orps	%xmm0, %xmm15
	movaps	288(%rsp), %xmm7
	cmpltps	224(%rsp), %xmm7
	movaps	%xmm7, %xmm10
	unpcklps	%xmm7, %xmm7
	andps	%xmm7, %xmm12
	andnps	80(%rsp), %xmm7
	orps	%xmm12, %xmm7
	unpckhps	%xmm10, %xmm10
	andps	%xmm10, %xmm13
	andnps	64(%rsp), %xmm10
	orps	%xmm13, %xmm10
	movaps	272(%rsp), %xmm12
	cmpltps	-80(%rsp), %xmm12
	movaps	%xmm12, %xmm13
	unpcklps	%xmm12, %xmm12
	andps	%xmm12, %xmm5
	andnps	32(%rsp), %xmm12
	orps	%xmm5, %xmm12
	unpckhps	%xmm13, %xmm13
	andps	%xmm13, %xmm3
	andnps	16(%rsp), %xmm13
	orps	%xmm3, %xmm13
	movaps	256(%rsp), %xmm1
	cmpltps	%xmm4, %xmm1
	movaps	%xmm1, %xmm3
	unpcklps	%xmm1, %xmm1
	andps	%xmm1, %xmm2
	andnps	(%rsp), %xmm1
	orps	%xmm2, %xmm1
	unpckhps	%xmm3, %xmm3
	andps	%xmm3, %xmm11
	andnps	416(%rsp), %xmm3
	orps	%xmm11, %xmm3
	movdqu	(%rdi,%rbx), %xmm4
	movdqa	%xmm4, %xmm2
	xorps	%xmm0, %xmm0
	punpcklbw	%xmm0, %xmm2
	movdqa	%xmm2, %xmm11
	punpcklwd	%xmm0, %xmm11
	cvtdq2pd	%xmm11, %xmm0
	pshufd	$238, %xmm11, %xmm11
	cvtdq2pd	%xmm11, %xmm11
	movapd	.LCPI0_0(%rip), %xmm5
	divpd	%xmm5, %xmm11
	divpd	%xmm5, %xmm0
	cvtpd2ps	%xmm0, %xmm5
	cvtpd2ps	%xmm11, %xmm0
	unpcklpd	%xmm0, %xmm5
	movapd	%xmm5, 80(%rsp)
	cvtps2pd	%xmm0, %xmm0
	maxpd	%xmm0, %xmm9
	minpd	%xmm0, %xmm3
	addpd	%xmm9, %xmm3
	cvtps2pd	%xmm5, %xmm0
	xorpd	%xmm5, %xmm5
	punpckhwd	%xmm5, %xmm2
	maxpd	%xmm0, %xmm6
	cvtdq2pd	%xmm2, %xmm9
	minpd	%xmm0, %xmm1
	pshufd	$238, %xmm2, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	addpd	%xmm6, %xmm1
	movapd	.LCPI0_0(%rip), %xmm6
	divpd	%xmm6, %xmm9
	cvtpd2ps	%xmm9, %xmm5
	divpd	%xmm6, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm5
	movapd	%xmm5, 64(%rsp)
	cvtps2pd	%xmm0, %xmm0
	movapd	-64(%rsp), %xmm2
	maxpd	%xmm0, %xmm2
	minpd	%xmm0, %xmm13
	addpd	%xmm2, %xmm13
	cvtps2pd	%xmm5, %xmm0
	maxpd	%xmm0, %xmm14
	minpd	%xmm0, %xmm12
	addpd	%xmm14, %xmm12
	xorpd	%xmm2, %xmm2
	punpckhbw	%xmm2, %xmm4
	movdqa	%xmm4, %xmm0
	punpcklwd	%xmm2, %xmm0
	xorpd	%xmm5, %xmm5
	cvtdq2pd	%xmm0, %xmm2
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	divpd	%xmm6, %xmm0
	divpd	%xmm6, %xmm2
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm2
	movapd	%xmm2, 48(%rsp)
	cvtps2pd	%xmm0, %xmm0
	movapd	-48(%rsp), %xmm9
	maxpd	%xmm0, %xmm9
	minpd	%xmm0, %xmm10
	addpd	%xmm9, %xmm10
	cvtps2pd	%xmm2, %xmm0
	punpckhwd	%xmm5, %xmm4
	movapd	-32(%rsp), %xmm5
	maxpd	%xmm0, %xmm5
	cvtdq2pd	%xmm4, %xmm2
	minpd	%xmm0, %xmm7
	pshufd	$238, %xmm4, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	addpd	%xmm5, %xmm7
	divpd	%xmm6, %xmm2
	cvtpd2ps	%xmm2, %xmm2
	divpd	%xmm6, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm2
	movapd	%xmm2, 32(%rsp)
	cvtps2pd	%xmm0, %xmm0
	movapd	-96(%rsp), %xmm4
	maxpd	%xmm0, %xmm4
	minpd	%xmm0, %xmm15
	addpd	%xmm4, %xmm15
	cvtps2pd	%xmm2, %xmm0
	movapd	-128(%rsp), %xmm2
	maxpd	%xmm0, %xmm2
	minpd	%xmm0, %xmm8
	addpd	%xmm2, %xmm8
	cvtpd2ps	%xmm3, %xmm0
	cvtpd2ps	%xmm1, %xmm2
	cvtpd2ps	%xmm13, %xmm1
	unpcklpd	%xmm0, %xmm2
	movapd	%xmm2, %xmm6
	cvtpd2ps	%xmm12, %xmm0
	unpcklpd	%xmm1, %xmm0
	movapd	%xmm0, %xmm4
	cvtpd2ps	%xmm10, %xmm0
	cvtpd2ps	%xmm7, %xmm3
	cvtpd2ps	%xmm15, %xmm1
	cvtpd2ps	%xmm8, %xmm2
	unpcklpd	%xmm0, %xmm3
	movapd	%xmm3, %xmm5
	unpcklpd	%xmm1, %xmm2
	movapd	%xmm2, %xmm8
	movaps	.LCPI0_1(%rip), %xmm1
	movaps	%xmm1, %xmm0
	movaps	%xmm1, %xmm7
	subps	%xmm6, %xmm0
	movaps	%xmm6, %xmm12
	movaps	.LCPI0_2(%rip), %xmm9
	mulps	%xmm9, %xmm0
	movaps	.LCPI0_3(%rip), %xmm11
	addps	%xmm11, %xmm0
	cvtps2pd	%xmm0, %xmm2
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm1
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	andpd	%xmm1, %xmm0
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm2, %xmm1
	andpd	%xmm2, %xmm1
	movaps	%xmm7, %xmm2
	subps	%xmm4, %xmm2
	movaps	%xmm4, %xmm13
	mulps	%xmm9, %xmm2
	addps	%xmm11, %xmm2
	cvtps2pd	%xmm2, %xmm4
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm3
	xorps	%xmm2, %xmm2
	cmpltpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm2
	movaps	%xmm7, %xmm3
	subps	%xmm5, %xmm3
	movaps	%xmm5, %xmm14
	movaps	%xmm5, -16(%rsp)
	mulps	%xmm9, %xmm3
	addps	%xmm11, %xmm3
	cvtps2pd	%xmm3, %xmm6
	movhlps	%xmm3, %xmm3
	cvtps2pd	%xmm3, %xmm5
	xorps	%xmm3, %xmm3
	cmpltpd	%xmm4, %xmm3
	andpd	%xmm4, %xmm3
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm5, %xmm4
	andpd	%xmm5, %xmm4
	subps	%xmm8, %xmm7
	movaps	%xmm8, %xmm10
	movaps	%xmm8, -112(%rsp)
	mulps	%xmm9, %xmm7
	addps	%xmm11, %xmm7
	xorpd	%xmm5, %xmm5
	cmpltpd	%xmm6, %xmm5
	cvtps2pd	%xmm7, %xmm8
	andpd	%xmm6, %xmm5
	movhlps	%xmm7, %xmm7
	cvtps2pd	%xmm7, %xmm7
	xorpd	%xmm6, %xmm6
	cmpltpd	%xmm7, %xmm6
	andpd	%xmm7, %xmm6
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm8, %xmm7
	andpd	%xmm8, %xmm7
	movapd	.LCPI0_4(%rip), %xmm15
	minpd	%xmm15, %xmm7
	minpd	%xmm15, %xmm6
	movapd	.LCPI0_5(%rip), %xmm8
	mulpd	%xmm8, %xmm6
	mulpd	%xmm8, %xmm7
	cvtpd2ps	%xmm7, %xmm7
	cvtpd2ps	%xmm6, %xmm6
	unpcklpd	%xmm6, %xmm7
	movapd	%xmm7, -96(%rsp)
	minpd	%xmm15, %xmm5
	minpd	%xmm15, %xmm4
	mulpd	%xmm8, %xmm5
	cvtpd2ps	%xmm5, %xmm5
	mulpd	%xmm8, %xmm4
	cvtpd2ps	%xmm4, %xmm4
	unpcklpd	%xmm4, %xmm5
	movapd	%xmm5, -32(%rsp)
	minpd	%xmm15, %xmm3
	minpd	%xmm15, %xmm2
	minpd	%xmm15, %xmm1
	minpd	%xmm15, %xmm0
	mulpd	%xmm8, %xmm0
	mulpd	%xmm8, %xmm1
	mulpd	%xmm8, %xmm2
	mulpd	%xmm8, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm2, %xmm3
	movapd	%xmm3, -64(%rsp)
	unpcklpd	%xmm0, %xmm1
	movapd	%xmm1, -48(%rsp)
	movaps	%xmm12, %xmm5
	movaps	%xmm12, (%rsp)
	movaps	%xmm12, %xmm1
	movaps	.LCPI0_6(%rip), %xmm8
	addps	%xmm8, %xmm1
	mulps	%xmm9, %xmm1
	movaps	%xmm11, %xmm3
	addps	%xmm11, %xmm1
	cvtps2pd	%xmm1, %xmm0
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, -128(%rsp)
	xorps	%xmm12, %xmm12
	cmpltpd	%xmm0, %xmm12
	andpd	%xmm0, %xmm12
	movaps	%xmm13, %xmm4
	movaps	%xmm13, 16(%rsp)
	movaps	%xmm13, %xmm0
	addps	%xmm8, %xmm0
	mulps	%xmm9, %xmm0
	addps	%xmm11, %xmm0
	cvtps2pd	%xmm0, %xmm1
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm0
	xorps	%xmm11, %xmm11
	cmpltpd	%xmm0, %xmm11
	andpd	%xmm0, %xmm11
	movaps	%xmm14, %xmm0
	addps	%xmm8, %xmm0
	mulps	%xmm9, %xmm0
	addps	%xmm3, %xmm0
	cvtps2pd	%xmm0, %xmm2
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm0
	xorps	%xmm14, %xmm14
	cmpltpd	%xmm1, %xmm14
	andpd	%xmm1, %xmm14
	xorpd	%xmm15, %xmm15
	cmpltpd	%xmm0, %xmm15
	andpd	%xmm0, %xmm15
	movaps	%xmm10, %xmm1
	addps	%xmm8, %xmm1
	mulps	%xmm9, %xmm1
	movaps	%xmm9, %xmm7
	addps	%xmm3, %xmm1
	xorps	%xmm10, %xmm10
	cmpltpd	%xmm2, %xmm10
	cvtps2pd	%xmm1, %xmm0
	andpd	%xmm2, %xmm10
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	xorps	%xmm9, %xmm9
	cmpltpd	%xmm1, %xmm9
	andpd	%xmm1, %xmm9
	xorps	%xmm13, %xmm13
	cmpltpd	%xmm0, %xmm13
	movaps	.LCPI0_7(%rip), %xmm6
	movaps	%xmm6, %xmm2
	subps	%xmm5, %xmm2
	addps	%xmm8, %xmm2
	mulps	%xmm7, %xmm2
	movaps	%xmm3, %xmm1
	addps	%xmm3, %xmm2
	cvtps2pd	%xmm2, %xmm5
	andpd	%xmm0, %xmm13
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm0
	xorps	%xmm8, %xmm8
	cmpltpd	%xmm0, %xmm8
	andpd	%xmm0, %xmm8
	movaps	%xmm6, %xmm0
	subps	%xmm4, %xmm0
	movaps	.LCPI0_6(%rip), %xmm4
	addps	%xmm4, %xmm0
	movaps	%xmm7, %xmm3
	mulps	%xmm7, %xmm0
	addps	%xmm1, %xmm0
	xorps	%xmm7, %xmm7
	cmpltpd	%xmm5, %xmm7
	cvtps2pd	%xmm0, %xmm2
	andpd	%xmm5, %xmm7
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm0
	xorpd	%xmm5, %xmm5
	cmpltpd	%xmm0, %xmm5
	andpd	%xmm0, %xmm5
	movaps	%xmm6, %xmm0
	subps	-16(%rsp), %xmm0
	addps	%xmm4, %xmm0
	mulps	%xmm3, %xmm0
	movaps	%xmm3, %xmm6
	addps	%xmm1, %xmm0
	xorps	%xmm4, %xmm4
	cmpltpd	%xmm2, %xmm4
	cvtps2pd	%xmm0, %xmm1
	andpd	%xmm2, %xmm4
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm0
	xorps	%xmm3, %xmm3
	cmpltpd	%xmm0, %xmm3
	andpd	%xmm0, %xmm3
	movaps	.LCPI0_7(%rip), %xmm0
	subps	-112(%rsp), %xmm0
	addps	.LCPI0_6(%rip), %xmm0
	mulps	%xmm6, %xmm0
	addps	.LCPI0_3(%rip), %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	cvtps2pd	%xmm0, %xmm6
	andpd	%xmm1, %xmm2
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm0
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm0, %xmm1
	andpd	%xmm0, %xmm1
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm6, %xmm0
	andpd	%xmm6, %xmm0
	movapd	.LCPI0_4(%rip), %xmm6
	minpd	%xmm6, %xmm13
	minpd	%xmm6, %xmm0
	mulpd	%xmm13, %xmm0
	minpd	%xmm6, %xmm9
	minpd	%xmm6, %xmm1
	mulpd	%xmm9, %xmm1
	minpd	%xmm6, %xmm10
	minpd	%xmm6, %xmm2
	mulpd	%xmm10, %xmm2
	minpd	%xmm6, %xmm15
	minpd	%xmm6, %xmm3
	mulpd	%xmm15, %xmm3
	minpd	%xmm6, %xmm14
	minpd	%xmm6, %xmm4
	mulpd	%xmm14, %xmm4
	minpd	%xmm6, %xmm11
	minpd	%xmm6, %xmm5
	mulpd	%xmm11, %xmm5
	minpd	%xmm6, %xmm12
	minpd	%xmm6, %xmm7
	mulpd	%xmm12, %xmm7
	movapd	-128(%rsp), %xmm9
	minpd	%xmm6, %xmm9
	minpd	%xmm6, %xmm8
	movapd	%xmm6, %xmm13
	mulpd	%xmm9, %xmm8
	cvtpd2ps	%xmm0, %xmm12
	cvtpd2ps	%xmm1, %xmm0
	cvtpd2ps	%xmm2, %xmm1
	unpcklpd	%xmm0, %xmm12
	cvtpd2ps	%xmm3, %xmm0
	unpcklpd	%xmm0, %xmm1
	movapd	%xmm1, -128(%rsp)
	cvtpd2ps	%xmm4, %xmm15
	cvtpd2ps	%xmm5, %xmm0
	cvtpd2ps	%xmm7, %xmm14
	cvtpd2ps	%xmm8, %xmm1
	unpcklpd	%xmm0, %xmm15
	unpcklpd	%xmm1, %xmm14
	movaps	(%rsp), %xmm0
	movaps	.LCPI0_1(%rip), %xmm8
	addps	%xmm8, %xmm0
	movaps	.LCPI0_9(%rip), %xmm7
	addps	%xmm7, %xmm0
	movaps	.LCPI0_2(%rip), %xmm11
	mulps	%xmm11, %xmm0
	movaps	.LCPI0_3(%rip), %xmm10
	addps	%xmm10, %xmm0
	cvtps2pd	%xmm0, %xmm2
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm1
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	andpd	%xmm1, %xmm0
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm2, %xmm1
	andpd	%xmm2, %xmm1
	movaps	16(%rsp), %xmm2
	addps	%xmm8, %xmm2
	addps	%xmm7, %xmm2
	mulps	%xmm11, %xmm2
	addps	%xmm10, %xmm2
	cvtps2pd	%xmm2, %xmm4
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm2
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm2, %xmm3
	andpd	%xmm2, %xmm3
	movaps	-16(%rsp), %xmm2
	addps	%xmm8, %xmm2
	addps	%xmm7, %xmm2
	mulps	%xmm11, %xmm2
	addps	%xmm10, %xmm2
	cvtps2pd	%xmm2, %xmm6
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm5
	xorps	%xmm2, %xmm2
	cmpltpd	%xmm4, %xmm2
	andpd	%xmm4, %xmm2
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm5, %xmm4
	andpd	%xmm5, %xmm4
	movaps	-112(%rsp), %xmm9
	addps	%xmm8, %xmm9
	addps	%xmm7, %xmm9
	mulps	%xmm11, %xmm9
	addps	%xmm10, %xmm9
	xorpd	%xmm5, %xmm5
	cmpltpd	%xmm6, %xmm5
	cvtps2pd	%xmm9, %xmm8
	andpd	%xmm6, %xmm5
	movhlps	%xmm9, %xmm9
	cvtps2pd	%xmm9, %xmm6
	xorps	%xmm7, %xmm7
	cmpltpd	%xmm6, %xmm7
	andpd	%xmm6, %xmm7
	xorpd	%xmm6, %xmm6
	cmpltpd	%xmm8, %xmm6
	andpd	%xmm8, %xmm6
	minpd	%xmm13, %xmm6
	minpd	%xmm13, %xmm7
	movapd	.LCPI0_5(%rip), %xmm8
	mulpd	%xmm8, %xmm7
	mulpd	%xmm8, %xmm6
	cvtpd2ps	%xmm6, %xmm6
	cvtpd2ps	%xmm7, %xmm7
	unpcklpd	%xmm7, %xmm6
	minpd	%xmm13, %xmm5
	minpd	%xmm13, %xmm4
	mulpd	%xmm8, %xmm5
	cvtpd2ps	%xmm5, %xmm9
	mulpd	%xmm8, %xmm4
	cvtpd2ps	%xmm4, %xmm4
	unpcklpd	%xmm4, %xmm9
	minpd	%xmm13, %xmm2
	minpd	%xmm13, %xmm3
	minpd	%xmm13, %xmm1
	minpd	%xmm13, %xmm0
	mulpd	%xmm8, %xmm0
	mulpd	%xmm8, %xmm1
	mulpd	%xmm8, %xmm3
	mulpd	%xmm8, %xmm2
	cvtpd2ps	%xmm2, %xmm10
	cvtpd2ps	%xmm3, %xmm2
	cvtpd2ps	%xmm1, %xmm11
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm2, %xmm10
	unpcklpd	%xmm0, %xmm11
	movaps	400(%rsp), %xmm4
	movaps	%xmm4, %xmm1
	mulps	-96(%rsp), %xmm1
	addps	32(%rsp), %xmm1
	movaps	%xmm4, %xmm2
	mulps	-32(%rsp), %xmm2
	addps	48(%rsp), %xmm2
	movaps	%xmm4, %xmm3
	mulps	-64(%rsp), %xmm3
	addps	64(%rsp), %xmm3
	mulps	-48(%rsp), %xmm4
	addps	80(%rsp), %xmm4
	movaps	.LCPI0_8(%rip), %xmm7
	mulps	%xmm7, %xmm12
	movaps	%xmm12, -112(%rsp)
	movaps	96(%rsp), %xmm8
	movaps	%xmm8, %xmm0
	mulps	%xmm12, %xmm0
	addps	%xmm1, %xmm0
	movaps	-128(%rsp), %xmm5
	mulps	%xmm7, %xmm5
	movaps	%xmm5, -128(%rsp)
	movaps	%xmm8, %xmm1
	mulps	%xmm5, %xmm1
	addps	%xmm2, %xmm1
	mulps	%xmm7, %xmm15
	movaps	%xmm8, %xmm5
	mulps	%xmm15, %xmm5
	addps	%xmm3, %xmm5
	mulps	%xmm7, %xmm14
	movaps	%xmm8, %xmm2
	mulps	%xmm14, %xmm2
	addps	%xmm4, %xmm2
	movaps	160(%rsp), %xmm4
	movaps	%xmm4, %xmm7
	mulps	%xmm11, %xmm7
	addps	%xmm2, %xmm7
	movaps	%xmm4, %xmm2
	mulps	%xmm10, %xmm2
	addps	%xmm5, %xmm2
	movaps	%xmm4, %xmm3
	mulps	%xmm9, %xmm3
	addps	%xmm1, %xmm3
	mulps	%xmm6, %xmm4
	addps	%xmm0, %xmm4
	cvtps2pd	%xmm7, %xmm5
	movhlps	%xmm7, %xmm7
	cvtps2pd	%xmm7, %xmm1
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	andpd	%xmm1, %xmm0
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm5, %xmm1
	andpd	%xmm5, %xmm1
	cvtps2pd	%xmm2, %xmm5
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm7
	xorps	%xmm2, %xmm2
	cmpltpd	%xmm7, %xmm2
	andpd	%xmm7, %xmm2
	cvtps2pd	%xmm3, %xmm7
	movhlps	%xmm3, %xmm3
	cvtps2pd	%xmm3, %xmm8
	xorps	%xmm3, %xmm3
	cmpltpd	%xmm5, %xmm3
	andpd	%xmm5, %xmm3
	xorps	%xmm12, %xmm12
	cmpltpd	%xmm8, %xmm12
	andpd	%xmm8, %xmm12
	xorpd	%xmm5, %xmm5
	cmpltpd	%xmm7, %xmm5
	cvtps2pd	%xmm4, %xmm8
	andpd	%xmm7, %xmm5
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm7
	xorps	%xmm4, %xmm4
	cmpltpd	%xmm7, %xmm4
	andpd	%xmm7, %xmm4
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm8, %xmm7
	andpd	%xmm8, %xmm7
	minpd	%xmm13, %xmm7
	minpd	%xmm13, %xmm4
	movapd	.LCPI0_0(%rip), %xmm8
	mulpd	%xmm8, %xmm4
	mulpd	%xmm8, %xmm7
	cvtpd2ps	%xmm7, %xmm7
	cvtpd2ps	%xmm4, %xmm4
	unpcklpd	%xmm4, %xmm7
	minpd	%xmm13, %xmm5
	minpd	%xmm13, %xmm12
	mulpd	%xmm8, %xmm5
	cvtpd2ps	%xmm5, %xmm4
	mulpd	%xmm8, %xmm12
	cvtpd2ps	%xmm12, %xmm5
	unpcklpd	%xmm5, %xmm4
	minpd	%xmm13, %xmm3
	minpd	%xmm13, %xmm2
	minpd	%xmm13, %xmm1
	minpd	%xmm13, %xmm0
	mulpd	%xmm8, %xmm0
	mulpd	%xmm8, %xmm1
	mulpd	%xmm8, %xmm2
	mulpd	%xmm8, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm2, %xmm3
	unpcklpd	%xmm0, %xmm1
	movaps	.LCPI0_10(%rip), %xmm2
	addps	%xmm2, %xmm4
	addps	%xmm2, %xmm7
	movaps	.LCPI0_11(%rip), %xmm0
	andps	%xmm0, %xmm7
	andps	%xmm0, %xmm4
	packuswb	%xmm7, %xmm4
	addps	%xmm2, %xmm1
	addps	%xmm2, %xmm3
	andps	%xmm0, %xmm3
	andps	%xmm0, %xmm1
	packuswb	%xmm3, %xmm1
	packuswb	%xmm4, %xmm1
	movdqu	%xmm1, (%r9,%rbx)
	movaps	384(%rsp), %xmm3
	movaps	%xmm3, %xmm0
	mulps	-96(%rsp), %xmm0
	addps	240(%rsp), %xmm0
	movaps	%xmm3, %xmm1
	mulps	-32(%rsp), %xmm1
	addps	224(%rsp), %xmm1
	movaps	%xmm3, %xmm2
	mulps	-64(%rsp), %xmm2
	addps	-80(%rsp), %xmm2
	mulps	-48(%rsp), %xmm3
	addps	432(%rsp), %xmm3
	movaps	144(%rsp), %xmm4
	movaps	%xmm4, %xmm5
	mulps	-112(%rsp), %xmm5
	addps	%xmm0, %xmm5
	movaps	%xmm4, %xmm0
	mulps	-128(%rsp), %xmm0
	addps	%xmm1, %xmm0
	movaps	%xmm4, %xmm1
	mulps	%xmm15, %xmm1
	addps	%xmm2, %xmm1
	movaps	%xmm4, %xmm2
	mulps	%xmm14, %xmm2
	addps	%xmm3, %xmm2
	movaps	208(%rsp), %xmm4
	movaps	%xmm4, %xmm7
	mulps	%xmm11, %xmm7
	addps	%xmm2, %xmm7
	movaps	%xmm4, %xmm2
	mulps	%xmm10, %xmm2
	addps	%xmm1, %xmm2
	movaps	%xmm4, %xmm3
	mulps	%xmm9, %xmm3
	addps	%xmm0, %xmm3
	mulps	%xmm6, %xmm4
	addps	%xmm5, %xmm4
	cvtps2pd	%xmm7, %xmm5
	movhlps	%xmm7, %xmm7
	cvtps2pd	%xmm7, %xmm1
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	andpd	%xmm1, %xmm0
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm5, %xmm1
	andpd	%xmm5, %xmm1
	cvtps2pd	%xmm2, %xmm5
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm7
	xorps	%xmm2, %xmm2
	cmpltpd	%xmm7, %xmm2
	andpd	%xmm7, %xmm2
	cvtps2pd	%xmm3, %xmm7
	movhlps	%xmm3, %xmm3
	cvtps2pd	%xmm3, %xmm8
	xorps	%xmm3, %xmm3
	cmpltpd	%xmm5, %xmm3
	andpd	%xmm5, %xmm3
	xorpd	%xmm12, %xmm12
	cmpltpd	%xmm8, %xmm12
	andpd	%xmm8, %xmm12
	xorpd	%xmm5, %xmm5
	cmpltpd	%xmm7, %xmm5
	cvtps2pd	%xmm4, %xmm8
	andpd	%xmm7, %xmm5
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm7
	xorps	%xmm4, %xmm4
	cmpltpd	%xmm7, %xmm4
	andpd	%xmm7, %xmm4
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm8, %xmm7
	andpd	%xmm8, %xmm7
	minpd	%xmm13, %xmm7
	minpd	%xmm13, %xmm4
	movapd	.LCPI0_0(%rip), %xmm8
	mulpd	%xmm8, %xmm4
	mulpd	%xmm8, %xmm7
	cvtpd2ps	%xmm7, %xmm7
	cvtpd2ps	%xmm4, %xmm4
	unpcklpd	%xmm4, %xmm7
	minpd	%xmm13, %xmm5
	minpd	%xmm13, %xmm12
	mulpd	%xmm8, %xmm5
	cvtpd2ps	%xmm5, %xmm4
	mulpd	%xmm8, %xmm12
	cvtpd2ps	%xmm12, %xmm5
	unpcklpd	%xmm5, %xmm4
	minpd	%xmm13, %xmm3
	minpd	%xmm13, %xmm2
	minpd	%xmm13, %xmm1
	minpd	%xmm13, %xmm0
	mulpd	%xmm8, %xmm0
	mulpd	%xmm8, %xmm1
	mulpd	%xmm8, %xmm2
	mulpd	%xmm8, %xmm3
	movapd	%xmm8, %xmm12
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm2, %xmm3
	unpcklpd	%xmm0, %xmm1
	movaps	.LCPI0_10(%rip), %xmm0
	addps	%xmm0, %xmm4
	addps	%xmm0, %xmm7
	movaps	.LCPI0_11(%rip), %xmm2
	andps	%xmm2, %xmm7
	andps	%xmm2, %xmm4
	packuswb	%xmm7, %xmm4
	addps	%xmm0, %xmm1
	addps	%xmm0, %xmm3
	andps	%xmm2, %xmm3
	andps	%xmm2, %xmm1
	packuswb	%xmm3, %xmm1
	packuswb	%xmm4, %xmm1
	movdqu	%xmm1, (%rcx,%rbx)
	movaps	368(%rsp), %xmm0
	movaps	-96(%rsp), %xmm1
	mulps	%xmm0, %xmm1
	addps	304(%rsp), %xmm1
	movaps	-32(%rsp), %xmm2
	mulps	%xmm0, %xmm2
	addps	288(%rsp), %xmm2
	movaps	-64(%rsp), %xmm3
	mulps	%xmm0, %xmm3
	addps	272(%rsp), %xmm3
	movaps	%xmm3, %xmm4
	movaps	-48(%rsp), %xmm3
	mulps	%xmm0, %xmm3
	addps	256(%rsp), %xmm3
	movaps	192(%rsp), %xmm0
	movaps	-112(%rsp), %xmm7
	mulps	%xmm0, %xmm7
	addps	%xmm1, %xmm7
	movaps	-128(%rsp), %xmm1
	mulps	%xmm0, %xmm1
	addps	%xmm2, %xmm1
	movaps	%xmm1, %xmm5
	mulps	%xmm0, %xmm15
	addps	%xmm4, %xmm15
	mulps	%xmm0, %xmm14
	addps	%xmm3, %xmm14
	movaps	176(%rsp), %xmm0
	mulps	%xmm0, %xmm11
	addps	%xmm14, %xmm11
	mulps	%xmm0, %xmm10
	addps	%xmm15, %xmm10
	cvtps2pd	%xmm11, %xmm2
	mulps	%xmm0, %xmm9
	movhlps	%xmm11, %xmm11
	cvtps2pd	%xmm11, %xmm1
	addps	%xmm5, %xmm9
	cvtps2pd	%xmm10, %xmm4
	movhlps	%xmm10, %xmm10
	cvtps2pd	%xmm10, %xmm3
	cvtps2pd	%xmm9, %xmm8
	mulps	%xmm0, %xmm6
	movhlps	%xmm9, %xmm9
	cvtps2pd	%xmm9, %xmm5
	addps	%xmm7, %xmm6
	cvtps2pd	%xmm6, %xmm7
	movhlps	%xmm6, %xmm6
	cvtps2pd	%xmm6, %xmm6
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	andpd	%xmm1, %xmm0
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm2, %xmm1
	andpd	%xmm2, %xmm1
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm2
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm4, %xmm3
	andpd	%xmm4, %xmm3
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm5, %xmm4
	andpd	%xmm5, %xmm4
	xorpd	%xmm5, %xmm5
	cmpltpd	%xmm8, %xmm5
	andpd	%xmm8, %xmm5
	xorpd	%xmm8, %xmm8
	cmpltpd	%xmm6, %xmm8
	andpd	%xmm6, %xmm8
	xorpd	%xmm6, %xmm6
	cmpltpd	%xmm7, %xmm6
	andpd	%xmm7, %xmm6
	minpd	%xmm13, %xmm6
	minpd	%xmm13, %xmm8
	mulpd	%xmm12, %xmm8
	mulpd	%xmm12, %xmm6
	cvtpd2ps	%xmm6, %xmm6
	cvtpd2ps	%xmm8, %xmm7
	unpcklpd	%xmm7, %xmm6
	minpd	%xmm13, %xmm5
	minpd	%xmm13, %xmm4
	mulpd	%xmm12, %xmm5
	cvtpd2ps	%xmm5, %xmm5
	mulpd	%xmm12, %xmm4
	cvtpd2ps	%xmm4, %xmm4
	unpcklpd	%xmm4, %xmm5
	minpd	%xmm13, %xmm3
	minpd	%xmm13, %xmm2
	minpd	%xmm13, %xmm1
	minpd	%xmm13, %xmm0
	mulpd	%xmm12, %xmm0
	mulpd	%xmm12, %xmm1
	mulpd	%xmm12, %xmm2
	mulpd	%xmm12, %xmm3
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm2, %xmm3
	unpcklpd	%xmm0, %xmm1
	movaps	.LCPI0_10(%rip), %xmm0
	addps	%xmm0, %xmm5
	addps	%xmm0, %xmm6
	movaps	.LCPI0_11(%rip), %xmm2
	andps	%xmm2, %xmm6
	andps	%xmm2, %xmm5
	packuswb	%xmm6, %xmm5
	addps	%xmm0, %xmm1
	addps	%xmm0, %xmm3
	andps	%xmm2, %xmm3
	andps	%xmm2, %xmm1
	packuswb	%xmm3, %xmm1
	packuswb	%xmm5, %xmm1
	movdqu	%xmm1, (%rax,%rbx)
	addq	$16, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_6
	cmpq	%r10, %rsi
	movaps	352(%rsp), %xmm0
	movaps	128(%rsp), %xmm15
	movaps	336(%rsp), %xmm2
	movdqa	112(%rsp), %xmm3
	movaps	320(%rsp), %xmm4
	movaps	96(%rsp), %xmm9
	je	.LBB0_14
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%r10, %rbx
	addq	$12, %r11
	movq	%r11, %r10
	andq	%rsi, %r10
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, -80(%rsp)
	shufps	$0, %xmm2, %xmm2
	movaps	%xmm2, -128(%rsp)
	shufps	$0, %xmm4, %xmm4
	movaps	%xmm4, -96(%rsp)
	movaps	208(%rsp), %xmm8
	.p2align	4
.LBB0_10:
	movd	(%rdi,%rbx), %xmm0
	movd	(%rdx,%rbx), %xmm1
	pxor	%xmm3, %xmm3
	punpcklbw	%xmm3, %xmm1
	punpcklwd	%xmm3, %xmm1
	cvtdq2pd	%xmm1, %xmm2
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	movapd	.LCPI0_0(%rip), %xmm7
	divpd	%xmm7, %xmm1
	divpd	%xmm7, %xmm2
	cvtpd2ps	%xmm2, %xmm13
	cvtpd2ps	%xmm1, %xmm1
	punpcklbw	%xmm3, %xmm0
	unpcklpd	%xmm1, %xmm13
	cvtps2pd	%xmm13, %xmm5
	cvtps2pd	%xmm1, %xmm10
	movd	(%r8,%rbx), %xmm1
	punpcklbw	%xmm3, %xmm1
	punpcklwd	%xmm3, %xmm1
	cvtdq2pd	%xmm1, %xmm2
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	divpd	%xmm7, %xmm1
	divpd	%xmm7, %xmm2
	cvtpd2ps	%xmm2, %xmm15
	cvtpd2ps	%xmm1, %xmm1
	punpcklwd	%xmm3, %xmm0
	unpcklpd	%xmm1, %xmm15
	cvtps2pd	%xmm15, %xmm14
	cvtps2pd	%xmm1, %xmm2
	movapd	%xmm13, %xmm11
	cmpltps	%xmm15, %xmm11
	movaps	%xmm11, %xmm1
	unpckhps	%xmm11, %xmm1
	unpcklps	%xmm11, %xmm11
	movaps	%xmm14, %xmm6
	andps	%xmm11, %xmm6
	andnps	%xmm5, %xmm11
	orps	%xmm6, %xmm11
	movaps	%xmm2, %xmm6
	andps	%xmm1, %xmm6
	andnps	%xmm10, %xmm1
	orps	%xmm6, %xmm1
	movaps	%xmm9, %xmm3
	movaps	%xmm15, %xmm12
	cmpltps	%xmm13, %xmm12
	movaps	%xmm12, %xmm6
	unpcklps	%xmm12, %xmm12
	andps	%xmm12, %xmm14
	andnps	%xmm5, %xmm12
	cvtdq2pd	%xmm0, %xmm5
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	divpd	%xmm7, %xmm0
	divpd	%xmm7, %xmm5
	cvtpd2ps	%xmm5, %xmm5
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm5
	orps	%xmm14, %xmm12
	cvtps2pd	%xmm5, %xmm14
	cvtps2pd	%xmm0, %xmm0
	unpckhps	%xmm6, %xmm6
	andps	%xmm6, %xmm2
	andnps	%xmm10, %xmm6
	maxpd	%xmm0, %xmm1
	maxpd	%xmm14, %xmm11
	orps	%xmm2, %xmm6
	minpd	%xmm0, %xmm6
	addpd	%xmm1, %xmm6
	minpd	%xmm14, %xmm12
	addpd	%xmm11, %xmm12
	cvtpd2ps	%xmm6, %xmm1
	cvtpd2ps	%xmm12, %xmm0
	unpcklpd	%xmm1, %xmm0
	movaps	.LCPI0_1(%rip), %xmm1
	subps	%xmm0, %xmm1
	movaps	.LCPI0_2(%rip), %xmm4
	mulps	%xmm4, %xmm1
	movaps	.LCPI0_3(%rip), %xmm9
	addps	%xmm9, %xmm1
	cvtps2pd	%xmm1, %xmm2
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	xorpd	%xmm6, %xmm6
	cmpltpd	%xmm2, %xmm6
	xorps	%xmm10, %xmm10
	cmpltpd	%xmm1, %xmm10
	andpd	%xmm1, %xmm10
	andpd	%xmm2, %xmm6
	movapd	.LCPI0_4(%rip), %xmm7
	minpd	%xmm7, %xmm6
	minpd	%xmm7, %xmm10
	movapd	.LCPI0_5(%rip), %xmm14
	mulpd	%xmm14, %xmm10
	mulpd	%xmm14, %xmm6
	cvtpd2ps	%xmm6, %xmm11
	cvtpd2ps	%xmm10, %xmm1
	unpcklpd	%xmm1, %xmm11
	movaps	%xmm0, %xmm1
	movaps	.LCPI0_6(%rip), %xmm12
	addps	%xmm12, %xmm1
	mulps	%xmm4, %xmm1
	addps	%xmm9, %xmm1
	cvtps2pd	%xmm1, %xmm6
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm10
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm6, %xmm2
	xorps	%xmm1, %xmm1
	cmpltpd	%xmm10, %xmm1
	andpd	%xmm10, %xmm1
	andpd	%xmm6, %xmm2
	movaps	.LCPI0_7(%rip), %xmm6
	subps	%xmm0, %xmm6
	addps	%xmm12, %xmm6
	mulps	%xmm4, %xmm6
	addps	%xmm9, %xmm6
	cvtps2pd	%xmm6, %xmm10
	movhlps	%xmm6, %xmm6
	cvtps2pd	%xmm6, %xmm6
	xorps	%xmm12, %xmm12
	cmpltpd	%xmm6, %xmm12
	andpd	%xmm6, %xmm12
	xorpd	%xmm6, %xmm6
	cmpltpd	%xmm10, %xmm6
	andpd	%xmm10, %xmm6
	minpd	%xmm7, %xmm2
	minpd	%xmm7, %xmm6
	mulpd	%xmm2, %xmm6
	minpd	%xmm7, %xmm1
	minpd	%xmm7, %xmm12
	cvtpd2ps	%xmm6, %xmm10
	mulpd	%xmm1, %xmm12
	cvtpd2ps	%xmm12, %xmm1
	movaps	160(%rsp), %xmm6
	movaps	144(%rsp), %xmm12
	unpcklpd	%xmm1, %xmm10
	mulps	.LCPI0_8(%rip), %xmm10
	addps	.LCPI0_1(%rip), %xmm0
	addps	.LCPI0_9(%rip), %xmm0
	mulps	%xmm4, %xmm0
	addps	%xmm9, %xmm0
	cvtps2pd	%xmm0, %xmm1
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm0, %xmm2
	andpd	%xmm0, %xmm2
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	andpd	%xmm1, %xmm0
	minpd	%xmm7, %xmm0
	minpd	%xmm7, %xmm2
	mulpd	%xmm14, %xmm2
	mulpd	%xmm14, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	cvtpd2ps	%xmm2, %xmm1
	unpcklpd	%xmm1, %xmm0
	movaps	-80(%rsp), %xmm1
	mulps	%xmm11, %xmm1
	addps	%xmm5, %xmm1
	mulps	%xmm10, %xmm3
	addps	%xmm1, %xmm3
	movaps	%xmm6, %xmm1
	mulps	%xmm0, %xmm1
	addps	%xmm3, %xmm1
	cvtps2pd	%xmm1, %xmm2
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	xorpd	%xmm5, %xmm5
	cmpltpd	%xmm1, %xmm5
	andpd	%xmm1, %xmm5
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm2, %xmm1
	andpd	%xmm2, %xmm1
	minpd	%xmm7, %xmm1
	minpd	%xmm7, %xmm5
	movapd	.LCPI0_0(%rip), %xmm3
	mulpd	%xmm3, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	mulpd	%xmm3, %xmm5
	cvtpd2ps	%xmm5, %xmm2
	unpcklpd	%xmm2, %xmm1
	movaps	-128(%rsp), %xmm2
	mulps	%xmm11, %xmm2
	addps	%xmm13, %xmm2
	movaps	%xmm12, %xmm5
	mulps	%xmm10, %xmm5
	addps	%xmm2, %xmm5
	movaps	%xmm8, %xmm2
	mulps	%xmm0, %xmm2
	addps	%xmm5, %xmm2
	cvtps2pd	%xmm2, %xmm5
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm2
	xorps	%xmm6, %xmm6
	cmpltpd	%xmm2, %xmm6
	andpd	%xmm2, %xmm6
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm5, %xmm2
	andpd	%xmm5, %xmm2
	movaps	.LCPI0_10(%rip), %xmm4
	addps	%xmm4, %xmm1
	movaps	.LCPI0_11(%rip), %xmm9
	andps	%xmm9, %xmm1
	packuswb	%xmm1, %xmm1
	packuswb	%xmm1, %xmm1
	minpd	%xmm7, %xmm2
	minpd	%xmm7, %xmm6
	mulpd	%xmm3, %xmm6
	mulpd	%xmm3, %xmm2
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm6, %xmm5
	movaps	192(%rsp), %xmm6
	movd	%xmm1, (%r9,%rbx)
	unpcklpd	%xmm5, %xmm2
	movaps	176(%rsp), %xmm5
	addps	%xmm4, %xmm2
	andps	%xmm9, %xmm2
	packuswb	%xmm2, %xmm2
	packuswb	%xmm2, %xmm2
	movd	%xmm2, (%rcx,%rbx)
	mulps	-96(%rsp), %xmm11
	addps	%xmm15, %xmm11
	mulps	%xmm6, %xmm10
	addps	%xmm11, %xmm10
	mulps	%xmm5, %xmm0
	addps	%xmm10, %xmm0
	cvtps2pd	%xmm0, %xmm1
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm0
	pxor	%xmm2, %xmm2
	cmpltpd	%xmm0, %xmm2
	andpd	%xmm0, %xmm2
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	andpd	%xmm1, %xmm0
	minpd	%xmm7, %xmm0
	minpd	%xmm7, %xmm2
	mulpd	%xmm3, %xmm2
	mulpd	%xmm3, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	cvtpd2ps	%xmm2, %xmm1
	unpcklpd	%xmm1, %xmm0
	addps	%xmm4, %xmm0
	andps	%xmm9, %xmm0
	movaps	96(%rsp), %xmm9
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	movd	%xmm0, (%rax,%rbx)
	addq	$4, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_10
	cmpq	%r10, %rsi
	movaps	128(%rsp), %xmm15
	movdqa	112(%rsp), %xmm3
	je	.LBB0_14
.LBB0_12:
	xorps	%xmm6, %xmm6
	movsd	.LCPI0_16(%rip), %xmm1
	.p2align	4
.LBB0_13:
	movzbl	(%rdi,%r10), %r11d
	xorps	%xmm8, %xmm8
	cvtsi2sd	%r11d, %xmm8
	movsd	.LCPI0_12(%rip), %xmm5
	divsd	%xmm5, %xmm8
	cvtsd2ss	%xmm8, %xmm8
	xorps	%xmm11, %xmm11
	cvtss2sd	%xmm8, %xmm11
	movzbl	(%rdx,%r10), %r11d
	movzbl	(%r8,%r10), %ebx
	movd	%r11d, %xmm9
	pinsrw	$2, %ebx, %xmm9
	cvtdq2pd	%xmm9, %xmm9
	divpd	.LCPI0_0(%rip), %xmm9
	cvtpd2ps	%xmm9, %xmm10
	xorps	%xmm12, %xmm12
	cvtss2sd	%xmm10, %xmm12
	movaps	%xmm10, %xmm14
	shufps	$85, %xmm10, %xmm14
	cvtss2sd	%xmm14, %xmm13
	movaps	%xmm10, %xmm9
	shufps	$225, %xmm10, %xmm9
	cmpltps	%xmm10, %xmm9
	unpcklps	%xmm9, %xmm9
	movlhps	%xmm13, %xmm13
	movlhps	%xmm12, %xmm12
	andps	%xmm9, %xmm13
	andnps	%xmm12, %xmm9
	orps	%xmm13, %xmm9
	movaps	%xmm9, %xmm12
	movsd	%xmm11, %xmm12
	movaps	%xmm9, %xmm13
	movlhps	%xmm11, %xmm13
	cmpltpd	%xmm12, %xmm13
	movlhps	%xmm11, %xmm11
	andps	%xmm13, %xmm9
	andnps	%xmm11, %xmm13
	orps	%xmm9, %xmm13
	pshufd	$238, %xmm13, %xmm9
	addsd	%xmm13, %xmm9
	xorps	%xmm13, %xmm13
	cvtsd2ss	%xmm9, %xmm13
	movss	.LCPI0_13(%rip), %xmm7
	movaps	%xmm7, %xmm9
	subss	%xmm13, %xmm9
	movss	.LCPI0_14(%rip), %xmm5
	mulss	%xmm5, %xmm9
	movss	.LCPI0_15(%rip), %xmm2
	addss	%xmm2, %xmm9
	cvtss2sd	%xmm9, %xmm9
	movss	.LCPI0_18(%rip), %xmm11
	subss	%xmm13, %xmm11
	movaps	%xmm13, %xmm12
	unpcklps	%xmm11, %xmm12
	addps	.LCPI0_19(%rip), %xmm12
	mulps	.LCPI0_20(%rip), %xmm12
	addps	.LCPI0_21(%rip), %xmm12
	cvtps2pd	%xmm12, %xmm11
	xorps	%xmm0, %xmm0
	maxpd	%xmm0, %xmm11
	minpd	.LCPI0_4(%rip), %xmm11
	movdqa	%xmm3, %xmm4
	movaps	%xmm15, %xmm3
	movapd	%xmm11, %xmm15
	unpckhpd	%xmm11, %xmm15
	mulsd	%xmm11, %xmm15
	maxsd	%xmm6, %xmm9
	minsd	%xmm1, %xmm9
	movsd	.LCPI0_17(%rip), %xmm0
	mulsd	%xmm0, %xmm9
	xorps	%xmm12, %xmm12
	cvtsd2ss	%xmm9, %xmm12
	xorps	%xmm11, %xmm11
	cvtsd2ss	%xmm15, %xmm11
	movaps	%xmm3, %xmm15
	movdqa	%xmm4, %xmm3
	mulss	.LCPI0_22(%rip), %xmm11
	addss	%xmm7, %xmm13
	addss	.LCPI0_23(%rip), %xmm13
	mulss	%xmm5, %xmm13
	addss	%xmm2, %xmm13
	xorps	%xmm9, %xmm9
	cvtss2sd	%xmm13, %xmm9
	maxsd	%xmm6, %xmm9
	minsd	%xmm1, %xmm9
	mulsd	%xmm0, %xmm9
	cvtsd2ss	%xmm9, %xmm9
	unpcklps	%xmm9, %xmm11
	movaps	352(%rsp), %xmm9
	mulss	%xmm12, %xmm9
	addss	%xmm8, %xmm9
	movaps	%xmm15, %xmm8
	mulps	%xmm11, %xmm8
	addss	%xmm8, %xmm9
	shufps	$85, %xmm8, %xmm8
	addss	%xmm9, %xmm8
	cvtss2sd	%xmm8, %xmm8
	maxsd	%xmm6, %xmm8
	minsd	%xmm1, %xmm8
	movsd	.LCPI0_12(%rip), %xmm2
	mulsd	%xmm2, %xmm8
	cvtsd2ss	%xmm8, %xmm8
	movss	.LCPI0_24(%rip), %xmm0
	addss	%xmm0, %xmm8
	movd	%xmm8, %r11d
	movaps	336(%rsp), %xmm9
	mulss	%xmm12, %xmm9
	addss	%xmm10, %xmm9
	movaps	448(%rsp), %xmm7
	movdqa	%xmm4, %xmm8
	mulps	%xmm11, %xmm8
	addss	%xmm8, %xmm9
	shufps	$85, %xmm8, %xmm8
	addss	%xmm9, %xmm8
	mulss	320(%rsp), %xmm12
	addss	%xmm14, %xmm12
	mulps	%xmm7, %xmm11
	addss	%xmm11, %xmm12
	shufps	$85, %xmm11, %xmm11
	addss	%xmm12, %xmm11
	cvtss2sd	%xmm8, %xmm8
	maxsd	%xmm6, %xmm8
	minsd	%xmm1, %xmm8
	mulsd	%xmm2, %xmm8
	cvtsd2ss	%xmm8, %xmm8
	addss	%xmm0, %xmm8
	xorps	%xmm9, %xmm9
	cvtss2sd	%xmm11, %xmm9
	maxsd	%xmm6, %xmm9
	minsd	%xmm1, %xmm9
	mulsd	%xmm2, %xmm9
	cvtsd2ss	%xmm9, %xmm9
	movd	%xmm8, %ebx
	addss	%xmm0, %xmm9
	movd	%xmm9, %ebp
	movb	%r11b, (%r9,%r10)
	movb	%bl, (%rcx,%r10)
	movb	%bpl, (%rax,%r10)
	incq	%r10
	cmpq	%r10, %rsi
	jne	.LBB0_13
.LBB0_14:
	addq	$472, %rsp
	popq	%rbx
	popq	%rbp
.LBB0_15:
	retq
.Lfunc_end0:
	.size	ouro_colorbalance_any, .Lfunc_end0-ouro_colorbalance_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
