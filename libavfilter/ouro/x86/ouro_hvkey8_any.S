/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.quad	0x3ff0000000000000
	.quad	0x3ff0000000000000
.LCPI0_1:
	.quad	0x406fe00000000000
	.quad	0x406fe00000000000
.LCPI0_2:
	.short	255
	.short	0
	.short	255
	.short	0
	.short	255
	.short	0
	.short	255
	.short	0
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_3:
	.quad	0x3ff0000000000000
.LCPI0_4:
	.quad	0x406fe00000000000
	.text
	.globl	ouro_hvkey8_any
	.p2align	4
	.type	ouro_hvkey8_any,@function
ouro_hvkey8_any:
	testq	%rsi, %rsi
	je	.LBB0_8
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$280, %rsp
	movq	%r8, %rbx
	movq	%rdx, %r14
	movq	%rsi, %r15
	movq	%rdi, %r12
	movq	352(%rsp), %r13
	movq	336(%rsp), %rax
	movss	(%rax), %xmm0
	movss	4(%rax), %xmm1
	cvtss2sd	%xmm0, %xmm2
	movss	8(%rax), %xmm3
	movss	12(%rax), %xmm4
	movss	16(%rax), %xmm5
	movss	20(%rax), %xmm6
	movaps	%xmm3, %xmm0
	mulss	%xmm3, %xmm0
	movaps	%xmm4, %xmm7
	mulss	%xmm4, %xmm7
	mulss	%xmm0, %xmm7
	cmpq	$4, %rsi
	movaps	%xmm1, 128(%rsp)
	movaps	%xmm2, 112(%rsp)
	movaps	%xmm3, 96(%rsp)
	movaps	%xmm4, 80(%rsp)
	movaps	%xmm5, 64(%rsp)
	movaps	%xmm6, 48(%rsp)
	movaps	%xmm7, 32(%rsp)
	jae	.LBB0_3
	xorl	%ebp, %ebp
	movaps	%xmm1, %xmm8
	movaps	%xmm3, %xmm9
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %rbp
	andq	%r15, %rbp
	movlhps	%xmm2, %xmm2
	movaps	%xmm2, 256(%rsp)
	shufps	$0, %xmm1, %xmm1
	movaps	%xmm1, 240(%rsp)
	shufps	$0, %xmm4, %xmm4
	movaps	%xmm4, 224(%rsp)
	shufps	$0, %xmm7, %xmm7
	movaps	%xmm7, 208(%rsp)
	shufps	$0, %xmm3, %xmm3
	movaps	%xmm3, 192(%rsp)
	shufps	$0, %xmm5, %xmm5
	movaps	%xmm5, 176(%rsp)
	shufps	$0, %xmm6, %xmm6
	movaps	%xmm6, 160(%rsp)
	xorl	%r13d, %r13d
	.p2align	4
.LBB0_4:
	movd	(%r12,%r13), %xmm0
	xorps	%xmm1, %xmm1
	punpcklbw	%xmm1, %xmm0
	punpcklwd	%xmm1, %xmm0
	cvtdq2pd	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movapd	256(%rsp), %xmm2
	mulpd	%xmm2, %xmm0
	mulpd	%xmm2, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm0, %xmm0
	movups	(%r14,%r13,4), %xmm2
	unpcklpd	%xmm0, %xmm1
	addps	240(%rsp), %xmm1
	movaps	%xmm2, %xmm0
	movaps	%xmm1, %xmm3
	addps	%xmm2, %xmm2
	mulps	%xmm1, %xmm2
	movaps	224(%rsp), %xmm4
	subps	%xmm4, %xmm1
	mulps	%xmm0, %xmm0
	mulps	%xmm3, %xmm3
	mulps	%xmm0, %xmm3
	addps	208(%rsp), %xmm3
	mulps	192(%rsp), %xmm2
	mulps	%xmm4, %xmm2
	xorps	%xmm0, %xmm0
	subps	%xmm2, %xmm0
	movups	(%rbx,%r13,4), %xmm2
	mulps	%xmm0, %xmm2
	addps	%xmm3, %xmm2
	mulps	%xmm1, %xmm1
	addps	%xmm2, %xmm1
	cvtps2pd	%xmm1, %xmm0
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm1
	xorps	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	xorps	%xmm3, %xmm3
	cmpltpd	%xmm0, %xmm3
	andpd	%xmm0, %xmm3
	andpd	%xmm1, %xmm2
	sqrtpd	%xmm3, %xmm0
	cvtpd2ps	%xmm0, %xmm0
	sqrtpd	%xmm2, %xmm1
	cvtpd2ps	%xmm1, %xmm1
	unpcklpd	%xmm1, %xmm0
	subps	176(%rsp), %xmm0
	divps	160(%rsp), %xmm0
	cvtps2pd	%xmm0, %xmm1
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm0
	movapd	.LCPI0_0(%rip), %xmm2
	minpd	%xmm2, %xmm1
	minpd	%xmm2, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm0, %xmm2
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm1, %xmm3
	andpd	%xmm1, %xmm3
	andpd	%xmm0, %xmm2
	movapd	.LCPI0_1(%rip), %xmm4
	mulpd	%xmm4, %xmm3
	cvtpd2ps	%xmm3, %xmm0
	mulpd	%xmm4, %xmm2
	cvtpd2ps	%xmm2, %xmm1
	unpcklpd	%xmm1, %xmm0
	cvtps2pd	%xmm0, %xmm3
	cvtps2pd	%xmm1, %xmm1
	minpd	%xmm4, %xmm3
	minpd	%xmm4, %xmm1
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm3, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm3, %xmm0
	movapd	%xmm0, (%rsp)
	andpd	%xmm1, %xmm2
	movapd	%xmm2, 144(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 16(%rsp)
	pshufd	$238, (%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 16(%rsp)
	movaps	144(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 144(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	16(%rsp), %xmm0
	cvttpd2dq	%xmm1, %xmm1
	unpcklpd	%xmm1, %xmm0
	andpd	.LCPI0_2(%rip), %xmm0
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	movq	352(%rsp), %rax
	movd	%xmm0, (%rax,%r13)
	addq	$4, %r13
	cmpq	%r13, %rbp
	jne	.LBB0_4
	cmpq	%rbp, %r15
	movq	352(%rsp), %r13
	movaps	128(%rsp), %xmm8
	movaps	112(%rsp), %xmm2
	movaps	96(%rsp), %xmm9
	movaps	80(%rsp), %xmm4
	movaps	64(%rsp), %xmm5
	movaps	48(%rsp), %xmm6
	movaps	32(%rsp), %xmm7
	je	.LBB0_7
	.p2align	4
.LBB0_6:
	movzbl	(%r12,%rbp), %eax
	xorps	%xmm0, %xmm0
	cvtsi2sd	%eax, %xmm0
	mulsd	%xmm2, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	movss	(%r14,%rbp,4), %xmm1
	addss	%xmm8, %xmm0
	movaps	%xmm1, %xmm2
	movaps	%xmm0, %xmm3
	addss	%xmm1, %xmm1
	mulss	%xmm0, %xmm1
	subss	%xmm4, %xmm0
	mulss	%xmm2, %xmm2
	mulss	%xmm3, %xmm3
	mulss	%xmm2, %xmm3
	addss	%xmm7, %xmm3
	mulss	%xmm9, %xmm1
	mulss	%xmm4, %xmm1
	xorps	%xmm2, %xmm2
	subss	%xmm1, %xmm2
	mulss	(%rbx,%rbp,4), %xmm2
	addss	%xmm3, %xmm2
	mulss	%xmm0, %xmm0
	addss	%xmm2, %xmm0
	cvtss2sd	%xmm0, %xmm0
	xorps	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	sqrtsd	%xmm0, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	subss	%xmm5, %xmm0
	divss	%xmm6, %xmm0
	cvtss2sd	%xmm0, %xmm0
	minsd	.LCPI0_3(%rip), %xmm0
	maxsd	%xmm1, %xmm0
	movsd	.LCPI0_4(%rip), %xmm2
	mulsd	%xmm2, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	minsd	%xmm2, %xmm0
	maxsd	%xmm1, %xmm0
	callq	floor@PLT
	movaps	32(%rsp), %xmm7
	movaps	48(%rsp), %xmm6
	movaps	80(%rsp), %xmm4
	movaps	64(%rsp), %xmm5
	movaps	96(%rsp), %xmm9
	movaps	112(%rsp), %xmm2
	movaps	128(%rsp), %xmm8
	cvttsd2si	%xmm0, %eax
	movb	%al, (%r13,%rbp)
	incq	%rbp
	cmpq	%rbp, %r15
	jne	.LBB0_6
.LBB0_7:
	addq	$280, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_8:
	retq
.Lfunc_end0:
	.size	ouro_hvkey8_any, .Lfunc_end0-ouro_hvkey8_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
