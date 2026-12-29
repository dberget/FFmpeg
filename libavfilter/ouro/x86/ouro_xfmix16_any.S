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
	.quad	0x40efffe000000000
	.quad	0x40efffe000000000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_2:
	.long	0x3f800000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_3:
	.quad	0x40efffe000000000
	.text
	.globl	ouro_xfmix16_any
	.p2align	4
	.type	ouro_xfmix16_any,@function
ouro_xfmix16_any:
	testq	%rsi, %rsi
	je	.LBB0_8
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$72, %rsp
	movq	%r8, %rbx
	movq	%rdx, %r14
	movq	%rsi, %r15
	movq	%rdi, %r12
	movq	128(%rsp), %r13
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%ebp, %ebp
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %rbp
	andq	%r15, %rbp
	leaq	(%r15,%r15), %rax
	movabsq	$562949953421304, %rcx
	andq	%rax, %rcx
	movq	%rcx, 40(%rsp)
	xorl	%r13d, %r13d
	.p2align	4
.LBB0_4:
	movq	(%r12,%r13), %xmm0
	pxor	%xmm5, %xmm5
	punpcklwd	%xmm5, %xmm0
	cvtdq2pd	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movups	(%rbx,%r13,2), %xmm2
	cvtps2pd	%xmm2, %xmm3
	mulpd	%xmm1, %xmm3
	movaps	.LCPI0_0(%rip), %xmm1
	subps	%xmm2, %xmm1
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm2
	movq	(%r14,%r13), %xmm4
	punpcklwd	%xmm5, %xmm4
	cvtdq2pd	%xmm4, %xmm5
	mulpd	%xmm0, %xmm2
	pshufd	$238, %xmm4, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	cvtps2pd	%xmm1, %xmm4
	mulpd	%xmm5, %xmm4
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	cvtpd2ps	%xmm4, %xmm4
	mulpd	%xmm0, %xmm1
	cvtpd2ps	%xmm1, %xmm0
	unpcklpd	%xmm0, %xmm4
	cvtpd2ps	%xmm3, %xmm0
	cvtpd2ps	%xmm2, %xmm1
	unpcklpd	%xmm1, %xmm0
	addps	%xmm4, %xmm0
	cvtps2pd	%xmm0, %xmm1
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm3
	movapd	.LCPI0_1(%rip), %xmm2
	minpd	%xmm2, %xmm1
	minpd	%xmm2, %xmm3
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm3, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, 48(%rsp)
	andpd	%xmm3, %xmm0
	movapd	%xmm0, (%rsp)
	callq	floor@PLT
	movapd	%xmm0, 16(%rsp)
	pshufd	$238, (%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 16(%rsp)
	movaps	48(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 48(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	16(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	pshuflw	$232, %xmm0, %xmm0
	pshufhw	$232, %xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	movq	128(%rsp), %rax
	movq	%xmm0, (%rax,%r13)
	addq	$8, %r13
	cmpq	%r13, 40(%rsp)
	jne	.LBB0_4
	cmpq	%rbp, %r15
	movq	128(%rsp), %r13
	je	.LBB0_7
	.p2align	4
.LBB0_6:
	movzwl	(%r12,%rbp,2), %eax
	movss	(%rbx,%rbp,4), %xmm0
	movss	.LCPI0_2(%rip), %xmm1
	movd	%eax, %xmm2
	pinsrw	$2, (%r14,%rbp,2), %xmm2
	cvtdq2pd	%xmm2, %xmm2
	subss	%xmm0, %xmm1
	unpcklps	%xmm1, %xmm0
	cvtps2pd	%xmm0, %xmm0
	mulpd	%xmm2, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	movapd	%xmm0, %xmm1
	shufps	$85, %xmm0, %xmm1
	addss	%xmm0, %xmm1
	xorps	%xmm0, %xmm0
	cvtss2sd	%xmm1, %xmm0
	minsd	.LCPI0_3(%rip), %xmm0
	xorps	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	callq	floor@PLT
	cvttsd2si	%xmm0, %eax
	movw	%ax, (%r13,%rbp,2)
	incq	%rbp
	cmpq	%rbp, %r15
	jne	.LBB0_6
.LBB0_7:
	addq	$72, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_8:
	retq
.Lfunc_end0:
	.size	ouro_xfmix16_any, .Lfunc_end0-ouro_xfmix16_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
