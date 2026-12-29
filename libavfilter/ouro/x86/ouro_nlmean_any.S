/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	0x3f800000
	.long	0x3f800000
	.long	0x3f800000
	.long	0x3f800000
.LCPI0_1:
	.long	0x3f000000
	.long	0x3f000000
	.long	0x3f000000
	.long	0x3f000000
.LCPI0_2:
	.quad	0x406fe00000000000
	.quad	0x406fe00000000000
.LCPI0_3:
	.short	255
	.short	0
	.short	255
	.short	0
	.short	255
	.short	0
	.short	255
	.short	0
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_4:
	.long	0x3f800000
.LCPI0_5:
	.long	0x3f000000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_6:
	.quad	0x406fe00000000000
	.text
	.globl	ouro_nlmean_any
	.p2align	4
	.type	ouro_nlmean_any,@function
ouro_nlmean_any:
	testq	%rsi, %rsi
	je	.LBB0_8
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$56, %rsp
	movq	%r8, %rbx
	movq	%rdx, %r14
	movq	%rsi, %r15
	movq	%rdi, %r12
	movq	112(%rsp), %r13
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%ebp, %ebp
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %rbp
	andq	%r15, %rbp
	xorl	%r13d, %r13d
	.p2align	4
.LBB0_4:
	cvtps2pd	(%r14,%r13,4), %xmm0
	cvtps2pd	8(%r14,%r13,4), %xmm1
	movd	(%rbx,%r13), %xmm2
	pxor	%xmm3, %xmm3
	punpcklbw	%xmm3, %xmm2
	punpcklwd	%xmm3, %xmm2
	cvtdq2pd	%xmm2, %xmm3
	addpd	%xmm0, %xmm3
	pshufd	$238, %xmm2, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	addpd	%xmm1, %xmm0
	cvtpd2ps	%xmm3, %xmm1
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm1
	movups	(%r12,%r13,4), %xmm0
	addps	.LCPI0_0(%rip), %xmm0
	divps	%xmm0, %xmm1
	addps	.LCPI0_1(%rip), %xmm1
	cvtps2pd	%xmm1, %xmm3
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	movapd	.LCPI0_2(%rip), %xmm2
	minpd	%xmm2, %xmm3
	minpd	%xmm2, %xmm1
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm2
	movapd	%xmm2, 32(%rsp)
	andpd	%xmm1, %xmm0
	movapd	%xmm0, (%rsp)
	callq	floor@PLT
	movapd	%xmm0, 16(%rsp)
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
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	16(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	andpd	.LCPI0_3(%rip), %xmm0
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	movq	112(%rsp), %rax
	movd	%xmm0, (%rax,%r13)
	addq	$4, %r13
	cmpq	%r13, %rbp
	jne	.LBB0_4
	cmpq	%rbp, %r15
	movq	112(%rsp), %r13
	je	.LBB0_7
	.p2align	4
.LBB0_6:
	movss	(%r14,%rbp,4), %xmm0
	cvtss2sd	%xmm0, %xmm0
	movzbl	(%rbx,%rbp), %eax
	xorps	%xmm1, %xmm1
	cvtsi2sd	%eax, %xmm1
	addsd	%xmm0, %xmm1
	xorps	%xmm0, %xmm0
	cvtsd2ss	%xmm1, %xmm0
	movss	(%r12,%rbp,4), %xmm1
	addss	.LCPI0_4(%rip), %xmm1
	divss	%xmm1, %xmm0
	addss	.LCPI0_5(%rip), %xmm0
	cvtss2sd	%xmm0, %xmm0
	minsd	.LCPI0_6(%rip), %xmm0
	xorps	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	callq	floor@PLT
	cvttsd2si	%xmm0, %eax
	movb	%al, (%r13,%rbp)
	incq	%rbp
	cmpq	%rbp, %r15
	jne	.LBB0_6
.LBB0_7:
	addq	$56, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_8:
	retq
.Lfunc_end0:
	.size	ouro_nlmean_any, .Lfunc_end0-ouro_nlmean_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
