/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.short	511
	.short	511
	.short	511
	.short	511
	.short	511
	.short	511
	.short	511
	.short	511
.LCPI0_1:
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
.LCPI0_2:
	.long	0x7fffffff
	.long	0x7fffffff
	.long	0x7fffffff
	.long	0x7fffffff
.LCPI0_3:
	.long	0x40800000
	.long	0x40800000
	.long	0x40800000
	.long	0x40800000
.LCPI0_4:
	.long	0x3f800000
	.long	0x3f800000
	.long	0x3f800000
	.long	0x3f800000
.LCPI0_5:
	.quad	0x406fe00000000000
	.quad	0x406fe00000000000
.LCPI0_6:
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
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_8:
	.long	0x40800000
.LCPI0_9:
	.long	0x3f800000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_10:
	.quad	0x406fe00000000000
	.text
	.globl	ouro_cas_any
	.p2align	4
	.type	ouro_cas_any,@function
ouro_cas_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$360, %rsp
	movq	%r8, 40(%rsp)
	movq	%rdx, 32(%rsp)
	cmpq	$3, %rsi
	jb	.LBB0_9
	movq	%rsi, %r15
	movq	%rdi, %r12
	movq	432(%rsp), %rbp
	movq	416(%rsp), %rax
	movss	(%rax), %xmm0
	movzbl	(%rdi), %ecx
	movzbl	1(%rdi), %eax
	movq	32(%rsp), %rdx
	movzbl	(%rdx), %esi
	movzbl	1(%rdx), %edx
	movq	40(%rsp), %rdi
	movzwl	(%rdi), %edi
	movd	%edi, %xmm6
	movdqa	%xmm6, 240(%rsp)
	addq	$-2, %r15
	cmpq	$16, %r15
	movaps	%xmm0, 272(%rsp)
	jae	.LBB0_3
	movzbl	240(%rsp), %edi
	shll	$8, %edi
	orl	%edi, %ecx
	shll	$16, %esi
	orl	%ecx, %esi
	movzbl	241(%rsp), %ecx
	shll	$24, %ecx
	orl	%esi, %ecx
	xorl	%edi, %edi
	movd	%ecx, %xmm0
	jmp	.LBB0_7
.LBB0_3:
	movq	%r15, %rdi
	andq	$-16, %rdi
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, 256(%rsp)
	movdqa	%xmm6, %xmm2
	pslldq	$14, %xmm2
	pslldq	$15, %xmm6
	movzbl	%dl, %edx
	movd	%edx, %xmm7
	pslldq	$15, %xmm7
	movzbl	%sil, %edx
	movd	%edx, %xmm1
	pslldq	$15, %xmm1
	movzbl	%al, %eax
	movd	%eax, %xmm4
	pslldq	$15, %xmm4
	movzbl	%cl, %eax
	movd	%eax, %xmm5
	pslldq	$15, %xmm5
	xorl	%r13d, %r13d
	.p2align	4
.LBB0_4:
	movdqa	%xmm4, %xmm0
	movdqa	%xmm7, %xmm3
	movdqa	%xmm2, %xmm8
	movdqu	2(%r12,%r13), %xmm2
	movdqa	%xmm2, %xmm4
	movdqa	%xmm2, %xmm11
	pslldq	$1, %xmm4
	psrldq	$15, %xmm0
	psrldq	$15, %xmm5
	por	%xmm4, %xmm0
	movq	32(%rsp), %rax
	movdqu	2(%rax,%r13), %xmm2
	movdqa	%xmm2, %xmm10
	movdqa	%xmm2, %xmm14
	pslldq	$1, %xmm10
	movdqa	%xmm10, 16(%rsp)
	movdqa	%xmm0, %xmm7
	movdqa	%xmm0, %xmm9
	movdqa	%xmm3, %xmm0
	psrldq	$15, %xmm0
	por	%xmm10, %xmm0
	movdqa	%xmm0, %xmm3
	pslldq	$1, %xmm7
	psrldq	$15, %xmm1
	movq	40(%rsp), %rax
	movdqu	2(%rax,%r13), %xmm10
	movdqa	%xmm10, %xmm2
	movdqa	%xmm10, %xmm13
	pslldq	$1, %xmm3
	pslldq	$1, %xmm2
	movdqa	%xmm2, (%rsp)
	psrldq	$15, %xmm8
	por	%xmm2, %xmm8
	por	%xmm7, %xmm5
	movdqa	%xmm8, %xmm7
	movdqa	%xmm8, %xmm10
	pslldq	$1, %xmm7
	psrldq	$15, %xmm6
	por	%xmm3, %xmm1
	por	%xmm7, %xmm6
	movdqa	%xmm0, %xmm8
	movdqa	%xmm0, %xmm12
	movdqa	%xmm0, 208(%rsp)
	pminub	%xmm14, %xmm8
	movdqa	%xmm14, %xmm15
	movdqa	%xmm14, 176(%rsp)
	movdqa	%xmm9, %xmm0
	movdqa	%xmm9, 224(%rsp)
	pminub	%xmm9, %xmm8
	pminub	%xmm1, %xmm8
	pminub	%xmm10, %xmm8
	movdqa	%xmm10, %xmm14
	movdqa	%xmm10, 192(%rsp)
	movdqa	%xmm8, %xmm9
	pxor	%xmm2, %xmm2
	punpcklbw	%xmm2, %xmm9
	movdqa	%xmm5, %xmm10
	movdqa	%xmm11, 304(%rsp)
	pminub	%xmm11, %xmm10
	pminub	%xmm6, %xmm10
	pminub	%xmm8, %xmm10
	pminub	%xmm13, %xmm10
	movdqa	%xmm13, 288(%rsp)
	movdqa	%xmm10, %xmm7
	punpcklbw	%xmm2, %xmm10
	paddw	%xmm9, %xmm10
	pmaxub	%xmm11, %xmm5
	pmaxub	%xmm6, %xmm5
	movdqa	%xmm12, %xmm6
	pmaxub	%xmm15, %xmm6
	pmaxub	%xmm0, %xmm6
	pmaxub	%xmm1, %xmm6
	pmaxub	%xmm14, %xmm6
	punpckhbw	%xmm2, %xmm8
	punpckhbw	%xmm2, %xmm7
	pmaxub	%xmm6, %xmm5
	paddw	%xmm8, %xmm7
	movdqa	%xmm6, %xmm9
	punpcklbw	%xmm2, %xmm9
	pmaxub	%xmm13, %xmm5
	movdqa	%xmm5, %xmm8
	punpcklbw	%xmm2, %xmm8
	paddw	%xmm9, %xmm8
	punpckhbw	%xmm2, %xmm6
	punpckhbw	%xmm2, %xmm5
	paddw	%xmm6, %xmm5
	movdqa	%xmm8, %xmm9
	movdqa	.LCPI0_0(%rip), %xmm0
	pxor	%xmm0, %xmm9
	pminsw	%xmm10, %xmm9
	movdqa	%xmm5, %xmm6
	pxor	%xmm0, %xmm6
	movdqa	.LCPI0_1(%rip), %xmm0
	pmaxsw	%xmm0, %xmm8
	movdqa	%xmm8, %xmm11
	punpcklwd	%xmm2, %xmm11
	movdqa	%xmm9, %xmm12
	punpcklwd	%xmm2, %xmm12
	cvtdq2pd	%xmm11, %xmm13
	cvtdq2pd	%xmm12, %xmm10
	pminsw	%xmm7, %xmm6
	divpd	%xmm13, %xmm10
	punpckhwd	%xmm2, %xmm8
	punpckhwd	%xmm2, %xmm9
	cvtdq2pd	%xmm8, %xmm13
	cvtdq2pd	%xmm9, %xmm7
	divpd	%xmm13, %xmm7
	pmaxsw	%xmm0, %xmm5
	movdqa	%xmm6, %xmm13
	punpcklwd	%xmm2, %xmm13
	pshufd	$238, %xmm8, %xmm8
	cvtdq2pd	%xmm8, %xmm8
	pshufd	$238, %xmm9, %xmm9
	movdqa	%xmm5, %xmm15
	punpcklwd	%xmm2, %xmm15
	cvtdq2pd	%xmm9, %xmm14
	cvtdq2pd	%xmm15, %xmm0
	cvtdq2pd	%xmm13, %xmm9
	divpd	%xmm8, %xmm14
	divpd	%xmm0, %xmm9
	pshufd	$238, %xmm15, %xmm0
	pshufd	$238, %xmm13, %xmm8
	cvtdq2pd	%xmm0, %xmm0
	cvtdq2pd	%xmm8, %xmm13
	divpd	%xmm0, %xmm13
	pshufd	$238, %xmm12, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	pshufd	$238, %xmm11, %xmm8
	cvtdq2pd	%xmm8, %xmm8
	divpd	%xmm8, %xmm0
	punpckhwd	%xmm2, %xmm6
	punpckhwd	%xmm2, %xmm5
	cvtdq2pd	%xmm5, %xmm8
	pshufd	$238, %xmm5, %xmm5
	pshufd	$238, %xmm6, %xmm11
	cvtdq2pd	%xmm6, %xmm6
	cvtdq2pd	%xmm5, %xmm5
	cvtdq2pd	%xmm11, %xmm11
	divpd	%xmm8, %xmm6
	divpd	%xmm5, %xmm11
	cvtpd2ps	%xmm10, %xmm8
	cvtpd2ps	%xmm7, %xmm7
	cvtpd2ps	%xmm14, %xmm5
	unpcklpd	%xmm5, %xmm7
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm8
	cvtpd2ps	%xmm6, %xmm5
	cvtpd2ps	%xmm9, %xmm6
	cvtpd2ps	%xmm11, %xmm0
	cvtpd2ps	%xmm13, %xmm9
	unpcklpd	%xmm9, %xmm6
	unpcklpd	%xmm0, %xmm5
	punpckhbw	%xmm2, %xmm4
	movdqa	%xmm4, %xmm0
	punpckhwd	%xmm2, %xmm4
	movdqa	176(%rsp), %xmm13
	movdqa	%xmm13, %xmm12
	punpckhbw	%xmm2, %xmm12
	movdqa	%xmm12, %xmm9
	punpckhwd	%xmm2, %xmm9
	paddd	%xmm4, %xmm9
	punpcklwd	%xmm2, %xmm12
	punpcklwd	%xmm2, %xmm0
	paddd	%xmm0, %xmm12
	movdqa	224(%rsp), %xmm0
	punpcklbw	%xmm2, %xmm0
	movdqa	%xmm0, %xmm4
	punpckhwd	%xmm2, %xmm0
	punpcklbw	%xmm2, %xmm13
	movdqa	%xmm13, %xmm11
	punpckhwd	%xmm2, %xmm11
	paddd	%xmm0, %xmm11
	punpcklwd	%xmm2, %xmm13
	punpcklwd	%xmm2, %xmm4
	paddd	%xmm4, %xmm13
	movdqa	192(%rsp), %xmm4
	punpcklbw	%xmm2, %xmm4
	movdqa	%xmm4, %xmm10
	punpckhwd	%xmm2, %xmm4
	paddd	%xmm11, %xmm4
	movdqa	(%rsp), %xmm0
	punpckhbw	%xmm2, %xmm0
	movdqa	%xmm0, %xmm11
	movdqa	%xmm0, %xmm15
	punpcklwd	%xmm2, %xmm11
	paddd	%xmm12, %xmm11
	punpcklwd	%xmm2, %xmm10
	paddd	%xmm13, %xmm10
	punpcklbw	%xmm2, %xmm1
	movdqa	%xmm1, %xmm0
	punpckhwd	%xmm2, %xmm1
	paddd	%xmm1, %xmm4
	punpckhbw	%xmm2, %xmm3
	movdqa	%xmm3, %xmm1
	punpcklwd	%xmm2, %xmm1
	paddd	%xmm1, %xmm11
	punpckhwd	%xmm2, %xmm15
	paddd	%xmm9, %xmm15
	punpcklwd	%xmm2, %xmm0
	paddd	%xmm0, %xmm10
	movapd	.LCPI0_2(%rip), %xmm14
	andpd	%xmm14, %xmm8
	sqrtps	%xmm8, %xmm1
	punpckhwd	%xmm2, %xmm3
	movaps	256(%rsp), %xmm13
	divps	%xmm13, %xmm1
	paddd	%xmm3, %xmm15
	cvtdq2pd	%xmm10, %xmm8
	movaps	%xmm1, %xmm0
	unpckhpd	%xmm1, %xmm0
	pshufd	$238, %xmm10, %xmm3
	cvtps2pd	%xmm0, %xmm0
	cvtdq2pd	%xmm3, %xmm2
	cvtps2pd	%xmm1, %xmm3
	mulpd	%xmm3, %xmm8
	mulpd	%xmm0, %xmm2
	movapd	%xmm2, (%rsp)
	andpd	%xmm14, %xmm7
	sqrtps	%xmm7, %xmm3
	divps	%xmm13, %xmm3
	cvtdq2pd	%xmm4, %xmm7
	movaps	%xmm3, %xmm0
	unpckhpd	%xmm3, %xmm0
	pshufd	$238, %xmm4, %xmm4
	cvtps2pd	%xmm0, %xmm0
	cvtdq2pd	%xmm4, %xmm10
	cvtps2pd	%xmm3, %xmm4
	mulpd	%xmm4, %xmm7
	mulpd	%xmm0, %xmm10
	andpd	%xmm14, %xmm6
	sqrtps	%xmm6, %xmm4
	divps	%xmm13, %xmm4
	cvtdq2pd	%xmm11, %xmm6
	movaps	%xmm4, %xmm0
	unpckhpd	%xmm4, %xmm0
	pshufd	$238, %xmm11, %xmm11
	cvtps2pd	%xmm0, %xmm0
	cvtdq2pd	%xmm11, %xmm11
	cvtps2pd	%xmm4, %xmm12
	mulpd	%xmm12, %xmm6
	mulpd	%xmm0, %xmm11
	andpd	%xmm14, %xmm5
	sqrtps	%xmm5, %xmm5
	divps	%xmm13, %xmm5
	cvtdq2pd	%xmm15, %xmm12
	movaps	%xmm5, %xmm0
	unpckhpd	%xmm5, %xmm0
	pshufd	$238, %xmm15, %xmm2
	cvtps2pd	%xmm0, %xmm0
	cvtdq2pd	%xmm2, %xmm13
	cvtps2pd	%xmm5, %xmm2
	mulpd	%xmm2, %xmm12
	mulpd	%xmm0, %xmm13
	movdqa	16(%rsp), %xmm0
	xorpd	%xmm14, %xmm14
	punpckhbw	%xmm14, %xmm0
	movdqa	%xmm0, %xmm2
	punpckhwd	%xmm14, %xmm2
	punpcklwd	%xmm14, %xmm0
	movdqa	%xmm0, %xmm9
	movdqa	%xmm0, 16(%rsp)
	cvtpd2ps	%xmm6, %xmm0
	cvtpd2ps	%xmm12, %xmm6
	cvtpd2ps	%xmm11, %xmm12
	cvtpd2ps	%xmm13, %xmm14
	unpcklpd	%xmm14, %xmm6
	unpcklpd	%xmm12, %xmm0
	cvtps2pd	%xmm6, %xmm11
	cvtps2pd	%xmm0, %xmm6
	cvtdq2pd	%xmm9, %xmm0
	cvtdq2pd	%xmm2, %xmm13
	addpd	%xmm13, %xmm11
	addpd	%xmm0, %xmm6
	movdqa	208(%rsp), %xmm13
	pxor	%xmm15, %xmm15
	punpcklbw	%xmm15, %xmm13
	cvtpd2ps	%xmm7, %xmm0
	cvtpd2ps	%xmm10, %xmm7
	unpcklpd	%xmm7, %xmm0
	cvtps2pd	%xmm0, %xmm10
	movdqa	%xmm13, %xmm0
	punpckhwd	%xmm15, %xmm0
	pxor	%xmm9, %xmm9
	cvtdq2pd	%xmm0, %xmm15
	addpd	%xmm15, %xmm10
	cvtpd2ps	%xmm8, %xmm8
	cvtpd2ps	(%rsp), %xmm15
	punpcklwd	%xmm9, %xmm13
	unpcklpd	%xmm15, %xmm8
	cvtps2pd	%xmm8, %xmm9
	cvtdq2pd	%xmm13, %xmm8
	addpd	%xmm8, %xmm9
	pshufd	$238, %xmm2, %xmm2
	cvtdq2pd	%xmm2, %xmm2
	cvtps2pd	%xmm14, %xmm8
	addpd	%xmm2, %xmm8
	pshufd	$238, 16(%rsp), %xmm2
	cvtdq2pd	%xmm2, %xmm2
	cvtps2pd	%xmm12, %xmm12
	addpd	%xmm2, %xmm12
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	cvtps2pd	%xmm7, %xmm14
	addpd	%xmm0, %xmm14
	pshufd	$238, %xmm13, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	cvtps2pd	%xmm15, %xmm13
	cvtpd2ps	%xmm11, %xmm7
	addpd	%xmm0, %xmm13
	cvtpd2ps	%xmm8, %xmm0
	unpcklpd	%xmm0, %xmm7
	cvtpd2ps	%xmm12, %xmm0
	cvtpd2ps	%xmm6, %xmm2
	cvtpd2ps	%xmm14, %xmm6
	cvtpd2ps	%xmm10, %xmm8
	unpcklpd	%xmm0, %xmm2
	unpcklpd	%xmm6, %xmm8
	cvtpd2ps	%xmm13, %xmm0
	movaps	.LCPI0_3(%rip), %xmm6
	mulps	%xmm6, %xmm1
	mulps	%xmm6, %xmm3
	cvtpd2ps	%xmm9, %xmm9
	mulps	%xmm6, %xmm4
	mulps	%xmm6, %xmm5
	movaps	.LCPI0_4(%rip), %xmm6
	addps	%xmm6, %xmm5
	unpcklpd	%xmm0, %xmm9
	divps	%xmm5, %xmm7
	addps	%xmm6, %xmm4
	addps	%xmm6, %xmm3
	divps	%xmm4, %xmm2
	divps	%xmm3, %xmm8
	addps	%xmm6, %xmm1
	cvtps2pd	%xmm7, %xmm0
	divps	%xmm1, %xmm9
	movhlps	%xmm7, %xmm7
	cvtps2pd	%xmm7, %xmm1
	cvtps2pd	%xmm2, %xmm3
	cvtps2pd	%xmm8, %xmm6
	movhlps	%xmm2, %xmm2
	movhlps	%xmm8, %xmm8
	cvtps2pd	%xmm2, %xmm4
	cvtps2pd	%xmm8, %xmm5
	cvtps2pd	%xmm9, %xmm7
	movhlps	%xmm9, %xmm9
	cvtps2pd	%xmm9, %xmm2
	movapd	.LCPI0_5(%rip), %xmm8
	minpd	%xmm8, %xmm7
	minpd	%xmm8, %xmm6
	minpd	%xmm8, %xmm3
	minpd	%xmm8, %xmm5
	minpd	%xmm8, %xmm4
	minpd	%xmm8, %xmm0
	minpd	%xmm8, %xmm1
	minpd	%xmm8, %xmm2
	xorpd	%xmm8, %xmm8
	cmpltpd	%xmm7, %xmm8
	andpd	%xmm7, %xmm8
	movapd	%xmm8, 160(%rsp)
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm6, %xmm7
	andpd	%xmm6, %xmm7
	movapd	%xmm7, 48(%rsp)
	xorpd	%xmm6, %xmm6
	cmpltpd	%xmm3, %xmm6
	andpd	%xmm3, %xmm6
	movapd	%xmm6, 80(%rsp)
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm5, %xmm3
	andpd	%xmm5, %xmm3
	movapd	%xmm3, 64(%rsp)
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm4, %xmm3
	andpd	%xmm4, %xmm3
	movapd	%xmm3, 96(%rsp)
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm0, %xmm3
	andpd	%xmm0, %xmm3
	movapd	%xmm3, 112(%rsp)
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	andpd	%xmm1, %xmm0
	movapd	%xmm0, (%rsp)
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm2, %xmm1
	andpd	%xmm2, %xmm1
	movapd	%xmm1, 128(%rsp)
	movq	%rdi, %rbx
	callq	floor@PLT
	movapd	%xmm0, 16(%rsp)
	pshufd	$238, (%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 16(%rsp)
	movaps	112(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 112(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	96(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 112(%rsp)
	pshufd	$238, 96(%rsp), %xmm0
	callq	floor@PLT
	movdqa	112(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 112(%rsp)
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
	movaps	128(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 48(%rsp)
	pshufd	$238, 128(%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 48(%rsp)
	movaps	160(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 128(%rsp)
	pshufd	$238, 160(%rsp), %xmm0
	callq	floor@PLT
	movdqa	176(%rsp), %xmm7
	movq	%rbx, %rdi
	movdqa	128(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	48(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	cvttpd2dq	64(%rsp), %xmm1
	cvttpd2dq	80(%rsp), %xmm2
	cvttpd2dq	96(%rsp), %xmm3
	cvttpd2dq	112(%rsp), %xmm4
	unpcklpd	%xmm2, %xmm1
	unpcklpd	%xmm4, %xmm3
	cvttpd2dq	(%rsp), %xmm2
	cvttpd2dq	16(%rsp), %xmm4
	unpcklpd	%xmm4, %xmm2
	movdqa	304(%rsp), %xmm4
	movapd	.LCPI0_6(%rip), %xmm5
	andpd	%xmm5, %xmm2
	andpd	%xmm5, %xmm3
	packuswb	%xmm2, %xmm3
	movdqa	288(%rsp), %xmm2
	andpd	%xmm5, %xmm1
	andpd	%xmm5, %xmm0
	packuswb	%xmm1, %xmm0
	packuswb	%xmm3, %xmm0
	movdqu	%xmm0, (%rbp,%r13)
	addq	$16, %r13
	movdqa	192(%rsp), %xmm6
	movdqa	208(%rsp), %xmm1
	movdqa	224(%rsp), %xmm5
	cmpq	%r13, %rbx
	jne	.LBB0_4
	movdqa	%xmm7, 320(%rsp)
	movzbl	335(%rsp), %edx
	movdqa	%xmm4, 336(%rsp)
	cmpq	%rdi, %r15
	je	.LBB0_9
	movzbl	351(%rsp), %eax
	pshufd	$255, %xmm7, %xmm1
	movdqa	.LCPI0_7(%rip), %xmm0
	punpckhbw	%xmm2, %xmm4
	pshufd	$255, %xmm4, %xmm2
	pand	%xmm0, %xmm2
	pandn	%xmm1, %xmm0
	por	%xmm2, %xmm0
.LBB0_7:
	movq	%r15, 152(%rsp)
	movq	%r12, 144(%rsp)
	.p2align	4
.LBB0_8:
	movzbl	2(%r12,%rdi), %r9d
	movq	32(%rsp), %rcx
	movzbl	2(%rcx,%rdi), %r8d
	movd	%xmm0, %esi
	movl	%esi, %ecx
	shrl	$16, %ecx
	movzbl	%dl, %ebx
	cmpb	%bl, %cl
	movq	%rdi, %r13
	movl	%ebx, %edi
	cmovbl	%ecx, %edi
	movl	%ecx, %edx
	cmovbel	%ebx, %edx
	cmpb	%r8b, %dil
	cmovael	%r8d, %edi
	cmpb	%al, %dil
	movzbl	%al, %r15d
	cmovael	%r15d, %edi
	movl	%esi, %r12d
	shrl	$24, %r12d
	cmpb	%r12b, %dil
	cmovael	%r12d, %edi
	cmpb	%r8b, %dl
	cmovbel	%r8d, %edx
	movl	%r8d, %r14d
	movl	%r8d, (%rsp)
	cmpb	%r15b, %dl
	cmovbel	%r15d, %edx
	cmpb	%r12b, %dl
	cmovbel	%r12d, %edx
	movzbl	%dil, %r8d
	cmpb	%sil, %r8b
	cmovael	%esi, %edi
	cmpb	%r9b, %dil
	cmovael	%r9d, %edi
	movl	%r9d, %r11d
	movl	%esi, %r9d
	shrl	$8, %r9d
	cmpb	%r9b, %dil
	cmovael	%r9d, %edi
	movq	40(%rsp), %rax
	movzbl	2(%rax,%r13), %ebp
	cmpb	%bpl, %dil
	cmovael	%ebp, %edi
	movzbl	%dil, %eax
	addl	%r8d, %eax
	movzbl	%dl, %edi
	cmpb	%sil, %dil
	cmovbel	%esi, %edx
	movl	%r11d, 16(%rsp)
	cmpb	%r11b, %dl
	cmovbel	%r11d, %edx
	cmpb	%r9b, %dl
	cmovbel	%r9d, %edx
	cmpb	%bpl, %dl
	cmovbel	%ebp, %edx
	movzbl	%dl, %edx
	leal	(%rdx,%rdi), %esi
	movl	%esi, %r8d
	xorl	$511, %r8d
	cmpw	%r8w, %ax
	cmovbl	%eax, %r8d
	cvtsi2sd	%r8d, %xmm0
	cmpw	$1, %si
	adcl	%edi, %edx
	movzwl	%dx, %eax
	cvtsi2sd	%eax, %xmm1
	movzbl	%cl, %eax
	divsd	%xmm1, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	andps	.LCPI0_2(%rip), %xmm0
	sqrtss	%xmm0, %xmm0
	divss	272(%rsp), %xmm0
	xorps	%xmm1, %xmm1
	cvtss2sd	%xmm0, %xmm1
	addl	%r15d, %eax
	addl	%r14d, %eax
	addl	%r12d, %eax
	cvtsi2sd	%eax, %xmm2
	mulsd	%xmm1, %xmm2
	xorps	%xmm1, %xmm1
	cvtsi2sd	%ebx, %xmm1
	cvtsd2ss	%xmm2, %xmm2
	cvtss2sd	%xmm2, %xmm2
	addsd	%xmm1, %xmm2
	xorps	%xmm1, %xmm1
	cvtsd2ss	%xmm2, %xmm1
	leaq	1(%r13), %r14
	mulss	.LCPI0_8(%rip), %xmm0
	addss	.LCPI0_9(%rip), %xmm0
	divss	%xmm0, %xmm1
	xorps	%xmm0, %xmm0
	cvtss2sd	%xmm1, %xmm0
	minsd	.LCPI0_10(%rip), %xmm0
	xorps	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	callq	floor@PLT
	cvttsd2si	%xmm0, %eax
	movq	432(%rsp), %rcx
	movb	%al, (%rcx,%r13)
	shll	$8, %r12d
	orl	%r15d, %r12d
	shll	$16, %ebx
	orl	%r12d, %ebx
	movq	144(%rsp), %r12
	shll	$24, %ebp
	orl	%ebx, %ebp
	movd	%ebp, %xmm0
	movl	(%rsp), %eax
	movl	%eax, %edx
	movq	152(%rsp), %r15
	movl	16(%rsp), %eax
	movq	%r14, %rdi
	cmpq	%r14, %r15
	jne	.LBB0_8
.LBB0_9:
	addq	$360, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_cas_any, .Lfunc_end0-ouro_cas_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
